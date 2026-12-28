use gpui_kit::*;
use crate::components::danger_zone_state::DangerZoneState;
use crate::vault::Vault;
use crate::views::config::state::ConfigsState;
use crate::views::files::FilesState;
use crate::views::users::UsersState;
use crate::views::firewall::{detect_firewall_status, FirewallOperationalState, FirewallState};
use crate::host::LocalHost;
use crate::config::CrowConfigManager;
use crate::views::lock::{
    LockState, SetupState,
};
use crate::views::onboard::OnboardState;
use crate::journal::{
    JournalQuery,
    reader::read_journal_for_server,
    retention::{read_retention, read_retention_for_server},
};
use crate::views::logs::JournalState;
use crate::views::overview::{
    collector::{
        collect_processes_for_server, collect_services_for_server, collect_sockets_for_server,
    },
    OverviewState,
};

pub mod danger;
mod keyring;
pub mod server_facts;
pub mod fleet_csv;
pub mod fleet_run;
pub mod recovery;
pub mod terminal;
pub mod history_view;
mod files;
pub mod firewall;
mod updates;
pub use updates::UpdateState;
mod users;
mod host_actions;
mod render;
mod keyboard;
mod poll;
mod tabs;
pub mod settings;
mod session;
pub mod onboard;
pub mod overview;
pub mod keys;
pub mod appearance;
pub mod language;
pub mod clock;
pub mod edit_server;
pub mod page_tabs;
pub mod archive;
pub mod configs;
pub mod region;
mod journal;
mod clankers;
pub mod providers;
pub mod topology;
pub mod palette;
pub mod plugins;
pub mod user_plugins;
pub mod user_plugin_fleet;
pub mod user_plugin_settings;
pub mod user_plugin_badges;
pub mod notify;
pub mod containers;
pub mod dokku;
pub mod bastions;
pub mod patching;
pub mod rollouts;
pub mod drift;
pub mod hardening;
pub mod certificates;
pub mod people;
pub mod logsearch;
pub mod checks;
pub mod incidents;
pub mod dr;
pub mod team;
mod secrets;
pub mod password_login;
pub mod vault_manage;
mod lab;
pub mod groups;
pub mod wire;
pub mod agent;
pub mod disk;

use crate::views::fleet::lab_state::LocalLabState;
use crate::views::fleet::FleetState;
use crate::views::settings::clankers_state::ClankersState;
use crate::views::settings::keys_state::KeysState;
use crate::views::settings::state::SettingsState;
use crate::views::settings::lab::LabState;
use configs::{load_configs, log_config_core_self_check};
use poll::seed_metrics;
use tabs::initial_tabs;

/// When history was last sampled and pruned, and when this run of Crow
/// started watching (ERR-84).
#[derive(Clone, Copy, Debug, Default)]
pub struct HistoryClock {
    pub last_tick: u64,
    pub last_prune: i64,
    pub watch_started: i64,
    pub rows_written: usize,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Screen {
    Server,
    Fleet,
    Settings,
    Onboard,
    /// Fleet configuration: the side-menu pages that change how the fleet runs.
    FleetSetup,
    /// Topology & DR: the fleet map and recovery plans.
    Topology,
    VaultSetup,
    /// Outbound Wire & Egress Traceability monitor (`ERR-216`).
    Wire,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum SettingsSection {
    General,
    Connection,
    Keys,
    Security,
    Servers,
    /// Background service (`crow --agent`) & performance bottleneck rules (ERR-208).
    Agent,
    Components,
    Clankers,
    Providers,
    /// Integrations, off until switched on (ERR-138).
    Plugins,
    Personalisation,
}

impl SettingsSection {
    pub fn id_prefix(&self) -> &'static str {
        match self {
            SettingsSection::General => "general",
            SettingsSection::Connection => "connection",
            SettingsSection::Keys => "keys",
            SettingsSection::Security => "security",
            SettingsSection::Servers => "servers",
            SettingsSection::Agent => "agent",
            SettingsSection::Components => "components",
            SettingsSection::Clankers => "clankers",
            SettingsSection::Providers => "providers",
            SettingsSection::Plugins => "plugins",
            SettingsSection::Personalisation => "appearance",
        }
    }
}

#[derive(Clone, Debug)]
pub struct ClankerEditModalState {
    pub provider_id: String,
    pub display_name: String,
    /// Whether a key is already stored (the field starts empty either way).
    pub has_key: bool,
    /// Current model and endpoint, to prefill the inputs.
    pub model: String,
    pub base_url: String,
    pub error_message: Option<String>,
}

/// The lock screen's inputs (created on render: they need the window).
pub struct LockInputs {
    pub password: Entity<gpui_kit::component::input::InputState>,
    pub code: Entity<gpui_kit::component::input::InputState>,
    pub _events: Vec<Subscription>,
}

/// Vault setup's inputs (created on render: they need the window).
pub struct SetupInputs {
    pub password: Entity<gpui_kit::component::input::InputState>,
    pub confirm: Entity<gpui_kit::component::input::InputState>,
    pub code: Entity<gpui_kit::component::input::InputState>,
    pub _events: Vec<Subscription>,
}

/// The Clankers edit dialog's inputs (created on render: they need the window).
pub struct ClankerInputs {
    pub provider_id: String,
    pub key: Entity<gpui_kit::component::input::InputState>,
    pub model: Entity<gpui_kit::component::input::InputState>,
    pub base_url: Entity<gpui_kit::component::input::InputState>,
    pub _events: Vec<Subscription>,
}



/// The server pages that each show one overview table.
pub fn is_table_page(view: &str) -> bool {
    matches!(view, "services" | "processes" | "sockets")
}

pub struct CrowApp {
    focus_handle: FocusHandle,

