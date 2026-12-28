//! Settings configuration table: generic config rows, options dropdown,
//! custom value inputs, and section-specific blocks (Personalisation & Security).

use gpui_kit::component::input::{Input, InputState};
use gpui_kit::component::scroll::ScrollableElement;
use gpui_kit::*;
use crate::components::icon_button::icon_button;

use crow_config_core::ir::FieldIr;
use crow_config_core::schema::FieldType;

use crate::app::appearance::FleetBackground;
use crate::app::vault_manage::{VaultFormInputs, VaultFormState};
use crate::app::{CrowApp, Screen, SettingsSection};
use crate::components::icons::{inherited_icon, TablerIcon};
use crate::config::CrowConfigManager;
use crate::theme::*;
use crate::vault::Vault;
use crate::views::settings::state::SettingsState;
use crate::views::settings::vault_manage;

#[derive(Clone, Debug)]
pub struct SettingOption {
    pub value: String,
    pub label: String,
    pub desc: String,
}

pub fn format_field_label(leaf: &str) -> String {
    if leaf == "gui_font_size" {
        return "GUI Font Size".into();
    }
    let mut out = String::new();
    let mut prev_is_sep = true;
    for c in leaf.chars() {
        if c == '_' || c == '.' || c == '-' {
            out.push(' ');
            prev_is_sep = true;
        } else if prev_is_sep {
            out.extend(c.to_uppercase());
            prev_is_sep = false;
        } else {
            out.push(c);
        }
    }
    out
}

pub fn format_display_value(leaf: &str, field: Option<&FieldIr>) -> String {
    if let Some(f) = field {
        match &f.value {
            serde_json::Value::Bool(b) => {
                if *b { t!("settings-config-table-yes").to_string() } else { t!("settings-config-table-no").to_string() }
            }
            serde_json::Value::Number(n) => {
                if leaf == "gui_font_size" || leaf == "terminal_font_size" {
                    format!("{} pt", n)
                } else if leaf.ends_with("_ms") {
                    t!("settings-config-table-ms", n = n)
                } else if leaf.ends_with("_sec") || leaf.ends_with("_secs") || leaf.ends_with("_seconds") {
                    format!("{} s", n)
                } else if leaf.ends_with("_bytes") {
                    format!("{} B", n)
                } else {
                    n.to_string()
                }
            }
            serde_json::Value::String(s) => {
                if leaf == "gui_font_size" || leaf == "terminal_font_size" {
                    format!("{} pt", s)
                } else if s.is_empty() {
                    t!("settings-config-table-empty").to_string()
                } else {
                    s.clone()
                }
            }
            serde_json::Value::Array(arr) => {
                let joined = arr.iter()
                    .filter_map(|v| v.as_str())
                    .collect::<Vec<_>>()
                    .join(", ");
                if joined.is_empty() { t!("settings-config-table-none").to_string() } else { joined }
            }
            _ => serde_json::to_string(&f.value).unwrap_or_else(|_| "unknown".to_string()),
        }
    } else {
        "unknown".to_string()
    }
}

