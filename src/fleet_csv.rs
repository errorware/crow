//! Bulk server inventory import & export over plain RFC 4180 CSV (#12).
//!
//! - Opens directly in Excel, LibreOffice Calc, and Google Sheets (UTF-8 with BOM on export).
//! - Never exports or stores passwords — if an imported CSV has a `password` column, it is
//!   explicitly ignored and flagged in the import report so users know to use SSH keys or
//!   Crow's one-time password bootstrap instead.
//! - Resolves enrolled SSH keys and jump hosts by name (including jump hosts added earlier
//!   or later in the same CSV file).

use std::collections::{BTreeSet, HashMap, HashSet};

use chrono::Utc;

use crate::app::groups::clean_group_name;
use crate::host::{transport_kind, TransportKind};
use crate::vault::{ServerRecord, SshKeyRecord};

/// Canonical header columns emitted by [`export_servers_csv`].
pub const CSV_HEADERS: [&str; 10] = [
    "name",
    "host",
    "port",
    "user",
    "group",
    "env",
    "role",
    "tags",
    "jump_host",
    "key",
];

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct CsvImportReport {
    pub servers: Vec<ServerRecord>,
    pub new_groups: Vec<String>,
    pub skipped_duplicates: usize,
    pub invalid_rows: Vec<String>,
    pub ignored_password_column: bool,
}

/// Exports all SSH servers in `servers` as an RFC 4180 CSV string with a UTF-8 BOM
/// (so Excel on Windows opens UTF-8 names and remarks without mojibake).
///
/// Local machine and ephemeral container lab entries are skipped.
pub fn export_servers_csv(servers: &[ServerRecord], keys: &[SshKeyRecord]) -> (String, usize) {
    let key_names: HashMap<&str, &str> = keys.iter().map(|k| (k.id.as_str(), k.name.as_str())).collect();
    let server_names: HashMap<&str, &str> = servers.iter().map(|s| (s.id.as_str(), s.name.as_str())).collect();

    let mut out = String::from("\u{feff}");
    out.push_str(&CSV_HEADERS.join(","));
    out.push_str("\r\n");

    let mut exported = 0usize;
    for s in servers {
        if transport_kind(s) != TransportKind::Ssh {
            continue;
        }
        let group = if s.group_name.eq_ignore_ascii_case("default") {
            ""
        } else {
            s.group_name.as_str()
        };
        let tags = s.tags.join(";");
        let jump_host = s
            .jump_host_id
            .as_deref()
            .and_then(|jid| server_names.get(jid).copied().or(Some(jid)))
            .unwrap_or("");
        let key = s
            .key_id
            .as_deref()
            .and_then(|kid| key_names.get(kid).copied().or(Some(kid)))
            .unwrap_or("");
        let port = s.port.to_string();

        let fields = [
            s.name.as_str(),
            s.host.as_str(),
            port.as_str(),
            s.login_user.as_str(),
            group,
            s.env.as_str(),
            s.role.as_str(),
            tags.as_str(),
            jump_host,
            key,
        ];
        for (idx, field) in fields.iter().enumerate() {
            if idx > 0 {
                out.push(',');
            }
            push_csv_field(&mut out, field);
        }
        out.push_str("\r\n");
        exported += 1;
    }

    (out, exported)
}