    // App shell
    pub vault: Vault,
    pub config: CrowConfigManager,
    pub screen: Screen,
    /// Sub-view of the Server screen ("overview", "logs", "config", ...).
    pub active_view: String,
    /// The sub-view each open server tab was last on, so switching tabs
    /// returns to it. Unvisited tabs open on the overview.
    pub tab_views: std::collections::HashMap<String, String>,
    pub menu_open: bool,
    /// Audit log screen filters (ERR-75).
    pub audit_filter: crate::views::audit::model::AuditFilter,
    pub palette_open: bool,
    pub palette: palette::PaletteState,
    /// Which plugins are switched on (ERR-138).
    pub plugins: plugins::PluginsState,
    /// The Email plugin (ERR-139): its settings, form and dispatcher.
    pub email: notify::EmailState,
    pub email_inputs: Option<notify::EmailInputs>,
    /// The server's Containers page (ERR-140).
    pub containers: containers::ContainersState,
    /// The server's Dokku PaaS page (ERR-203..ERR-210).
    pub dokku: dokku::DokkuState,
    pub dokku_inputs: Option<dokku::DokkuInputs>,
    /// Outbound Wire & Egress Traceability monitor (ERR-211..ERR-218).
    pub wire: wire::WireState,
    pub wire_inputs: Option<wire::WireInputs>,
    /// Background service (`crow --agent`) & bottleneck rules (ERR-208).
    pub agent: agent::AgentState,
    /// Fleet Setup → PATCHING (ERR-141).
    pub patching: patching::PatchingState,
    /// Fleet Setup → ROLLOUTS (ERR-142).
    pub rollouts: rollouts::RolloutState,
    pub rollout_inputs: Option<rollouts::RolloutInputs>,
    /// Fleet Setup → DRIFT (ERR-143).
    pub drift_page: drift::DriftPageState,
    /// Fleet Setup → HARDENING (ERR-145).
    pub hardening: hardening::HardeningState,
    /// Fleet Setup → CERTIFICATES (ERR-146).
    pub certificates: certificates::CertificatesState,
    /// Fleet Setup → PEOPLE (ERR-144).
    pub people: people::PeopleState,
    /// Fleet Setup → LOG SEARCH (ERR-147).
    pub log_search: logsearch::LogSearchState,
    /// Fleet Setup → CHECKS (ERR-148).
    pub checks: checks::ChecksState,
    /// Fleet Setup → INCIDENTS (ERR-149).
    pub incidents: incidents::IncidentsState,
    /// Fleet Setup → DR PLANS (ERR-151).
    pub dr: dr::DrState,
    pub dr_inputs: Option<dr::DrInputs>,
    /// Members, roles and who's signed in (ERR-150).
    pub team: team::TeamState,
    pub sidebar_collapsed: bool,
    pub show_about_modal: bool,
    pub about_copied_toast: bool,
    pub key_inputs: Option<crate::app::keys::KeyModalInputs>,
    pub custom_setting_input: Option<crate::app::settings::CustomSettingInput>,
    pub config_search: Option<crate::app::configs::ConfigSearchInput>,