pub fn get_field_options(
    leaf: &str,
    field: Option<&FieldIr>,
    current_val: &str,
    is_bool: bool,
) -> (Vec<SettingOption>, Option<usize>, bool) {
    if is_bool {
        let is_yes = current_val.eq_ignore_ascii_case("yes") || current_val.eq_ignore_ascii_case("true");
        return (
            vec![
                SettingOption { value: "true".into(), label: t!("settings-config-table-yes").into(), desc: t!("settings-config-table-enable-setting").into() },
                SettingOption { value: "false".into(), label: t!("settings-config-table-no").into(), desc: t!("settings-config-table-disable-setting").into() },
            ],
            Some(if is_yes { 0 } else { 1 }),
            false,
        );
    }

    match leaf {
        "connect_timeout_sec" => (
            vec![
                SettingOption { value: "5".into(), label: "5s".into(), desc: t!("settings-config-table-aggressive-timeout").into() },
                SettingOption { value: "10".into(), label: "10s".into(), desc: t!("settings-config-table-standard-recommended").into() },
                SettingOption { value: "15".into(), label: "15s".into(), desc: t!("settings-config-table-tolerant-of-high-latency-links").into() },
                SettingOption { value: "30".into(), label: "30s".into(), desc: t!("settings-config-table-slow-satellite-dialup").into() },
            ],
            None,
            true,
        ),
        "keepalive_interval_sec" => (
            vec![
                SettingOption { value: "15".into(), label: "15s".into(), desc: t!("settings-config-table-aggressive-ping").into() },
                SettingOption { value: "30".into(), label: "30s".into(), desc: t!("settings-config-table-standard-recommended").into() },
                SettingOption { value: "60".into(), label: "60s".into(), desc: t!("settings-config-table-relaxed-heartbeat").into() },
                SettingOption { value: "0".into(), label: t!("settings-config-table-off").into(), desc: t!("settings-config-table-disable-keepalive-ping").into() },
            ],
            None,
            true,
        ),
        "keepalive_max_count" => (
            vec![
                SettingOption { value: "2".into(), label: t!("settings-config-table-2-attempts").into(), desc: t!("settings-config-table-fast-dead-peer-detection").into() },
                SettingOption { value: "3".into(), label: t!("settings-config-table-3-attempts").into(), desc: t!("settings-config-table-standard-recommended").into() },
                SettingOption { value: "5".into(), label: t!("settings-config-table-5-attempts").into(), desc: t!("settings-config-table-tolerate-transient-packet-drop").into() },
                SettingOption { value: "10".into(), label: t!("settings-config-table-10-attempts").into(), desc: t!("settings-config-table-very-tolerant").into() },
            ],
            None,
            true,
        ),
        "metrics_refresh_sec" => (
            vec![
                SettingOption { value: "1".into(), label: t!("settings-config-table-1s-high-resolution").into(), desc: t!("settings-config-table-higher-local-remote-cpu-use").into() },
                SettingOption { value: "2".into(), label: t!("settings-config-table-2s-default").into(), desc: t!("settings-config-table-smooth-streaming-low-load").into() },
                SettingOption { value: "5".into(), label: t!("settings-config-table-5s-battery-eco").into(), desc: t!("settings-config-table-low-background-overhead").into() },
                SettingOption { value: "10".into(), label: t!("settings-config-table-10s-minimal").into(), desc: t!("settings-config-table-minimal-polling-footprint").into() },
            ],
            None,
            true,
        ),
        "cipher_preference" => (
            vec![
                SettingOption { value: "chacha20-poly1305@openssh.com".into(), label: t!("settings-config-table-chacha20-poly1305-fast-modern").into(), desc: t!("settings-config-table-hardware-agnostic-aead").into() },
                SettingOption { value: "aes128-gcm@openssh.com".into(), label: t!("settings-config-table-aes128-gcm-aes-ni-accelerated").into(), desc: t!("settings-config-table-fast-on-modern-intel-amd").into() },
                SettingOption { value: "aes256-gcm@openssh.com".into(), label: t!("settings-config-table-aes256-gcm-maximum-depth").into(), desc: t!("settings-config-table-high-security-environments").into() },
                SettingOption { value: "aes256-gcm".into(), label: "aes256-gcm".into(), desc: t!("settings-config-table-aes256-gcm-only").into() },
            ],
            None,
            true,
        ),
        "default_identity" => (
            vec![
                SettingOption { value: "~/.ssh/id_ed25519".into(), label: "~/.ssh/id_ed25519".into(), desc: t!("settings-config-table-default-ed25519-key").into() },
                SettingOption { value: "~/.ssh/id_ed25519_bastion".into(), label: "~/.ssh/id_ed25519_bastion".into(), desc: t!("settings-config-table-dedicated-bastion-key").into() },
                SettingOption { value: "~/.ssh/id_rsa".into(), label: "~/.ssh/id_rsa".into(), desc: t!("settings-config-table-legacy-rsa-identity").into() },
            ],
            None,
            true,
        ),
        _ => {
            if let Some(opts) = field.and_then(|f| f.options.clone()) {
                (
                    opts.into_iter().map(|o| SettingOption {
                        value: o.value.clone(),
                        label: crate::i18n::tx(&o.label).to_string(),
                        desc: t!("settings-config-table-risk", risk = format!("{:?}", o.risk)),
                    }).collect(),
                    None,
                    false,
                )
            } else {
                (Vec::new(), None, true)
            }
        }
    }
}

