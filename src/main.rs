#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]
#![recursion_limit = "2048"]
use gpui_kit::*;

#[macro_use]
pub mod i18n;
pub mod platform;
pub mod agent;
pub mod ai;
pub mod appearance;
mod app;
mod components;
mod theme;
pub mod palette;
pub mod patching;
pub mod people;
pub mod plugins;
pub mod plugin_host;
pub mod topology;
pub mod certs;
pub mod checks;
pub mod config;
pub mod dr;
pub mod containers;
pub mod dokku;
pub mod fleet_csv;
pub mod geoip;
pub mod incident;
pub mod host;
pub mod journal;
pub mod keys;
pub mod terminal;
pub mod lab;
pub mod logsearch;
pub mod metrics;
pub mod notify;
pub mod os_detect;
pub mod providers;
pub mod rollout;
pub mod sandbox;
pub mod region;
pub mod secret_string;
pub mod security;
pub mod team;
pub mod update;
pub mod vault;
pub mod wire;
mod views;
mod workflows;

use app::CrowApp;

fn main() {
    // Started by ssh as its askpass helper during a password bootstrap
    // (host::bootstrap): answer the prompt and exit, no window.
    if let Ok(sock) = std::env::var(host::bootstrap::ASKPASS_SOCK_ENV) {
        let prompt = std::env::args().nth(1).unwrap_or_default();
        std::process::exit(host::bootstrap::askpass_main(&sock, &prompt));
    }

    // Resolve `--portable`, `--data-dir <PATH>`, `CROW_DATA_DIR`, or a `portable`
    // marker alongside the executable before anything touches config/vault paths.
    let raw_args: Vec<String> = std::env::args().collect();
    let args = match platform::init_storage_mode(&raw_args) {
        Ok(remaining) => remaining,
        Err(err) => {
            platform::attach_parent_console();
            eprintln!("crow: {err}");
            std::process::exit(2);
        }
    };

    crate::sandbox::share_native_folders();
    crate::update::cleanup_old_binary();

    let first_arg = args.get(1).map(String::as_str);
    if matches!(first_arg, Some("-h" | "--help")) {
        platform::attach_parent_console();
        println!("Crow — Native Linux Server Manager over SSH");
        println!();
        println!("USAGE:");
        println!("  crow [OPTIONS]");
        println!();
        println!("OPTIONS:");
        println!("  --portable                Store config, vault, and data in a `data/` folder next to the executable");
        println!("  --data-dir <PATH>         Store config, vault, and data in a custom directory (or set CROW_DATA_DIR)");
        println!("  --daemon                  Run the local background telemetry agent");
        println!("  --daemon-once             Run one background telemetry cycle and exit");
        println!("  --check-plugin <DIR>      Validate a plugin folder");
        println!("  --check-language <FILE>   Validate a Fluent (.ftl) language pack");
        println!("  -h, --help                Show this help");
        println!();
        println!("Tip: placing a `portable` file (or folder) next to the executable enables portable mode automatically.");
        std::process::exit(0);
    }

    // `crow --check-language es.ftl`: how a language pack fares against
    // English, for the people who write them.
    if first_arg == Some("--check-language") {
        platform::attach_parent_console();
        std::process::exit(i18n::pack::check_file_main(args.get(2).map(String::as_str)));
    }
    // `crow --check-plugin DIR`: what a plugin declares, and whether Crow
    // would load it (ERR-176).
    if first_arg == Some("--check-plugin") {
        platform::attach_parent_console();
        std::process::exit(plugin_host::check::check_dir_main(args.get(2).map(String::as_str)));
    }
    // `crow --daemon` / `crow --daemon-once` (aliases `--agent`, `--agent-once`, `--watch`):
    // headless local background telemetry and performance bottleneck monitor (ERR-207, ERR-226).
    if matches!(first_arg, Some("--daemon" | "--agent" | "--watch")) {
        platform::attach_parent_console();
        std::process::exit(agent::agent_main(false));
    }
    if matches!(first_arg, Some("--daemon-once" | "--agent-once" | "--watch-once")) {
        platform::attach_parent_console();
        std::process::exit(agent::agent_main(true));
    }

    gpui_kit::application().run(|cx| {
        gpui_kit::init(cx);
        let config = crate::config::CrowConfigManager::load();
        let theme_name = config.saved_str("general.theme").unwrap_or("obsidian_edge");
        crate::theme::init_theme(theme_name, cx);

        // Embed JetBrains Mono so it is always available on all platforms (macOS, Linux, Windows)
        let fonts = vec![
            std::borrow::Cow::Borrowed(include_bytes!("../assets/fonts/JetBrainsMono-Regular.ttf").as_slice()),
            std::borrow::Cow::Borrowed(include_bytes!("../assets/fonts/JetBrainsMono-Medium.ttf").as_slice()),
            std::borrow::Cow::Borrowed(include_bytes!("../assets/fonts/JetBrainsMono-Bold.ttf").as_slice()),
            std::borrow::Cow::Borrowed(include_bytes!("../assets/fonts/JetBrainsMono-Italic.ttf").as_slice()),
        ];
        if let Err(err) = cx.text_system().add_fonts(fonts) {
            eprintln!("Failed to load embedded JetBrains Mono fonts: {err}");
        }

        let (disp_w, disp_h) = cx
            .primary_display()
            .map(|d| {
                let b = d.bounds();
                (b.size.width.as_f32(), b.size.height.as_f32())
            })
            .unwrap_or((1400.0, 900.0));

        let width = (disp_w * 0.92).min(1400.0).max(1100.0);
        let height = (disp_h * 0.88).min(860.0).max(700.0);
        let window_size = size(px(width), px(height));
        let bounds = Bounds::centered(None, window_size, cx);
        let mut options = WindowOptions::default();
        // Settings → Personalisation can ask for a maximized start (ERR-157).
        let maximized = crate::config::CrowConfigManager::load().saved_bool("appearance.start_maximized").unwrap_or(false);
        options.window_bounds = Some(if maximized { WindowBounds::Maximized(bounds) } else { WindowBounds::Windowed(bounds) });
        options.window_min_size = Some(size(px(1100.0), px(700.0)));
        #[cfg(target_os = "macos")]
        {
            options.titlebar = Some(TitlebarOptions {
                title: None,
                appears_transparent: true,
                traffic_light_position: Some(point(px(12.0), px(11.0))),
            });
        }
        #[cfg(not(target_os = "macos"))]
        {
            options.titlebar = Some(TitlebarOptions {
                title: Some("Crow".into()),
                appears_transparent: true,
                traffic_light_position: None,
            });
            options.window_decorations = Some(WindowDecorations::Client);
            // The resize border around the app (components::window_frame)
            // must show the desktop through it.
            options.window_background = WindowBackgroundAppearance::Transparent;
        }
        options.is_resizable = true;
        // Matches the desktop entry and icon names (packaging/linux), so
        // Wayland and X11 docks show Crow's icon.
        options.app_id = Some("rs.crow.Crow".into());
        options.is_minimizable = true;

        let handle = cx.open_window(options, |window, cx| {
            window.activate_window();
            cx.new(|cx| CrowApp::new(window, cx))
        })
        .expect("failed to open Crow window");
        // X11 window managers ignore a maximize asked for before the window
        // is mapped; ask again once it's up, unless it already took.
        if maximized {
            cx.spawn(async move |cx| {
                cx.background_executor().timer(std::time::Duration::from_millis(400)).await;
                let _ = handle.update(cx, |_, window, _| {
                    if !window.is_maximized() {
                        window.zoom_window();
                    }
                });
            })
            .detach();
        }

        cx.activate(true);
    });
}