    // Shared server context
    pub fleet: FleetState,

    // Feature state, one per screen/surface
    pub lock_state: LockState,
    pub setup_state: SetupState,
    pub onboard_state: OnboardState,
    /// The Add Server wizard's text fields (created on first render: inputs
    /// need the window).
    pub onboard_inputs: Option<onboard::OnboardInputs>,
    /// Focus `onboard_state.focus`'s field on the next render.
    pub onboard_focus_pending: bool,
    /// The Services and Processes pages' search boxes (created on first render).
    pub services_search: Option<overview::TableSearch>,
    pub processes_search: Option<overview::TableSearch>,
    pub users_search: Option<overview::TableSearch>,
    pub firewall_search: Option<overview::TableSearch>,
    /// Servers whose distro/kernel Crow has tried to read this run.
    pub server_facts_tried: std::collections::HashSet<String>,
    /// The titlebar's clocks: your zone and each server's offset.
    pub clock: clock::ClockState,
    /// The add-rule dialog's text fields, while it's open.
    pub firewall_rule_inputs: Option<firewall::FirewallRuleInputs>,
    pub logs_search: Option<overview::TableSearch>,
    /// New User dialog's text inputs (created while it's open).
    pub new_user_inputs: Option<crate::views::users::NewUserInputs>,
    /// Inspector SET PASSWORD inputs (while the form is open).
    pub password_inputs: Option<crate::views::users::PasswordInputs>,
    /// The Fleet page's background picture, as drawn.
    pub fleet_background: appearance::FleetBackground,
    /// The identity bar's country picker is open (manual region override).
    pub region_picker_open: bool,
    /// Focus the current table page's search box on the next render (`/`).
    pub table_search_focus_pending: bool,
    pub overview: OverviewState,
    pub disk_drawer_open: bool,
    pub disk_drawer_loading: bool,
    pub journal: JournalState,
    pub configs: ConfigsState,
    /// Live editor for the selected plain-text config (see ConfigTextEditor).
    pub config_text_editor: Option<configs::ConfigTextEditor>,
    /// Inline field edit in the structured config editor.
    pub structured_field_edit: Option<configs::StructuredFieldEdit>,
    /// A never-on-prod change awaiting typed confirmation.
    pub risk_confirm: Option<configs::RiskConfirm>,
    /// The fleet map (ERR-120).
    pub topology: crate::views::topology::state::TopologyState,
    /// The add-a-key form under a structured editor heading (ERR-103).
    pub section_add: Option<configs::SectionAdd>,
    pub files: FilesState,
    pub danger: DangerZoneState,
    pub users: UsersState,
    pub firewall: FirewallState,
    pub keys: KeysState,
    pub local_lab: LocalLabState,
    pub clankers: ClankersState,
    /// Settings → Providers: accounts and the open form (ERR-45).
    pub providers: providers::ProvidersState,
    pub provider_inputs: Option<providers::ProviderFormInputs>,
    pub clanker_inputs: Option<ClankerInputs>,
    /// Fleet → IMPORT FROM PROVIDERS.
    pub import: providers::ImportState,
    /// Fleet → PROVISION CLOUD INSTANCE (ERR-224).
    pub provision: providers::ProvisionState,
    pub provision_inputs: Option<providers::ProvisionInputs>,
    /// The lock screen's password and 2FA code inputs (while locked).
    pub lock_inputs: Option<LockInputs>,
    /// Vault setup's password, confirm and 2FA code inputs.
    pub setup_inputs: Option<SetupInputs>,
    /// Snapshot-first offer before a lockout-risk change (ERR-48).
    pub snapshot_offer: Option<configs::SnapshotOffer>,
    /// Danger Zone → SNAPSHOTS: the active server's provider snapshots.
    pub snapshots_panel: Option<danger::SnapshotsPanel>,
    /// A fleet-wide run being planned, running, or just finished (ERR-79).
    pub fleet_runner: Option<fleet_run::FleetRunner>,
    /// How a run that went on in the background ended.
    pub run_toast: Option<fleet_run::RunToast>,
    /// The Edit server dialog, while it's open (ERR-166).
    pub edit_server: Option<edit_server::EditServer>,
    /// Systemd unit viewer & editor modal, while it's open (ERR-229..ERR-233).
    pub unit_editor: Option<crate::views::overview::unit_editor::UnitEditorState>,
    pub unit_editor_inputs: Option<crate::views::overview::unit_editor::UnitEditorInputs>,
    /// Crow's own pages open as tabs (ERR-190), in order.
    pub page_tabs: Vec<page_tabs::PageTab>,
    /// Why a server can't be reached, and the fix (ERR-89).
    pub recovery: Option<recovery::RecoveryPanel>,
    /// Terminal workspaces by server id, and the task pumping them (ERR-93, ERR-95).
    pub terminals: std::collections::HashMap<String, terminal::TerminalWorkspace>,
    pub terminal_pump: Option<Task<()>>,
    pub terminal_rename: Option<terminal::TabRename>,
    /// Blinking cursor phase (on?) and when it last flipped.
    pub terminal_blink: (bool, std::time::Instant),
    /// Metrics history bookkeeping (ERR-84).
    pub history: HistoryClock,
    /// Servers whose last history sample was unreachable (ERR-85).
    pub history_down: std::collections::HashSet<String>,
    /// When servers' TLS certificates were last read (ERR-99).
    pub cert_last_check: i64,
    /// History view (ERR-86): range, pointer position (0..=1), cached data.
    pub history_range: crate::metrics::chart::Range,
    pub history_hover: Option<f32>,
    pub history_view: Option<history_view::HistoryCache>,
    /// Turn off SSH password login (ERR-34).
    pub password_login: Option<password_login::PasswordLoginFlow>,
    /// Something the user should know about their stored secrets (moved,
    /// lost with the keyring, ...), shown on Providers and Clankers.
    pub secrets_notice: Option<String>,
    /// Last key press or click, for auto-lock.
    pub last_activity: std::time::Instant,
    /// The security stance panel is open (titlebar badge).
    pub stance_panel_open: bool,
    /// Older AI keys are still in plain text (checked when keys load, so
    /// rendering never waits on the database).
    pub plaintext_ai_keys: bool,
    /// A secret save waiting for the user to choose a stance (first secret
    /// while Open, ERR-60).
    pub pending_secret: Option<secrets::PendingSecret>,
    /// The stance choice's "I understand" box.
    pub stance_choice_ack: bool,
    /// Vault & Security: change password / go back to Open.
    pub vault_form: vault_manage::VaultFormState,
    pub vault_form_inputs: Option<vault_manage::VaultFormInputs>,
    pub settings: SettingsState,
    /// UI components sandbox (Settings → Components).
    pub lab_state: LabState,