pub fn personalisation_block(bg: &(&FleetBackground, Option<std::path::PathBuf>), app: Entity<CrowApp>) -> impl IntoElement {
    let (state, source) = bg;
    let (app_choose, app_remove) = (app.clone(), app);
    let button = |id: &'static str, color: Rgba| {
        div()
            .id(id)
            .px(px(10.0))
            .py(px(5.0))
            .border_1()
            .border_color(color)
            .text_color(color)
            .font_family(FONT_MONO)
            .text_size(font_px(10.5))
            .font_weight(FontWeight::BOLD)
            .cursor_pointer()
            .hover(|s| s.bg(bg_row_hover()))
    };
    div()
        .m(px(14.0))
        .p(px(14.0))
        .bg(bg_panel())
        .border_1()
        .border_color(border_panel())
        .flex()
        .gap(px(16.0))
        .child(
            div()
                .w(px(240.0))
                .h(px(135.0))
                .flex_none()
                .bg(bg_app())
                .border_1()
                .border_color(border_default())
                .overflow_hidden()
                .flex()
                .items_center()
                .justify_center()
                .child(match (state.rendered.clone(), source) {
                    (Some(p), Some(_)) => img(p).size_full().object_fit(ObjectFit::Cover).into_any_element(),
                    (_, Some(_)) => div().font_family(FONT_MONO).text_size(font_px(10.0)).text_color(text_faint()).child(t!("settings-config-table-preparing")).into_any_element(),
                    _ => inherited_icon(TablerIcon::Photo, font_px(28.0)).text_color(text_fainter()).into_any_element(),
                }),
        )
        .child(
            div()
                .flex_1()
                .min_w(px(0.0))
                .flex()
                .flex_col()
                .gap(px(6.0))
                .font_family(FONT_MONO)
                .child(div().text_size(font_px(11.5)).font_weight(FontWeight::BOLD).text_color(text_primary()).child(t!("settings-config-table-fleet-page-background")))
                .child(div().text_size(font_px(10.0)).text_color(text_dim()).child(t!("settings-config-table-a-picture-behind-the-server")))
                .children(state.error.clone().map(|e| div().text_size(font_px(10.0)).text_color(theme().crit).child(e)))
                .child(
                    div()
                        .flex()
                        .gap(px(8.0))
                        .pt(px(6.0))
                        .child(button("btn-choose-background", theme().ok).on_click(move |_ev, _window, cx| app_choose.update(cx, |this, cx| this.choose_fleet_background(cx))).child(if source.is_some() { t!("settings-config-table-change-picture") } else { t!("settings-config-table-choose-picture") }))
                        .children(source.is_some().then(|| button("btn-remove-background", text_secondary()).on_click(move |_ev, _window, cx| app_remove.update(cx, |this, cx| this.remove_fleet_background(cx))).child(t!("settings-config-table-remove")))),
                ),
        )
}