fn push_csv_field(out: &mut String, field: &str) {
    if field.contains([',', '"', '\n', '\r']) {
        out.push('"');
        for ch in field.chars() {
            if ch == '"' {
                out.push('"');
            }
            out.push(ch);
        }
        out.push('"');
    } else {
        out.push_str(field);
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Column {
    Name,
    Host,
    Port,
    User,
    Group,
    Env,
    Role,
    Tags,
    JumpHost,
    Key,
    PasswordIgnored,
    Unknown,
}

fn classify_header(raw: &str) -> Column {
    let norm: String = raw
        .trim()
        .trim_start_matches('\u{feff}')
        .to_lowercase()
        .chars()
        .map(|c| if c == '-' || c == ' ' { '_' } else { c })
        .collect();
    match norm.as_str() {
        "name" | "server" | "server_name" | "label" | "hostname" | "名称" | "服务器名称" | "服务器" | "主机名" => Column::Name,
        "host" | "ip" | "ip_address" | "address" | "addr" | "ip地址" | "主机" | "地址" => Column::Host,
        "port" | "ssh_port" | "端口" | "端口号" => Column::Port,
        "user" | "username" | "login_user" | "login" | "ssh_user" | "用户名" | "用户" => Column::User,
        "group" | "group_name" | "分组" | "组" => Column::Group,
        "env" | "environment" | "环境" => Column::Env,
        "role" | "remarks" | "remark" | "notes" | "note" | "description" | "desc" | "备注" | "角色" | "说明" => Column::Role,
        "tags" | "tag" | "标签" => Column::Tags,
        "jump_host" | "jump" | "bastion" | "jump_host_id" | "跳板机" => Column::JumpHost,
        "key" | "key_name" | "ssh_key" | "key_id" | "密钥" => Column::Key,
        "password" | "pass" | "passwd" | "pwd" | "密码" => Column::PasswordIgnored,
        _ => Column::Unknown,
    }
}

/// Auto-detects comma vs semicolon delimiter from the header line (European Excel exports
/// frequently use `;` when the locale decimal separator is `,`).
fn detect_delimiter(input: &str) -> char {
    let first_line = input
        .trim_start_matches('\u{feff}')
        .lines()
        .find(|l| !l.trim().is_empty() && !l.trim_start().starts_with('#'))
        .unwrap_or("");
    let commas = first_line.matches(',').count();
    let semis = first_line.matches(';').count();
    if commas == 0 && semis > 0 {
        ';'
    } else {
        ','
    }
}

/// Parses RFC 4180 CSV text into rows of fields.
fn parse_csv_rows(input: &str, delim: char) -> Result<Vec<(usize, Vec<String>)>, String> {
    let text = input.trim_start_matches('\u{feff}');
    let mut rows: Vec<(usize, Vec<String>)> = Vec::new();
    let mut row: Vec<String> = Vec::new();
    let mut field = String::new();
    let mut in_quotes = false;
    let mut field_start = true;
    let mut line_no: usize = 1;
    let mut row_start_line: usize = 1;

    let mut chars = text.chars().peekable();
    while let Some(ch) = chars.next() {
        if in_quotes {
            if ch == '"' {
                if chars.peek() == Some(&'"') {
                    chars.next();
                    field.push('"');
                } else {
                    in_quotes = false;
                }
            } else {
                if ch == '\n' {
                    line_no += 1;
                }
                field.push(ch);
            }
            continue;
        }

        if field_start && ch == '"' {
            in_quotes = true;
            field_start = false;
            continue;
        }

        if ch == delim {
            row.push(std::mem::take(&mut field));
            field_start = true;
        } else if ch == '\r' || ch == '\n' {
            if ch == '\r' && chars.peek() == Some(&'\n') {
                chars.next();
            }
            row.push(std::mem::take(&mut field));
            if !(row.len() == 1 && row[0].trim().is_empty()) {
                rows.push((row_start_line, std::mem::take(&mut row)));
            } else {
                row.clear();
            }
            line_no += 1;
            row_start_line = line_no;
            field_start = true;
        } else {
            field.push(ch);
            field_start = false;
        }
    }

    if in_quotes {
        return Err(format!("Unterminated quoted field starting near line {row_start_line}"));
    }
    if !field.is_empty() || !row.is_empty() {
        row.push(field);
        if !(row.len() == 1 && row[0].trim().is_empty()) {
            rows.push((row_start_line, row));
        }
    }

    Ok(rows)
}

fn normalize_env(raw: &str) -> String {
    match raw.trim().to_ascii_uppercase().as_str() {
        "" => "PROD".to_string(),
        "PRODUCTION" | "PROD" => "PROD".to_string(),
        "STAGING" | "STAGE" | "STG" => "STAGE".to_string(),
        "DEVELOPMENT" | "DEV" => "DEV".to_string(),
        "LAB" | "TEST" | "SANDBOX" => "LAB".to_string(),
        other => other.chars().take(12).collect(),
    }
}

fn valid_host_or_user(s: &str) -> bool {
    !s.is_empty()
        && !s.starts_with('-')
        && !s.chars().any(|c| c.is_whitespace() || c.is_control() || matches!(c, ';' | '|' | '&' | '$' | '`' | '\'' | '"' | '\\' | '<' | '>'))
}

fn slugify_id(name: &str, used_ids: &mut HashSet<String>) -> String {
    let base: String = name
        .to_lowercase()
        .chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
        .collect::<String>()
        .split('-')
        .filter(|s| !s.is_empty())
        .collect::<Vec<_>>()
        .join("-");
    let base = if base.is_empty() { "server".to_string() } else { base };
    if used_ids.insert(base.clone()) {
        return base;
    }
    for n in 2..10_000 {
        let candidate = format!("{base}-{n}");
        if used_ids.insert(candidate.clone()) {
            return candidate;
        }
    }
    let fallback = format!("{base}-{}", Utc::now().timestamp_micros());
    used_ids.insert(fallback.clone());
    fallback
}

/// Parses a CSV string into new [`ServerRecord`]s ready to upsert into the vault.
///
/// Existing servers (both active and archived) are used to skip duplicates and to resolve
/// `jump_host` references. Enrolled keys are used to resolve `key` references.
pub fn parse_servers_csv(
    input: &str,
    existing_servers: &[ServerRecord],
    enrolled_keys: &[SshKeyRecord],
) -> Result<CsvImportReport, String> {
    let delim = detect_delimiter(input);
    let rows = parse_csv_rows(input, delim)?;
    let mut iter = rows
        .into_iter()
        .filter(|(_, cols)| !cols.first().is_some_and(|c| c.trim_start().starts_with('#')));

    let Some((_, header_row)) = iter.next() else {
        return Err("CSV file is empty".to_string());
    };

    let columns: Vec<Column> = header_row.iter().map(|h| classify_header(h)).collect();
    if !columns.contains(&Column::Host) {
        return Err("CSV header must include a `host` (or `ip` / `address`) column".to_string());
    }

    let ignored_password_column = columns.contains(&Column::PasswordIgnored);

    let mut used_ids: HashSet<String> = existing_servers.iter().map(|s| s.id.clone()).collect();
    let mut seen_names: HashSet<String> = existing_servers.iter().map(|s| s.name.to_lowercase()).collect();
    let mut seen_endpoints: HashSet<(String, u16, String)> = existing_servers
        .iter()
        .map(|s| (s.host.to_lowercase(), s.port, s.login_user.clone()))
        .collect();

    let mut key_lookup: HashMap<String, String> = HashMap::new();
    for k in enrolled_keys {
        key_lookup.insert(k.id.to_lowercase(), k.id.clone());
        key_lookup.insert(k.name.to_lowercase(), k.id.clone());
    }

    let mut report = CsvImportReport {
        ignored_password_column,
        ..Default::default()
    };
    let mut pending_jumps: Vec<(usize, String)> = Vec::new();
    let mut new_groups: BTreeSet<String> = BTreeSet::new();
    let now = Utc::now().to_rfc3339();

    for (line_no, row) in iter {
        let get = |target: Column| -> String {
            columns
                .iter()
                .position(|&c| c == target)
                .and_then(|idx| row.get(idx))
                .map(|s| s.trim().to_string())
                .unwrap_or_default()
        };

        let host = get(Column::Host);
        if host.is_empty() {
            report.invalid_rows.push(format!("line {line_no}: missing host"));
            continue;
        }
        if !valid_host_or_user(&host) {
            report.invalid_rows.push(format!("line {line_no}: invalid host `{host}`"));
            continue;
        }

        let port_str = get(Column::Port);
        let port = if port_str.is_empty() {
            22
        } else {
            match port_str.parse::<u16>() {
                Ok(p) if p > 0 => p,
                _ => {
                    report.invalid_rows.push(format!("line {line_no}: invalid port `{port_str}`"));
                    continue;
                }
            }
        };

        let user_raw = get(Column::User);
        let login_user = if user_raw.is_empty() { "root".to_string() } else { user_raw };
        if !valid_host_or_user(&login_user) {
            report.invalid_rows.push(format!("line {line_no}: invalid user `{login_user}`"));
            continue;
        }

        let name_raw = get(Column::Name);
        let name = if name_raw.is_empty() { host.clone() } else { name_raw };

        let endpoint_key = (host.to_lowercase(), port, login_user.clone());
        if seen_endpoints.contains(&endpoint_key) || seen_names.contains(&name.to_lowercase()) {
            report.skipped_duplicates += 1;
            continue;
        }

        let group_raw = get(Column::Group);
        let group_name = match clean_group_name(&group_raw) {
            Some(clean) => {
                new_groups.insert(clean.clone());
                clean
            }
            None => "default".to_string(),
        };

        let env = normalize_env(&get(Column::Env));
        let role = get(Column::Role);
        let tags: Vec<String> = get(Column::Tags)
            .split([';', ','])
            .map(str::trim)
            .filter(|t| !t.is_empty())
            .map(str::to_string)
            .collect();

        let key_ref = get(Column::Key);
        let key_id = if key_ref.is_empty() {
            None
        } else {
            key_lookup.get(&key_ref.to_lowercase()).cloned()
        };

        let jump_ref = get(Column::JumpHost);
        let id = slugify_id(&name, &mut used_ids);

        seen_names.insert(name.to_lowercase());
        seen_endpoints.insert(endpoint_key);

        let idx = report.servers.len();
        if !jump_ref.is_empty() {
            pending_jumps.push((idx, jump_ref));
        }

        report.servers.push(ServerRecord {
            id,
            name,
            host,
            port,
            login_user,
            auth_method: "publickey".to_string(),
            key_id,
            jump_host_id: None,
            env,
            role,
            group_name,
            tags,
            host_key_fingerprint: None,
            os_distro: String::new(),
            os_kernel: String::new(),
            arch: String::new(),
            memory_total: String::new(),
            disk_total: String::new(),
            agent_installed: false,
            agent_version: None,
            status: "offline".to_string(),
            created_at: now.clone(),
            last_seen_at: None,
            archived_at: None,
            purged_at: None,
            region_country: String::new(),
            region_city: String::new(),
            region_provider: String::new(),
            region_code: String::new(),
            region_source: String::new(),
            provider_account: String::new(),
            provider_instance: String::new(),
            host_key_mtime: None,
        });
    }

    // Pass 2: link jump_host references against both existing servers and newly imported ones.
    let mut jump_lookup: HashMap<String, String> = HashMap::new();
    for s in existing_servers.iter().chain(report.servers.iter()) {
        jump_lookup.insert(s.id.to_lowercase(), s.id.clone());
        jump_lookup.insert(s.name.to_lowercase(), s.id.clone());
    }
    for (idx, jump_ref) in pending_jumps {
        if let Some(target_id) = jump_lookup.get(&jump_ref.to_lowercase()) {
            if report.servers[idx].id != *target_id {
                report.servers[idx].jump_host_id = Some(target_id.clone());
            }
        }
    }

    report.new_groups = new_groups.into_iter().collect();
    Ok(report)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn sample_server(id: &str, name: &str, host: &str) -> ServerRecord {
        ServerRecord {
            id: id.into(),
            name: name.into(),
            host: host.into(),
            port: 22,
            login_user: "ubuntu".into(),
            auth_method: "publickey".into(),
            env: "PROD".into(),
            role: "web, edge".into(),
            group_name: "eu-west".into(),
            tags: vec!["nginx".into(), "public".into()],
            ..Default::default()
        }
    }

    #[test]
    fn export_and_reimport_roundtrip_preserves_fields_and_skips_local() {
        let key = SshKeyRecord {
            id: "key-abc".into(),
            name: "ops-ed25519".into(),
            ..Default::default()
        };
        let mut bastion = sample_server("bastion-1", "bastion-1", "198.51.100.1");
        bastion.tags = vec!["bastion".into()];
        let mut app = sample_server("app-1", "app \"primary\"", "10.0.0.10");
        app.port = 2222;
        app.key_id = Some("key-abc".into());
        app.jump_host_id = Some("bastion-1".into());
        let local = ServerRecord {
            id: "local".into(),
            name: "This machine".into(),
            host: "127.0.0.1".into(),
            auth_method: "local".into(),
            ..Default::default()
        };

        let (csv, count) = export_servers_csv(&[bastion, app, local], &[key.clone()]);
        assert_eq!(count, 2, "local server is excluded from CSV export");
        assert!(csv.starts_with('\u{feff}'), "UTF-8 BOM for Excel");

        let imported = parse_servers_csv(&csv, &[], &[key]).unwrap();
        assert_eq!(imported.servers.len(), 2);
        assert!(imported.invalid_rows.is_empty());
        assert!(!imported.ignored_password_column);
        assert_eq!(imported.servers[1].name, "app \"primary\"");
        assert_eq!(imported.servers[1].port, 2222);
        assert_eq!(imported.servers[1].role, "web, edge");
        assert_eq!(imported.servers[1].tags, vec!["nginx", "public"]);
        assert_eq!(imported.servers[1].key_id.as_deref(), Some("key-abc"));
        assert_eq!(imported.servers[1].jump_host_id.as_deref(), Some("bastion-1"));
        assert_eq!(imported.new_groups, vec!["eu-west"]);
    }

    #[test]
    fn ignores_password_column_and_supports_chinese_headers_and_semicolons() {
        let csv = "服务器名称;IP地址;端口;用户名;密码;备注\r\n\
                   web-cn-1;203.0.113.5;2200;admin;supersecret123;主站节点\r\n\
                   ;203.0.113.6;;root;secret2;备用节点\r\n";

        let report = parse_servers_csv(csv, &[], &[]).unwrap();
        assert!(report.ignored_password_column);
        assert_eq!(report.servers.len(), 2);
        assert_eq!(report.servers[0].name, "web-cn-1");
        assert_eq!(report.servers[0].host, "203.0.113.5");
        assert_eq!(report.servers[0].port, 2200);
        assert_eq!(report.servers[0].login_user, "admin");
        assert_eq!(report.servers[0].role, "主站节点");
        assert_eq!(report.servers[1].name, "203.0.113.6", "blank name falls back to host");
        assert_eq!(report.servers[1].port, 22, "blank port falls back to 22");
    }

    #[test]
    fn skips_duplicates_and_reports_invalid_rows() {
        let existing = vec![sample_server("web-1", "web-1", "192.0.2.10")];
        let csv = "name,host,port,user,env\n\
                   web-1,192.0.2.99,22,ubuntu,prod\n\
                   dup-endpoint,192.0.2.10,22,ubuntu,prod\n\
                   bad-port,192.0.2.11,99999,ubuntu,dev\n\
                   bad-host,192.0.2.12;rm -rf,22,ubuntu,dev\n\
                   fresh-1,192.0.2.20,2222,deploy,staging\n";

        let report = parse_servers_csv(csv, &existing, &[]).unwrap();
        assert_eq!(report.skipped_duplicates, 2);
        assert_eq!(report.invalid_rows.len(), 2);
        assert_eq!(report.servers.len(), 1);
        assert_eq!(report.servers[0].name, "fresh-1");
        assert_eq!(report.servers[0].env, "STAGE");
    }
}