    pub _metrics_poll_task: Task<()>,
    /// Deletes archived servers' stored data once its window has closed.
    pub _archive_purge_task: Task<()>,
    pub _update_task: Task<()>,
    pub update: updates::UpdateState,
}

impl CrowApp {
    pub fn new(window: &mut Window, cx: &mut Context<Self>) -> Self {
        let vault = Vault::open_default().expect("Failed to initialize vault storage");
        let config = CrowConfigManager::load();
        // The language first: everything built from here on is in it.
        let language_code = config.get_field(language::LANGUAGE).and_then(|f| f.value.as_str().map(str::to_string)).unwrap_or_default();
        let language_error = crate::i18n::select(&language_code).err().map(|e| {
            let _ = crate::i18n::select(crate::i18n::ENGLISH);
            (false, t!("app-language-couldnt-load", code = language_code, e = e))
        });

        // Vault records: servers, SSH key hub (with an initial disk scan), AI providers
        let (servers, archived, keys, clanker_providers) = match vault.db().lock() {
            Ok(db) => (
                db.list_servers().unwrap_or_default(),
                db.list_archived_servers().unwrap_or_default(),
                KeysState::load(&db),
                db.list_clanker_providers().unwrap_or_default(),
            ),
            Err(_) => (Vec::new(), Vec::new(), KeysState::new(Vec::new(), Vec::new(), Vec::new(), Vec::new(), None), Vec::new()),
        };

        crate::host::update_directory(&servers, &keys.enrolled);
        log_config_core_self_check();

        let saved_tabs = vault.db().lock().ok().and_then(|db| db.flag(tabs::OPEN_TABS));
        let tabs = initial_tabs(&servers, saved_tabs.as_deref());
        let saved_pages = vault.db().lock().ok().and_then(|db| db.flag(page_tabs::OPEN_PAGES)).map(|s| page_tabs::parse(&s)).unwrap_or_default();

        let onboard_state = OnboardState::new(&keys.enrolled);

        // Only this machine is sampled before the first frame: a remote server
        // means ssh, and one that doesn't answer held the window black for its
        // whole connect timeout. The first poll tick fetches the rest.
        let local: Vec<crate::vault::db::ServerRecord> = servers.iter().filter(|s| crate::host::is_this_machine(s)).cloned().collect();
        let (metrics_store, mut buffered_stores) = seed_metrics(&local);

        let is_first_local = servers.first().map(crate::host::is_this_machine).unwrap_or(false);

        let initial_journal = match servers.first() {
            Some(first_srv) if is_first_local => read_journal_for_server(first_srv, &JournalQuery::default()),
            _ => Vec::new(),
        };

        let (journal_retention, journal_telemetry) = if is_first_local {
            servers.first().map(read_retention_for_server).unwrap_or_else(|| read_retention(&LocalHost))
        } else {
            read_retention(&LocalHost)
        };

        let (initial_services, initial_processes, initial_sockets) = if is_first_local {
            if let Some(first_srv) = servers.first() {
                (
                    collect_services_for_server(first_srv),
                    collect_processes_for_server(first_srv),
                    collect_sockets_for_server(first_srv),
                )
            } else {
                (Vec::new(), Vec::new(), Vec::new())
            }
        } else {
            (Vec::new(), Vec::new(), Vec::new())
        };

        // Backfill the first server's seeded sample with its initial tables if local.
        if is_first_local {
            if let Some(first_srv) = servers.first() {
                for key in [&first_srv.id, &first_srv.name] {
                    if let Some(sample) = buffered_stores.get_mut(key).and_then(|buf| buf.samples.back_mut()) {
                        sample.services = initial_services.clone();
                        sample.processes = initial_processes.clone();
                        sample.sockets = initial_sockets.clone();
                    }
                }
            }
        }

        // Nothing is probed here: the lab's plugins are checked when they're
        // on and looked at (ERR-138).
        let lab_nodes = Vec::new();

        let initial_firewall_state = if is_first_local {
            servers
                .first()
                .map(|s| detect_firewall_status(s))
                .unwrap_or_else(|| FirewallOperationalState::Unmanaged {
                    detected_binaries: Vec::new(),
                    reason: t!("app-no-server-is-enrolled-yet").into(),
                })
        } else {
            FirewallOperationalState::Unmanaged {
                detected_binaries: Vec::new(),
                reason: t!("app-detecting").into(),
            }
        };
        let configs = if is_first_local {
            load_configs(servers.first(), &initial_firewall_state)
        } else {
            load_configs(None, &initial_firewall_state)
        };
        // The journald editor shows the real journald.conf when there is one.
        let journal_retention = configs
            .states
            .get("journald.conf")
            .map(|st| crate::journal::retention::parse_journald_conf(&st.current_content))
            .unwrap_or(journal_retention);

        let (saved_panel_collapsed, saved_panel_height) = vault.db().lock().ok().map(|db| {
            let col = db.flag(crate::views::fleet::state::FLEET_PANEL_COLLAPSED_FLAG).as_deref() == Some("1");
            let h = db.flag(crate::views::fleet::state::FLEET_PANEL_HEIGHT_FLAG).and_then(|s| s.parse::<f32>().ok()).unwrap_or(260.0);
            (col, h)
        }).unwrap_or((false, 260.0));

        let mut app = Self {
            focus_handle: cx.focus_handle(),
            vault,
            config,
            lock_state: LockState::default(),
            setup_state: SetupState::default(),
            screen: Screen::Fleet,
            menu_open: false,
            audit_filter: Default::default(),
            settings: SettingsState { language: language::LanguageState { message: language_error, ..Default::default() }, ..Default::default() },
            fleet: {
                let mut fleet = FleetState::new(servers, tabs, metrics_store, buffered_stores);
                fleet.archived = archived;
                fleet.bottom_panel_collapsed = saved_panel_collapsed;
                if saved_panel_height >= crate::views::fleet::state::FLEET_PANEL_MIN_HEIGHT {
                    fleet.bottom_panel_height = saved_panel_height;
                    fleet.bottom_panel_last_height = saved_panel_height;
                }
                fleet
            },
            active_view: "overview".to_string(),
            tab_views: std::collections::HashMap::new(),
            overview: OverviewState::new(initial_services, initial_processes, initial_sockets),
            disk_drawer_open: false,
            disk_drawer_loading: false,
            configs,
            config_text_editor: None,
            structured_field_edit: None,
            risk_confirm: None,
            section_add: None,
            topology: Default::default(),
            palette_open: false,
            palette: Default::default(),
            plugins: Default::default(),
            email: Default::default(),
            email_inputs: None,
            containers: Default::default(),
            dokku: Default::default(),
            dokku_inputs: None,
            wire: Default::default(),
            wire_inputs: None,
            agent: Default::default(),
            patching: Default::default(),
            rollouts: Default::default(),
            rollout_inputs: None,
            drift_page: Default::default(),
            hardening: Default::default(),
            certificates: Default::default(),
            people: Default::default(),
            log_search: Default::default(),
            checks: Default::default(),
            incidents: Default::default(),
            dr: Default::default(),
            dr_inputs: None,
            team: Default::default(),
            sidebar_collapsed: false,
            keys,
            files: FilesState::default(),
            danger: DangerZoneState::default(),
            onboard_state,
            onboard_inputs: None,
            onboard_focus_pending: false,
            services_search: None,
            processes_search: None,
            users_search: None,
            firewall_search: None,
            server_facts_tried: std::collections::HashSet::new(),
            clock: Default::default(),
            firewall_rule_inputs: None,
            logs_search: None,
            new_user_inputs: None,
            password_inputs: None,
            fleet_background: Default::default(),
            region_picker_open: false,
            table_search_focus_pending: false,
            lab_state: LabState::new(window, cx),
            key_inputs: None,
            custom_setting_input: None,
            config_search: None,
            _metrics_poll_task: Self::spawn_metrics_poll(cx),
            _archive_purge_task: Self::spawn_archive_purge(cx),
            _update_task: Self::spawn_update_check(cx),
            update: updates::UpdateState::default(),
            journal: JournalState::new(initial_journal, journal_retention, journal_telemetry),
            local_lab: LocalLabState::new(lab_nodes),
            show_about_modal: false,
            about_copied_toast: false,
            clankers: ClankersState::new(clanker_providers),
            users: UsersState::new(),
            firewall: FirewallState::new(initial_firewall_state),
            providers: Default::default(),
            provider_inputs: None,
            clanker_inputs: None,
            import: Default::default(),
            provision: Default::default(),
            provision_inputs: None,
            snapshot_offer: None,
            snapshots_panel: None,
            fleet_runner: None,
            run_toast: None,
            edit_server: None,
            unit_editor: None,
            unit_editor_inputs: None,
            page_tabs: saved_pages,
            recovery: None,
            terminals: std::collections::HashMap::new(),
            terminal_pump: None,
            terminal_rename: None,
            terminal_blink: (true, std::time::Instant::now()),
            history: HistoryClock { watch_started: chrono::Utc::now().timestamp(), ..Default::default() },
            history_down: Default::default(),
            cert_last_check: 0,
            history_range: crate::metrics::chart::Range::Day,
            history_hover: None,
            history_view: None,
            password_login: None,
            setup_inputs: None,
            lock_inputs: None,
            secrets_notice: None,
            last_activity: std::time::Instant::now(),
            stance_panel_open: false,
            plaintext_ai_keys: false,
            pending_secret: None,
            stance_choice_ack: false,
            vault_form: Default::default(),
            vault_form_inputs: None,
        };
        app.init_wire();
        app.refresh_agent_state(cx);
        app.refresh_providers();
        app.load_plugins();
        app.load_email();
        // The add-server wizard lists lab containers: only with a lab plugin on.
        if app.lab_enabled() {
            app.local_lab.nodes = crate::lab::scan_local_test_nodes(&app.fleet.servers);
        }
        app.apply_settings();
        app.reload_server_groups();
        app.load_patching();
        app.load_hardening();
        app.load_log_searches();
        app.load_checks();
        app.load_dr();
        app.load_team();
        app.load_keyring_key(cx);
        // A remote first server's configs, firewall and journal weren't read
        // above, so the window didn't wait on SSH; read them now, in the background.
        if !is_first_local {
            app.reload_configs_for_active_server(cx);
            app.refresh_firewall_for_active_server(cx);
            app.run_journal_query(cx);
        }
        // User plugins: read the folder in the background (ERR-177).
        app.scan_user_plugins(cx);
        app
    }
}

impl CrowApp {
    pub fn open_about_modal(&mut self, cx: &mut Context<Self>) {
        self.show_about_modal = true;
        self.about_copied_toast = false;
        cx.notify();
    }