pub fn render_config_section(
    section: SettingsSection,
    app: Entity<CrowApp>,
    vault: &Vault,
    config: &CrowConfigManager,
    settings: &SettingsState,
    fleet_background: (&FleetBackground, Option<std::path::PathBuf>),
    vault_form: (&VaultFormState, Option<&VaultFormInputs>),
    custom_setting_input: Option<&Entity<InputState>>,
    clock: &crate::app::clock::ClockState,
) -> impl IntoElement {
    let (title, sub) = match section {
        SettingsSection::General => (t!("settings-config-table-general"), t!("settings-config-table-general-application-behavior")),
        SettingsSection::Connection => (t!("settings-config-table-connection-ssh"), t!("settings-config-table-connection-applies-to-every-host")),
        SettingsSection::Keys => (t!("settings-config-table-keys-rotation"), t!("settings-config-table-keys-key-distribution-policies")),
        SettingsSection::Security => (t!("settings-config-table-vault-security"), t!("settings-config-table-vault-encrypted-secrets-who-can")),
        SettingsSection::Servers => (t!("settings-config-table-servers-archives"), t!("settings-config-table-servers-archiving-and-how-long")),
        SettingsSection::Agent => (t!("settings-agent-header-title"), t!("settings-agent-intro")),
        SettingsSection::Components => (t!("settings-config-table-ui-components-lab"), t!("settings-config-table-lab-gpui-component-testbed-sandbox")),
        SettingsSection::Clankers => (t!("settings-config-table-clankers-ai-usability"), t!("settings-config-table-clankers-api-keys-log-eli5")),
        SettingsSection::Providers => (t!("settings-config-table-providers"), t!("settings-config-table-providers-cloud-accounts-your-servers")),
        SettingsSection::Plugins => (t!("settings-config-table-plugins"), t!("settings-config-table-plugins-integrations-off-until-you")),
        SettingsSection::Personalisation => (t!("settings-config-table-personalisation"), t!("settings-config-table-appearance-make-crow-yours-saved")),
    };

    let is_auth_enabled = vault.is_password_auth_enabled();
    let open_dropdown = settings.dropdown_open.as_deref();
    let custom_input = &settings.custom_input;

    let sec_prefix = format!("{}.", section.id_prefix());
    let sec_rows: Vec<_> = config
        .ir
        .rows
        .iter()
        .filter(|r| r.row_id.starts_with(&sec_prefix))
        .filter(|r| r.row_id != crate::app::appearance::FLEET_BACKGROUND && r.row_id != crate::app::language::LANGUAGE && r.row_id != crate::app::clock::TIME_ZONES && r.row_id != crate::app::clock::TIME_ZONE)
        .filter(|r| crate::config::WIRED_SETTINGS.contains(&r.row_id.as_str()))
        .collect();
    let hidden_settings = config.ir.rows.iter().filter(|r| r.row_id.starts_with(&sec_prefix) && !crate::config::WIRED_SETTINGS.contains(&r.row_id.as_str())).count();

    let has_section_changes = config.changed_count_for_section(section.id_prefix()) > 0;
    let total_changed = config.total_changed_count();
    let sec_prefix_id = section.id_prefix().to_string();

    let app_enable_auth = app.clone();
    let app_lock_now = app.clone();
    let app_reset = app.clone();
    let app_edit = app.clone();
    let app_save = app.clone();

    div()
        .flex_1()
        .min_w(px(0.0))
        .flex()
        .flex_col()
        .bg(bg_app())
        // Section Header
        .child(
            div()
                .h(px(34.0))
                .flex_none()
                .flex()
                .items_center()
                .px(px(14.0))
                .bg(bg_panel())
                .border_b_1()
                .border_color(border_panel())
                .gap(px(10.0))
                .child(
                    div()
                        .font_family(FONT_MONO)
                        .text_size(font_px(11.0))
                        .font_weight(FontWeight::SEMIBOLD)
                        .text_color(text_primary())
                        .child(title),
                )
                .child(
                    div()
                        .flex_1()
                        .min_w(px(0.0))
                        .truncate()
                        .font_family(FONT_MONO)
                        .text_size(font_px(10.0))
                        .text_color(text_dimmer())
                        .child(sub),
                ),
        )
        // Rows List
        .child(
            div()
                .id("settings-rows-list")
                .flex_1()
                .overflow_y_scrollbar()
                .children((section == SettingsSection::General && crate::platform::has_custom_storage()).then(|| {
                    let is_portable = crate::platform::is_portable_mode();
                    let dir_str = crate::platform::crow_config_dir().display().to_string();
                    div()
                        .m(px(14.0))
                        .p(px(12.0))
                        .bg(bg_panel())
                        .border_1()
                        .border_color(theme().ok.opacity(0.6))
                        .flex()
                        .flex_col()
                        .gap(px(4.0))
                        .font_family(FONT_MONO)
                        .child(
                            div()
                                .flex()
                                .items_center()
                                .gap(px(8.0))
                                .child(
                                    crate::components::button::badge(theme().ok)
                                        .text_size(font_px(9.5))
                                        .child(if is_portable {
                                            t!("settings-portable-mode-badge")
                                        } else {
                                            t!("settings-custom-data-dir-badge")
                                        }),
                                )
                                .child(
                                    div()
                                        .text_size(font_px(11.0))
                                        .font_weight(FontWeight::BOLD)
                                        .text_color(text_primary())
                                        .child(dir_str),
                                ),
                        )
                        .child(
                            div()
                                .text_size(font_px(10.0))
                                .text_color(text_muted())
                                .child(t!("settings-portable-storage-note")),
                        )
                }))
                .children((section == SettingsSection::Personalisation).then(|| personalisation_block(&fleet_background, app.clone())))
                .children((section == SettingsSection::Personalisation).then(|| crate::views::settings::language::language_block(&settings.language, crate::i18n::current().code(), app.clone())))
                .children((section == SettingsSection::Personalisation).then(|| crate::views::settings::time_zones::time_zones_block(config, clock, app.clone())))
                .children(if section == SettingsSection::Security {
                    if !is_auth_enabled {
                        Some(
                            div()
                                .m(px(14.0))
                                .p(px(16.0))
                                .bg(bg_overlay_panel())
                                .border_1()
                                .border_color(theme().crit)
                                .flex()
                                .flex_col()
                                .gap(px(10.0))
                                .child(
                                    div()
                                        .flex()
                                        .items_center()
                                        .justify_between()
                                        .child(
                                            div()
                                                .flex()
                                                .items_center()
                                                .gap(px(8.0))
                                                .child(div().font_family(FONT_MONO).text_size(font_px(14.0)).text_color(theme().crit).child("⚠"))
                                                .child(
                                                    div()
                                                        .font_family(FONT_MONO)
                                                        .text_size(font_px(12.5))
                                                        .font_weight(FontWeight::BOLD)
                                                        .text_color(text_primary())
                                                        .child(t!("settings-config-table-password-logon-is-not-configured")),
                                                ),
                                        )
                                        .child(
                                            crate::components::button::badge(theme().crit_ink_dim)
                                                .text_size(font_px(9.5))
                                                .child(t!("settings-config-table-disabled-default")),
                                        ),
                                )
                                .child(
                                    div()
                                        .font_family(FONT_MONO)
                                        .text_size(font_px(11.0))
                                        .text_color(text_muted())
                                        .line_height(px(16.0))
                                        .child(t!("settings-config-table-without-a-password-anyone-using")),
                                )
                                .children(crate::platform::has_custom_storage().then(|| {
                                    div()
                                        .p(px(10.0))
                                        .bg(theme().warn_bg)
                                        .border_1()
                                        .border_color(theme().warn.opacity(0.6))
                                        .font_family(FONT_MONO)
                                        .text_size(font_px(10.5))
                                        .text_color(theme().warn)
                                        .line_height(px(15.0))
                                        .child(t!("security-stance-portable-open-warning"))
                                }))
                                .child(
                                    div()
                                        .flex()
                                        .justify_end()
                                        .gap(px(8.0))
                                        .child(
                                            div()
                                                .id("btn-enable-auth")
                                                .px(px(12.0))
                                                .py(px(6.0))
                                                .bg(theme().ok)
                                                .border_1()
                                                .border_color(border_default())
                                                .cursor_pointer()
                                                .hover(|s| s.bg(rgb(0x4ade80)))
                                                .on_click(move |_ev, _window, cx| {
                                                    app_enable_auth.update(cx, |this, cx| {
                                                        this.setup_state = crate::views::lock::SetupState::default();
                                                        this.set_screen(Screen::VaultSetup, cx);
                                                    });
                                                })
                                                .child(
                                                    div()
                                                        .font_family(FONT_MONO)
                                                        .text_size(font_px(11.0))
                                                        .font_weight(FontWeight::BOLD)
                                                        .text_color(bg_window())
                                                        .child(t!("settings-config-table-set-password-2fa")),
                                                ),
                                        ),
                                ),
                        )
                    } else {
                        Some(
                            div()
                                .m(px(14.0))
                                .p(px(16.0))
                                .bg(bg_overlay_panel())
                                .border_1()
                                .border_color(theme().ok)
                                .flex()
                                .flex_col()
                                .gap(px(10.0))
                                .child(
                                    div()
                                        .flex()
                                        .items_center()
                                        .justify_between()
                                        .child(
                                            div()
                                                .flex()
                                                .items_center()
                                                .gap(px(8.0))
                                                .child(div().font_family(FONT_MONO).text_size(font_px(14.0)).text_color(theme().ok).child("🛡"))
                                                .child(
                                                    div()
                                                        .font_family(FONT_MONO)
                                                        .text_size(font_px(12.5))
                                                        .font_weight(FontWeight::BOLD)
                                                        .text_color(text_primary())
                                                        .child(t!("settings-config-table-password-2fa-vault-configured")),
                                                ),
                                        )
                                        .child(
                                            crate::components::button::badge(theme().ok_ink)
                                                .text_size(font_px(9.5))
                                                .child(t!("settings-config-table-locked-stance")),
                                        ),
                                )
                                .child(
                                    div()
                                        .font_family(FONT_MONO)
                                        .text_size(font_px(11.0))
                                        .text_color(text_muted())
                                        .line_height(px(16.0))
                                        .child(t!("settings-config-table-database-and-keys-are-secured")),
                                )
                                .child(
                                    div()
                                        .flex()
                                        .justify_end()
                                        .gap(px(8.0))
                                        .child(
                                            div()
                                                .id("btn-lock-vault-now")
                                                .px(px(12.0))
                                                .py(px(6.0))
                                                .bg(bg_control())
                                                .border_1()
                                                .border_color(border_default())
                                                .cursor_pointer()
                                                .hover(|s| s.bg(bg_row_hover()))
                                                .on_click(move |_ev, _window, cx| {
                                                    app_lock_now.update(cx, |this, cx| {
                                                        this.lock(cx);
                                                    });
                                                })
                                                .child(
                                                    div()
                                                        .font_family(FONT_MONO)
                                                        .text_size(font_px(11.0))
                                                        .text_color(text_primary())
                                                        .child(t!("settings-config-table-lock-vault-now-l")),
                                                ),
                                        ),
                                ),
                        )
                    }
                } else {
                    None
                })
                .children((section == SettingsSection::Security && is_auth_enabled).then(|| vault_manage::render(vault_form.0, vault_form.1, app.clone())))
                .children(settings.edit_error.clone().map(|e| div().px(px(14.0)).py(px(8.0)).font_family(FONT_MONO).text_size(font_px(10.5)).text_color(theme().crit).child(e)))
                .children((hidden_settings > 0).then(|| {
                    div()
                        .px(px(14.0))
                        .py(px(8.0))
                        .font_family(FONT_MONO)
                        .text_size(font_px(10.0))
                        .text_color(text_faint())
                        .child(t!("settings-config-table-more-in-this-section-not", hidden_settings = hidden_settings, hidden_settings2 = if hidden_settings == 1 { t!("settings-config-table-its") } else { t!("settings-config-table-theyre") }))
                }))
                .children(sec_rows.into_iter().enumerate().map(|(idx, row)| {
                    let is_even = idx % 2 == 0;
                    let field = row.get_field(&row.row_id);
                    let leaf = row.row_id.split_once('.').map(|(_, k)| k).unwrap_or(&row.row_id);
                    let label = crate::i18n::tx(&format_field_label(leaf)).to_string();
                    let desc = field.and_then(|f| f.help.as_deref()).map(|h| crate::i18n::tx(h).to_string()).unwrap_or_default();
                    let is_changed = config.is_field_changed(&row.row_id);

                    let is_bool = matches!(field.map(|f| &f.field_type), Some(FieldType::Bool));
                    let is_int = matches!(field.map(|f| &f.field_type), Some(FieldType::Integer));
                    let is_open = open_dropdown == Some(row.row_id.as_str());

                    let display_val = format_display_value(leaf, field);
                    let (options, _selected_idx, allow_custom) = get_field_options(leaf, field, &display_val, is_bool);

                    let row_id_toggle = row.row_id.clone();
                    let row_id_reset = row.row_id.clone();
                    let init_val = display_val.clone();
                    let app_toggle = app.clone();
                    let app_reset = app.clone();

                    div()
                        .p(px(14.0))
                        .bg(if is_even { bg_app() } else { bg_panel() })
                        .border_b_1()
                        .border_color(border_row())
                        .flex()
                        .flex_col()
                        .gap(px(6.0))
                        .child(
                            div()
                                .flex()
                                .items_start()
                                .justify_between()
                                .gap(px(16.0))
                                // Left Column: Title, Description, and Metadata
                                .child(
                                    div()
                                        .flex_1()
                                        .min_w(px(0.0))
                                        .flex()
                                        .flex_col()
                                        .gap(px(2.0))
                                        .child(
                                            div()
                                                .flex()
                                                .items_center()
                                                .gap(px(8.0))
                                                .child(
                                                    div()
                                                        .font_family(FONT_MONO)
                                                        .text_size(font_px(11.0))
                                                        .font_weight(FontWeight::BOLD)
                                                        .text_color(if is_changed { theme().warn } else { text_primary() })
                                                        .child(label),
                                                )
                                                .children(is_changed.then(|| {
                                                    crate::components::button::badge(theme().warn)
                                                        .text_size(font_px(8.5))
                                                        .font_weight(FontWeight::BOLD)
                                                        .child(t!("settings-config-table-changed"))
                                                })),
                                        )
                                        .child(
                                            div()
                                                .font_family(FONT_MONO)
                                                .text_size(font_px(10.0))
                                                .text_color(text_muted())
                                                .line_height(relative(1.4))
                                                .child(desc),
                                        ),
                                )
                                // Right Column: Interactive Dropdown Button and Reset Control
                                .child(
                                    div()
                                        .flex_none()
                                        .flex()
                                        .items_center()
                                        .gap(px(6.0))
                                        .child(
                                            div()
                                                .id(ElementId::NamedInteger("btn-setting-dropdown".into(), idx as u64))
                                                .px(px(10.0))
                                                .py(px(5.0))
                                                .bg(if is_open { bg_row_selected() } else { bg_control() })
                                                .border_1()
                                                .border_color(if is_open { theme().ok } else { border_default() })
                                                .text_color(if is_open { theme().ok } else { text_primary() })
                                                .font_family(FONT_MONO)
                                                .text_size(font_px(10.5))
                                                .font_weight(FontWeight::MEDIUM)
                                                .cursor_pointer()
                                                .hover(|s| s.bg(bg_row_hover()))
                                                .on_click(move |_ev, _window, cx| {
                                                    let rid = row_id_toggle.clone();
                                                    let ival = init_val.clone();
                                                    app_toggle.update(cx, |this, cx| {
                                                        this.toggle_settings_dropdown(&rid, &ival, cx);
                                                    });
                                                })
                                                .flex()
                                                .items_center()
                                                .gap(px(6.0))
                                                .child(display_val.clone())
                                                .child(div().text_size(font_px(8.0)).text_color(text_fainter()).child(if is_open { "▲" } else { "▼" })),
                                        )
                                        .children(is_changed.then(|| {
                                            div()
                                                .id(ElementId::NamedInteger("btn-reset-field".into(), idx as u64))
                                                .px(px(6.0))
                                                .py(px(5.0))
                                                .bg(bg_control())
                                                .border_1()
                                                .border_color(border_default())
                                                .text_color(text_faint())
                                                .font_family(FONT_MONO)
                                                .text_size(font_px(9.5))
                                                .cursor_pointer()
                                                .hover(|s| s.bg(bg_row_hover()).text_color(text_primary()))
                                                .on_click(move |_ev, _window, cx| {
                                                    let rid = row_id_reset.clone();
                                                    app_reset.update(cx, |this, cx| {
                                                        this.reset_config_field(&rid, cx);
                                                    });
                                                })
                                                .child("↺")
                                        })),
                                ),
                        )
                        // Expanded Dropdown Overlay Menu
                        .children(is_open.then(|| {
                            let app_custom_apply = app.clone();
                            let app_custom_close = app.clone();
                            let row_id_custom = row.row_id.clone();
                            let row_id_close = row.row_id.clone();

                            div()
                                .id(ElementId::NamedInteger("dropdown-panel".into(), idx as u64))
                                .mt(px(4.0))
                                .p(px(6.0))
                                .bg(bg_panel())
                                .border_1()
                                .border_color(border_default())
                                .flex()
                                .flex_col()
                                .gap(px(4.0))
                                .child({
                                    let has_options = !options.is_empty();
                                    div()
                                        .flex()
                                        .flex_col()
                                        .gap(px(4.0))
                                        .children(options.into_iter().enumerate().map(|(opt_idx, opt)| {
                                            let is_active = display_val.eq_ignore_ascii_case(&opt.value)
                                                || (is_bool && display_val.eq_ignore_ascii_case(&opt.label));
                                            let app_opt = app.clone();
                                            let row_id_opt = row.row_id.clone();
                                            let val_opt = opt.value.clone();

                                            div()
                                                .id(ElementId::NamedInteger(format!("opt-{}", row.row_id).into(), opt_idx as u64))
                                                .px(px(8.0))
                                                .py(px(5.0))
                                                .bg(if is_active { bg_row_selected() } else { hex_rgba(0, 0.0) })
                                                .hover(|s| s.bg(bg_row_hover()))
                                                .cursor_pointer()
                                                .flex()
                                                .items_center()
                                                .justify_between()
                                                .on_click(move |_ev, _window, cx| {
                                                    let rid = row_id_opt.clone();
                                                    let val_str = val_opt.clone();
                                                    app_opt.update(cx, |this, cx| {
                                                        if is_bool {
                                                            let b = val_str == "true";
                                                            this.update_config_field(&rid, serde_json::Value::Bool(b), cx);
                                                        } else if is_int {
                                                            if let Ok(n) = val_str.parse::<i64>() {
                                                                this.update_config_field(&rid, serde_json::Value::Number(serde_json::Number::from(n)), cx);
                                                            }
                                                        } else {
                                                            this.update_config_field(&rid, serde_json::Value::String(val_str), cx);
                                                        }
                                                        this.close_settings_dropdown(cx);
                                                    });
                                                })
                                                .child(
                                                    div()
                                                        .flex()
                                                        .items_center()
                                                        .gap(px(8.0))
                                                        .child(
                                                            div()
                                                                .font_family(FONT_MONO)
                                                                .text_size(font_px(10.5))
                                                                .font_weight(if is_active { FontWeight::BOLD } else { FontWeight::NORMAL })
                                                                .text_color(if is_active { theme().ok } else { text_primary() })
                                                                .child(opt.label),
                                                        )
                                                        .child(
                                                            div()
                                                                .font_family(FONT_MONO)
                                                                .text_size(font_px(9.5))
                                                                .text_color(text_fainter())
                                                                .child(format!("· {}", opt.desc)),
                                                        ),
                                                )
                                                .children(is_active.then(|| {
                                                    div()
                                                        .font_family(FONT_MONO)
                                                        .text_size(font_px(10.0))
                                                        .text_color(theme().ok)
                                                        .child("✓")
                                                }))
                                        }))
                                        .children(allow_custom.then(|| {
                                            let mut custom_row = div();
                                            if has_options {
                                                custom_row = custom_row.mt(px(4.0)).pt(px(6.0)).border_t_1().border_color(border_panel());
                                            }
                                            custom_row
                                                .flex()
                                                .items_center()
                                        .gap(px(8.0))
                                        .child(
                                            div()
                                                .font_family(FONT_MONO)
                                                .text_size(font_px(9.5))
                                                .font_weight(FontWeight::BOLD)
                                                .text_color(text_dimmer())
                                                .child(t!("settings-config-table-or-enter-custom-value")),
                                        )
                                        .child(
                                            if let Some(ref input) = custom_setting_input {
                                                div()
                                                    .flex_1()
                                                    .child(
                                                        Input::new(input)
                                                            .font_family(FONT_MONO)
                                                            .text_size(font_px(11.0))
                                                            .bg(bg_app())
                                                            .rounded(px(2.0))
                                                    )
                                                    .into_any_element()
                                            } else {
                                                div()
                                                    .font_family(FONT_MONO)
                                                    .text_size(font_px(11.0))
                                                    .text_color(text_muted())
                                                    .child(custom_input.clone())
                                                    .into_any_element()
                                            }
                                        )
                                        .child(
                                            div()
                                                .id("btn-apply-custom-value")
                                                .px(px(8.0))
                                                .py(px(4.0))
                                                .bg(theme().ok)
                                                .border_1()
                                                .border_color(border_default())
                                                .text_color(bg_window())
                                                .font_family(FONT_MONO)
                                                .text_size(font_px(9.5))
                                                .font_weight(FontWeight::BOLD)
                                                .cursor_pointer()
                                                .hover(|s| s.bg(rgb(0x4ade80)))
                                                .on_click(move |_ev, _window, cx| {
                                                    let rid = row_id_custom.clone();
                                                    app_custom_apply.update(cx, |this, cx| {
                                                        this.apply_settings_custom_input(&rid, cx);
                                                    });
                                                })
                                                .child(t!("settings-config-table-apply")),
                                        )
                                        .child(
                                            icon_button("btn-cancel-custom-value", TablerIcon::X, false)
                                                .on_click(move |_ev, _window, cx| {
                                                    let _ = &row_id_close;
                                                    app_custom_close.update(cx, |this, cx| {
                                                        this.close_settings_dropdown(cx);
                                                    });
                                                }),
                                        )
                                }))
                        })
                }))
        }))
        )
        // Bottom Action Bar: Reset Section and Save Buttons
        .child(
            div()
                .h(px(44.0))
                .flex_none()
                .flex()
                .items_center()
                .justify_between()
                .px(px(14.0))
                .bg(bg_panel())
                .border_t_1()
                .border_color(border_panel())
                .child(
                    div()
                        .id("btn-reset-section")
                        .px(px(9.0))
                        .py(px(5.0))
                        .bg(bg_control())
                        .border_1()
                        .border_color(border_default())
                        .text_color(if has_section_changes { theme().warn } else { text_faint() })
                        .cursor_pointer()
                        .hover(|s| s.bg(bg_row_hover()))
                        .on_click(move |_ev, _window, cx| {
                            if has_section_changes {
                                let prefix = sec_prefix_id.clone();
                                app_reset.update(cx, |this, cx| {
                                    this.close_settings_dropdown(cx);
                                    this.reset_config_section(&prefix, cx);
                                });
                            }
                        })
                        .child(t!("settings-config-table-reset-section")),
                )
                .child(
                    div()
                        .id("btn-edit-config-toml")
                        .px(px(9.0))
                        .py(px(5.0))
                        .bg(bg_control())
                        .border_1()
                        .border_color(border_default())
                        .text_color(text_secondary())
                        .cursor_pointer()
                        .hover(|s| s.bg(bg_row_hover()))
                        .on_click(move |_ev, _window, cx| {
                            app_edit.read(cx).open_config_file();
                        })
                        .child(t!("settings-config-table-edit-config-toml")),
                )
                .child(div().flex_1())
                .child(
                    div()
                        .id("btn-save-settings")
                        .px(px(11.0))
                        .py(px(6.0))
                        .bg(if total_changed > 0 { theme().ok } else { bg_control() })
                        .border_1()
                        .border_color(if total_changed > 0 { theme().ok } else { border_default() })
                        .text_color(if total_changed > 0 { bg_window() } else { text_faint() })
                        .font_weight(FontWeight::BOLD)
                        .cursor_pointer()
                        .hover(|s| s.bg(if total_changed > 0 { rgb(0x4ade80) } else { bg_control() }))
                        .on_click(move |_ev, _window, cx| {
                            if total_changed > 0 {
                                app_save.update(cx, |this, cx| {
                                    this.close_settings_dropdown(cx);
                                    this.save_config(cx);
                                });
                            }
                        })
                        .child(if total_changed > 0 {
                            t!("settings-config-table-save-s-pending", total_changed = total_changed)
                        } else {
                            t!("settings-config-table-save-s").to_string()
                        }),
                ),
        )
}