    pub fn close_about_modal(&mut self, cx: &mut Context<Self>) {
        self.show_about_modal = false;
        self.about_copied_toast = false;
        cx.notify();
    }

    pub fn set_active_view(&mut self, view: &str, cx: &mut Context<Self>) {
        self.active_view = view.to_string();
        cx.notify();
    }

    pub fn toggle_menu(&mut self, cx: &mut Context<Self>) {
        self.menu_open = !self.menu_open;
        if self.menu_open {
            self.palette_open = false;
        }
        cx.notify();
    }

    pub fn close_menu(&mut self, cx: &mut Context<Self>) {
        self.menu_open = false;
        cx.notify();
    }

    pub fn toggle_palette(&mut self, cx: &mut Context<Self>) {
        if self.palette_open {
            return self.close_palette(cx);
        }
        self.palette_open = true;
        self.menu_open = false;
        self.palette.fleet_files = self.vault.db().lock().ok().and_then(|db| db.config_paths().ok()).unwrap_or_default();
        self.palette.input = None;
        self.palette.query.clear();
        self.palette.selected = 0;
        self.palette.scope = None;
        cx.notify();
    }

    /// Closes the palette; the next open starts with an empty query.
    pub fn close_palette(&mut self, cx: &mut Context<Self>) {
        self.palette_open = false;
        self.palette.input = None;
        self.palette.query.clear();
        self.palette.selected = 0;
        self.palette.scope = None;
        cx.notify();
    }

    pub fn set_view(&mut self, view: &str, cx: &mut Context<Self>) {
        if is_table_page(view) {
            // Services / Processes / Sockets are pages of their own; the
            // overview state remembers which table is on screen.
            self.active_view = view.to_string();
            self.set_services_tab(view, cx);
        } else if view == "overview" {
            self.active_view = view.to_string();
            self.refresh_overview_tables(cx);
            self.refresh_security(false, cx);
        } else if view == "cron" {
            self.active_view = "cron".to_string();
            self.configs.selected_file = "crontab".to_string();
        } else if view == "firewall" {
            self.active_view = "firewall".to_string();
            self.configs.selected_file = "user.rules".to_string();
        } else if view == "config" {
            self.active_view = view.to_string();
            // Cron and Firewall select their own files; the Config screen only
            // shows files it lists.
            if !self.configs.files.iter().any(|f| f.name == self.configs.selected_file) {
                if let Some(first) = self.configs.files.first() {
                    self.configs.selected_file = first.name.clone();
                }
            }
        } else if view == "users" {
            self.active_view = view.to_string();
            self.refresh_users(cx);
        } else if view == "files" {
            self.active_view = "files".to_string();
            self.load_file_listing(cx);
            return;
        } else if view == "containers" {
            self.active_view = view.to_string();
            self.refresh_containers(cx);
        } else if view == "dokku" {
            self.active_view = view.to_string();
            self.refresh_dokku(cx);
        } else if view.starts_with("plugin:") {
            self.open_plugin_page(view, cx);
        } else {
            self.active_view = view.to_string();
        }
        cx.notify();
    }

}
