pub mod deploy;
pub mod pem;
pub mod ppk;

use std::path::{Path, PathBuf};
use chrono::Utc;
use serde::{Deserialize, Serialize};
use ssh_key::{Algorithm, HashAlg, LineEnding, PrivateKey};

pub use crate::vault::{SshKeyGroup, SshKeyRecord, SshScanPath};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum KeyAlgorithm {
    Ed25519,
    Rsa4096,
}

impl KeyAlgorithm {
    pub fn display_name(&self) -> &'static str {
        match self {
            KeyAlgorithm::Ed25519 => t!("keys-ed25519-recommended"),
            KeyAlgorithm::Rsa4096 => t!("keys-rsa-4096-bit"),
        }
    }

    pub fn short_name(&self) -> &'static str {
        match self {
            KeyAlgorithm::Ed25519 => "ED25519",
            KeyAlgorithm::Rsa4096 => "RSA-4096",
        }
    }
}

#[derive(Clone, Debug, Serialize, Deserialize, PartialEq, Eq)]
pub struct DiscoveredKey {
    pub file_path: String,
    pub public_key: String,
    pub fingerprint: String,
    pub algorithm: String,
    pub comment: Option<String>,
    pub has_private_key: bool,
    pub is_enrolled: bool,
    pub enrolled_id: Option<String>,
    pub suggested_name: String,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum KeyGenFieldFocus {
    Name,
    Comment,
    Directory,
}

#[derive(Clone, Debug)]
pub struct KeyGenModalState {
    pub name_input: String,
    pub algo: KeyAlgorithm,
    pub group_id: String,
    pub comment_input: String,
    pub custom_dir_input: String,
    pub active_focus: KeyGenFieldFocus,
    pub error_message: Option<String>,
    pub generated_public_key: Option<String>,
    pub generated_priv_path: Option<String>,
    pub generated_fingerprint: Option<String>,
}

impl Default for KeyGenModalState {
    fn default() -> Self {
        let default_dir = dirs::home_dir()
            .map(|h| h.join(".ssh").display().to_string())
            .unwrap_or_else(|| "~/.ssh".to_string());
        Self {
            name_input: String::new(),
            algo: KeyAlgorithm::Ed25519,
            group_id: "fleet".to_string(),
            comment_input: String::new(),
            custom_dir_input: default_dir,
            active_focus: KeyGenFieldFocus::Name,
            error_message: None,
            generated_public_key: None,
            generated_priv_path: None,
            generated_fingerprint: None,
        }
    }
}

#[derive(Clone, Debug, Default)]
pub struct NewGroupModalState {
    pub name_input: String,
    pub color_input: String,
    pub error_message: Option<String>,
}

#[derive(Clone, Debug, Default)]
pub struct AddScanPathModalState {
    pub path_input: String,
    pub error_message: Option<String>,
}

#[derive(Clone, Debug)]
pub struct EditKeyModalState {
    pub key_id: String,
    pub name_input: String,
    pub group_id: String,
    pub attached_servers: Vec<String>,
    pub error_message: Option<String>,
}

/// Expands a leading '~' (`~/` or `~\`) into the user's home directory.
pub fn expand_tilde(path_str: &str) -> PathBuf {
    if let Some(stripped) = path_str.strip_prefix("~/").or_else(|| path_str.strip_prefix("~\\")) {
        if let Some(home) = dirs::home_dir() {
            return home.join(stripped);
        }
    } else if path_str == "~" {
        if let Some(home) = dirs::home_dir() {
            return home;
        }
    }
    PathBuf::from(path_str)
}

/// Contracts an absolute path starting with the user's home directory to '~/' for display.
pub fn contract_tilde(path: &Path) -> String {
    if let Some(home) = dirs::home_dir() {
        if let Ok(rel) = path.strip_prefix(&home) {
            return format!("~/{}", rel.display().to_string().replace('\\', "/"));
        }
    }
    path.display().to_string()
}

#[cfg(unix)]
pub fn set_private_key_permissions(path: &Path) -> std::io::Result<()> {
    use std::os::unix::fs::PermissionsExt;
    std::fs::set_permissions(path, std::fs::Permissions::from_mode(0o600))
}

/// Creates `path` with `content` and `mode`, failing if it exists.
fn write_new_file(path: &Path, content: &[u8], mode: u32) -> std::io::Result<()> {
    use std::io::Write;
    let mut opts = std::fs::OpenOptions::new();
    opts.write(true).create_new(true);
    #[cfg(unix)]
    {
        use std::os::unix::fs::OpenOptionsExt;
        opts.mode(mode);
    }
    opts.open(path)?.write_all(content)?;
    #[cfg(windows)]
    if mode == 0o600 {
        crate::platform::restrict_to_current_user(path)?;
    }
    #[cfg(not(any(unix, windows)))]
    let _ = mode;
    Ok(())
}

#[cfg(not(unix))]
pub fn set_private_key_permissions(path: &Path) -> std::io::Result<()> {
    crate::platform::restrict_to_current_user(path)
}

fn format_algorithm_label(algo: &Algorithm) -> String {
    match algo {
        Algorithm::Ed25519 => "Ed25519".to_string(),
        Algorithm::Rsa { .. } => "RSA".to_string(),
        Algorithm::Ecdsa { curve } => format!("ECDSA-{:?}", curve),
        Algorithm::Dsa => "DSA (Legacy)".to_string(),
        Algorithm::SkEd25519 => "Ed25519 (FIDO/U2F)".to_string(),
        other => other.to_string(),
    }
}

/// Scans a given directory for SSH public and private keys.
pub fn scan_directory(dir_path: &Path, enrolled_keys: &[SshKeyRecord]) -> Vec<DiscoveredKey> {
    let mut results: Vec<DiscoveredKey> = Vec::new();
    let mut seen_fps: std::collections::HashSet<String> = std::collections::HashSet::new();

    let read_dir = match std::fs::read_dir(dir_path) {
        Ok(rd) => rd,
        Err(_) => return results,
    };

    let entries: Vec<PathBuf> = read_dir
        .filter_map(|e| e.ok().map(|e| e.path()))
        .filter(|p| p.is_file())
        .collect();

    // 1. Process all .pub files first (OpenSSH single-line and RFC 4716 SSH2 from PuTTYgen)
    for path in entries.iter().filter(|p| p.extension().map_or(false, |ext| ext.eq_ignore_ascii_case("pub"))) {
        if let Ok(content) = std::fs::read_to_string(path) {
            if let Some((pub_key, line)) = pem::parse_public_key_file_str(&content) {
                let fingerprint = pub_key.fingerprint(HashAlg::Sha256).to_string();
                if seen_fps.contains(&fingerprint) {
                    continue;
                }
                seen_fps.insert(fingerprint.clone());

                let algo_str = format_algorithm_label(&pub_key.algorithm());
                let comment = if pub_key.comment().is_empty() {
                    None
                } else {
                    Some(pub_key.comment().to_string())
                };

                let priv_path = path.with_extension("");
                let has_private_key = priv_path.exists();

                let enrolled = enrolled_keys.iter().find(|k| k.fingerprint == fingerprint);
                let is_enrolled = enrolled.is_some();
                let enrolled_id = enrolled.map(|k| k.id.clone());

                let file_stem = path.file_stem().and_then(|s| s.to_str()).unwrap_or("key");
                let suggested_name = if let Some(ref c) = comment {
                    if c.contains('@') {
                        c.clone()
                    } else {
                        file_stem.to_string()
                    }
                } else {
                    file_stem.to_string()
                };

                results.push(DiscoveredKey {
                    file_path: priv_path.display().to_string(),
                    public_key: line.to_string(),
                    fingerprint,
                    algorithm: algo_str,
                    comment,
                    has_private_key,
                    is_enrolled,
                    enrolled_id,
                    suggested_name,
                });
            }
        }
    }

    // 2. Process private key files without .pub counterpart (any filename: OpenSSH, PKCS#1 RSA PEM, SEC1 EC PEM, PKCS#8 PEM)
    for path in entries.iter().filter(|p| {
        let ext = p.extension().and_then(|e| e.to_str()).unwrap_or("");
        if ext.eq_ignore_ascii_case("pub") || ext.eq_ignore_ascii_case("ppk") {
            return false;
        }
        let name = p.file_name().and_then(|s| s.to_str()).unwrap_or("");
        !matches!(
            name,
            "known_hosts" | "known_hosts.old" | "config" | "authorized_keys" | "authorized_keys2" | "environment" | "rc"
        )
    }) {
        let file_name = path.file_name().and_then(|s| s.to_str()).unwrap_or("");
        if let Some((pub_key, comment)) = pem::extract_public_key_from_private_file(path) {
            let fingerprint = pub_key.fingerprint(HashAlg::Sha256).to_string();
            if seen_fps.contains(&fingerprint) {
                continue;
            }
            seen_fps.insert(fingerprint.clone());

            let algo_str = format_algorithm_label(&pub_key.algorithm());
            let pub_key_str = pub_key.to_openssh().unwrap_or_default();
            let enrolled = enrolled_keys.iter().find(|k| k.fingerprint == fingerprint);
            let is_enrolled = enrolled.is_some();
            let enrolled_id = enrolled.map(|k| k.id.clone());

            let suggested_name = file_name.to_string();

            results.push(DiscoveredKey {
                file_path: path.display().to_string(),
                public_key: pub_key_str,
                fingerprint,
                algorithm: algo_str,
                comment,
                has_private_key: true,
                is_enrolled,
                enrolled_id,
                suggested_name,
            });
        }
    }

    // 3. Process .ppk (PuTTY Private Key) files
    for path in entries.iter().filter(|p| p.extension().map_or(false, |ext| ext.eq_ignore_ascii_case("ppk"))) {
        if let Ok(ppk_key) = ppk::parse_ppk_file(path) {
            let fingerprint = ppk_key.public_key.fingerprint(HashAlg::Sha256).to_string();
            if seen_fps.contains(&fingerprint) {
                continue;
            }
            seen_fps.insert(fingerprint.clone());

            let is_encrypted = !ppk_key.encryption.eq_ignore_ascii_case("none");
            let base_algo = format_algorithm_label(&ppk_key.public_key.algorithm());
            let algo_str = if is_encrypted {
                format!("{base_algo} (PuTTY Encrypted)")
            } else {
                format!("{base_algo} (PuTTY)")
            };

            let comment = ppk_key.comment.clone();
            let pub_key_str = ppk_key.public_key_openssh.clone();

            let enrolled = enrolled_keys.iter().find(|k| k.fingerprint == fingerprint);
            let is_enrolled = enrolled.is_some();
            let enrolled_id = enrolled.map(|k| k.id.clone());

            let file_stem = path.file_stem().and_then(|s| s.to_str()).unwrap_or("putty_key");
            let suggested_name = if let Some(ref c) = comment {
                if c.contains('@') {
                    c.clone()
                } else {
                    file_stem.to_string()
                }
            } else {
                file_stem.to_string()
            };

            results.push(DiscoveredKey {
                file_path: path.display().to_string(),
                public_key: pub_key_str,
                fingerprint,
                algorithm: algo_str,
                comment,
                has_private_key: true,
                is_enrolled,
                enrolled_id,
                suggested_name,
            });
        }
    }

    // Sort: unimported first, then by name
    results.sort_by(|a, b| {
        match (a.is_enrolled, b.is_enrolled) {
            (false, true) => std::cmp::Ordering::Less,
            (true, false) => std::cmp::Ordering::Greater,
            _ => a.suggested_name.cmp(&b.suggested_name),
        }
    });

    results
}

/// The file a generated key goes in when no name is given:
/// `id_ed25519_<name as a slug>` (or `id_rsa_…`).
pub fn default_key_file(name: &str, algo: KeyAlgorithm) -> String {
    let slug = name.to_lowercase().replace(' ', "-").replace('_', "-");
    match algo {
        KeyAlgorithm::Ed25519 => format!("id_ed25519_{slug}"),
        KeyAlgorithm::Rsa4096 => format!("id_rsa_{slug}"),
    }
}

/// Generates a new SSH keypair and saves it to disk with strict permissions.
pub fn generate_keypair(
    name: &str,
    algo: KeyAlgorithm,
    comment: Option<&str>,
    group_id: &str,
    target_dir: &Path,
    filename_override: Option<&str>,
) -> Result<(SshKeyRecord, String, PathBuf, PathBuf), String> {
    if !target_dir.exists() {
        std::fs::create_dir_all(target_dir)
            .map_err(|e| t!("keys-failed-to-create-destination-directory", target_dir = target_dir.display(), e = e))?;
    }

    let mut rng = ssh_key::rand_core::OsRng;
    let mut priv_key = match algo {
        KeyAlgorithm::Ed25519 => PrivateKey::random(&mut rng, Algorithm::Ed25519)
            .map_err(|e| t!("keys-failed-to-generate-ed25519-key", e = e))?,
        KeyAlgorithm::Rsa4096 => {
            let rsa_pair = ssh_key::private::RsaKeypair::random(&mut rng, 4096)
                .map_err(|e| t!("keys-failed-to-generate-rsa-4096", e = e))?;
            PrivateKey::from(rsa_pair)
        }
    };

    let comment_str = comment.unwrap_or("").trim();
    if !comment_str.is_empty() {
        priv_key.set_comment(comment_str);
    }

    let pub_key = priv_key.public_key();
    let fingerprint = pub_key.fingerprint(HashAlg::Sha256).to_string();
    let pub_key_openssh = pub_key.to_openssh()
        .map_err(|e| t!("keys-failed-to-format-public-key", e = e))?;
    let priv_key_openssh = priv_key.to_openssh(LineEnding::LF)
        .map_err(|e| t!("keys-failed-to-format-private-key", e = e))?;

    let base_name = if let Some(custom) = filename_override.filter(|s| !s.trim().is_empty()) {
        // A file name, not a path: nothing outside the folder (ERR-115).
        let custom = custom.trim();
        if custom.contains(['/', '\\']) || custom == "." || custom == ".." {
            return Err(t!("keys-the-keys-file-name-cant").to_string());
        }
        custom.to_string()
    } else {
        default_key_file(name, algo)
    };

    let priv_path = target_dir.join(&base_name);
    let pub_path = target_dir.join(format!("{}.pub", base_name));

    if pub_path.exists() {
        return Err(t!("keys-public-key-file-already-exists", pub_path = pub_path.display()));
    }

    // The private key is created 0600 in one step, and never over an
    // existing file (ERR-108): it's not readable by anyone else even for a
    // moment, and an existing key isn't replaced.
    write_new_file(&priv_path, priv_key_openssh.as_bytes(), 0o600).map_err(|e| match e.kind() {
        std::io::ErrorKind::AlreadyExists => t!("keys-private-key-file-already-exists", priv_path = priv_path.display()),
        _ => t!("keys-failed-to-write-private-key", priv_path = priv_path.display(), e = e),
    })?;
    write_new_file(&pub_path, pub_key_openssh.as_bytes(), 0o644).map_err(|e| t!("keys-failed-to-write-public-key", pub_path = pub_path.display(), e = e))?;

    let record = SshKeyRecord {
        id: format!("key-{}", &fingerprint.replace("SHA256:", "").chars().take(12).collect::<String>()),
        name: name.to_string(),
        group_id: group_id.to_string(),
        public_key: pub_key_openssh.trim().to_string(),
        fingerprint,
        algorithm: match algo {
            KeyAlgorithm::Ed25519 => "Ed25519".to_string(),
            KeyAlgorithm::Rsa4096 => "RSA 4096".to_string(),
        },
        comment: if comment_str.is_empty() { None } else { Some(comment_str.to_string()) },
        private_key_path: Some(contract_tilde(&priv_path)),
        attached_servers: Vec::new(),
        created_at: Utc::now().to_rfc3339(),
        updated_at: Utc::now().to_rfc3339(),
    };

    Ok((record, pub_key_openssh.trim().to_string(), priv_path, pub_path))
}

#[cfg(test)]
mod tests {
    use super::*;
    use ssh_key::PublicKey;

    /// ERR-108 / ERR-115: 0600 from the start, never over an existing key,
    /// and a file name can't leave the folder.
    #[test]
    fn private_keys_are_private_new_files_inside_the_folder() {
        let dir = std::env::temp_dir().join(format!("crow_test_keyperms_{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let gen = |name: &str| generate_keypair("K", KeyAlgorithm::Ed25519, None, "fleet", &dir, Some(name));
        let (_, _, priv_path, _pub_path) = gen("id_perm").unwrap();
        #[cfg(unix)]
        {
            use std::os::unix::fs::PermissionsExt;
            assert_eq!(std::fs::metadata(&priv_path).unwrap().permissions().mode() & 0o777, 0o600);
            assert_eq!(std::fs::metadata(&_pub_path).unwrap().permissions().mode() & 0o022, 0, "public key not group/other-writable");
        }
        let before = std::fs::read(&priv_path).unwrap();
        assert!(gen("id_perm").unwrap_err().contains("already exists"));
        assert_eq!(std::fs::read(&priv_path).unwrap(), before, "the existing key is untouched");
        for bad in ["../escape", "sub/key", "..", "."] {
            assert!(gen(bad).is_err(), "{bad}");
        }
        assert!(!dir.parent().unwrap().join("escape").exists());
        std::fs::remove_dir_all(&dir).unwrap();
    }

    #[test]
    fn test_ed25519_generation_and_fingerprint() {
        let temp_dir = std::env::temp_dir().join("crow_test_ed25519");
        let _ = std::fs::remove_dir_all(&temp_dir);

        let (record, pub_str, priv_path, pub_path) = generate_keypair(
            "Test Key",
            KeyAlgorithm::Ed25519,
            Some("test@crow"),
            "fleet",
            &temp_dir,
            Some("id_test_ed25519"),
        ).unwrap();

        assert!(priv_path.exists());
        assert!(pub_path.exists());
        assert!(pub_str.starts_with("ssh-ed25519 "));
        assert!(record.fingerprint.starts_with("SHA256:"));
        assert_eq!(record.name, "Test Key");
        assert_eq!(record.group_id, "fleet");

        // Scan the directory and verify it finds the generated key
        let discovered = scan_directory(&temp_dir, &[record]);
        assert_eq!(discovered.len(), 1);
        assert!(discovered[0].is_enrolled);
        assert!(discovered[0].has_private_key);

        let _ = std::fs::remove_dir_all(&temp_dir);
    }

    #[test]
    fn test_scan_directory_discovers_ppk_keys() {
        let temp_dir = std::env::temp_dir().join(format!("crow_test_ppk_scan_{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&temp_dir);
        std::fs::create_dir_all(&temp_dir).unwrap();

        let ppk_content = "PuTTY-User-Key-File-2: ssh-ed25519\n\
Encryption: none\n\
Comment: my-putty-server\n\
Public-Lines: 1\n\
AAAAC3NzaC1lZDI1NTE5AAAAIAOhB7/zzhC+HXDdGOdLwJln5NYwm6UNXx3chmQSVTG4\n\
Private-Lines: 1\n\
AAAAIAABAgMEBQYHCAkKCwwNDg8QERITFBUWFxgZGhscHR4f\n\
Private-MAC: 0000000000000000000000000000000000000000\n";

        let ppk_path = temp_dir.join("web_prod.ppk");
        std::fs::write(&ppk_path, ppk_content).unwrap();

        // 1. Initial scan finds the unenrolled PPK key
        let discovered = scan_directory(&temp_dir, &[]);
        assert_eq!(discovered.len(), 1);
        let disc = &discovered[0];
        assert_eq!(disc.suggested_name, "web_prod");
        assert!(disc.algorithm.contains("PuTTY"));
        assert!(disc.has_private_key);
        assert!(!disc.is_enrolled);
        assert!(disc.public_key.starts_with("ssh-ed25519 "));

        // 2. Export/convert to OpenSSH format
        let openssh_path = temp_dir.join("id_putty_web_prod");
        let exported = ppk::export_ppk_to_openssh(&ppk_path, &openssh_path).unwrap();
        assert!(openssh_path.exists());
        assert!(openssh_path.with_extension("pub").exists());
        assert_eq!(exported.comment(), "my-putty-server");

        // 3. When enrolled, scan marks it enrolled
        let record = SshKeyRecord {
            id: "key-test-ppk".to_string(),
            name: disc.suggested_name.clone(),
            group_id: "fleet".to_string(),
            public_key: disc.public_key.clone(),
            fingerprint: disc.fingerprint.clone(),
            algorithm: disc.algorithm.clone(),
            comment: disc.comment.clone(),
            private_key_path: Some(openssh_path.display().to_string()),
            attached_servers: Vec::new(),
            created_at: Utc::now().to_rfc3339(),
            updated_at: Utc::now().to_rfc3339(),
        };

        let rescan = scan_directory(&temp_dir, &[record]);
        assert_eq!(rescan.len(), 1);
        assert!(rescan[0].is_enrolled);

        let _ = std::fs::remove_dir_all(&temp_dir);
    }

    #[test]
    fn test_tilde_helpers() {
        let expanded = expand_tilde("~/.ssh");
        assert!(expanded.is_absolute());
        assert_eq!(expand_tilde("~\\.ssh"), expanded);
        let contracted = contract_tilde(&expanded);
        assert_eq!(contracted, "~/.ssh");
    }

    #[test]
    fn test_scan_directory_finds_arbitrary_named_openssh_and_pem_keys() {
        use base64::Engine;
        use ssh_key::{EcdsaCurve, PrivateKey};

        let temp_dir = std::env::temp_dir().join(format!("crow_test_putty_openssh_{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&temp_dir);
        std::fs::create_dir_all(&temp_dir).unwrap();

        let mut rng = ssh_key::rand_core::OsRng;

        // 1. Ed25519 modern OpenSSH with arbitrary filename and Windows CRLF line endings
        let ed = PrivateKey::random(&mut rng, Algorithm::Ed25519).unwrap();
        let ed_fp = ed.public_key().fingerprint(HashAlg::Sha256).to_string();
        let ed_pem = ed.to_openssh(LineEnding::CRLF).unwrap();
        std::fs::write(temp_dir.join("my_putty_ed25519"), ed_pem.as_bytes()).unwrap();

        // 2. ECDSA nistp256 modern OpenSSH with arbitrary filename
        let ec = PrivateKey::random(&mut rng, Algorithm::Ecdsa { curve: EcdsaCurve::NistP256 }).unwrap();
        let ec_fp = ec.public_key().fingerprint(HashAlg::Sha256).to_string();
        let ec_pem = ec.to_openssh(LineEnding::CRLF).unwrap();
        std::fs::write(temp_dir.join("work_ecdsa_new"), ec_pem.as_bytes()).unwrap();

        // 3. RSA modern OpenSSH with arbitrary filename
        let rsa_pair = ssh_key::private::RsaKeypair::random(&mut rng, 2048).unwrap();
        let rsa_key = PrivateKey::from(rsa_pair);
        let rsa_fp = rsa_key.public_key().fingerprint(HashAlg::Sha256).to_string();
        std::fs::write(temp_dir.join("work_rsa_new"), rsa_key.to_openssh(LineEnding::CRLF).unwrap().as_bytes()).unwrap();

        // 4. Legacy SEC1 EC PEM (-----BEGIN EC PRIVATE KEY-----) with CRLF, as PuTTYgen exports
        let ec2 = PrivateKey::random(&mut rng, Algorithm::Ecdsa { curve: EcdsaCurve::NistP256 }).unwrap();
        let ec2_fp = ec2.public_key().fingerprint(HashAlg::Sha256).to_string();
        let sec1_point = match ec2.public_key().key_data() {
            ssh_key::public::KeyData::Ecdsa(k) => k.as_sec1_bytes().to_vec(),
            _ => unreachable!(),
        };
        // Minimal valid SEC1 DER: SEQUENCE { INTEGER 1, OCTET STRING (32 dummy bytes), [1] { BIT STRING (0x00 || point) } }
        let mut bit_str = vec![0x03, (sec1_point.len() + 1) as u8, 0x00];
        bit_str.extend_from_slice(&sec1_point);
        let mut ctx1 = vec![0xa1, bit_str.len() as u8];
        ctx1.extend_from_slice(&bit_str);
        let mut body = vec![0x02, 0x01, 0x01, 0x04, 0x20];
        body.extend_from_slice(&[0x11u8; 32]);
        body.extend_from_slice(&ctx1);
        let mut der = vec![0x30, body.len() as u8];
        der.extend_from_slice(&body);
        let ec2_pem = format!(
            "-----BEGIN EC PRIVATE KEY-----\r\n{}\r\n-----END EC PRIVATE KEY-----\r\n",
            base64::engine::general_purpose::STANDARD.encode(&der)
        );
        std::fs::write(temp_dir.join("putty_ecdsa_legacy"), ec2_pem).unwrap();

        // 5. RFC 4716 SSH2 public key file (PuTTYgen "Save public key")
        let ssh2_k = PrivateKey::random(&mut rng, Algorithm::Ed25519).unwrap();
        let ssh2_fp = ssh2_k.public_key().fingerprint(HashAlg::Sha256).to_string();
        let ssh2_wire = ssh2_k.public_key().to_bytes().unwrap();
        let ssh2_pub = format!(
            "---- BEGIN SSH2 PUBLIC KEY ----\r\nComment: \"putty-exported\"\r\n{}\r\n---- END SSH2 PUBLIC KEY ----\r\n",
            base64::engine::general_purpose::STANDARD.encode(&ssh2_wire)
        );
        std::fs::write(temp_dir.join("putty_saved.pub"), ssh2_pub).unwrap();

        // Non-key files should be ignored cleanly
        std::fs::write(temp_dir.join("known_hosts"), "example.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAOhB7/zzhC+HXDdGOdLwJln5NYwm6UNXx3chmQSVTG4\n").unwrap();
        std::fs::write(temp_dir.join("notes.txt"), "not a key").unwrap();

        let discovered = scan_directory(&temp_dir, &[]);
        let fps: Vec<&str> = discovered.iter().map(|k| k.fingerprint.as_str()).collect();
        assert!(fps.contains(&ed_fp.as_str()), "missing arbitrary-named Ed25519 OpenSSH key");
        assert!(fps.contains(&ec_fp.as_str()), "missing arbitrary-named ECDSA OpenSSH key");
        assert!(fps.contains(&rsa_fp.as_str()), "missing arbitrary-named RSA OpenSSH key");
        assert!(fps.contains(&ec2_fp.as_str()), "missing legacy SEC1 EC PEM key");
        assert!(fps.contains(&ssh2_fp.as_str()), "missing RFC 4716 SSH2 .pub key");
        assert_eq!(discovered.len(), 5);

        let _ = std::fs::remove_dir_all(&temp_dir);
    }

    #[cfg(unix)]
    #[test]
    fn test_real_ssh_keygen_pem_rsa_and_ecdsa_match_public_keys() {
        let temp_dir = std::env::temp_dir().join(format!("crow_test_real_pem_{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&temp_dir);
        std::fs::create_dir_all(&temp_dir).unwrap();

        let gen = |args: &[&str]| {
            std::process::Command::new("ssh-keygen")
                .args(args)
                .status()
                .map(|s| s.success())
                .unwrap_or(false)
        };
        if !gen(&["-t", "rsa", "-b", "2048", "-m", "PEM", "-N", "", "-f", temp_dir.join("putty_rsa").to_str().unwrap(), "-q"]) {
            let _ = std::fs::remove_dir_all(&temp_dir);
            return;
        }
        assert!(gen(&["-t", "ecdsa", "-b", "256", "-m", "PEM", "-N", "", "-f", temp_dir.join("putty_ecdsa").to_str().unwrap(), "-q"]));
        assert!(gen(&["-t", "rsa", "-b", "2048", "-m", "PKCS8", "-N", "", "-f", temp_dir.join("putty_pkcs8").to_str().unwrap(), "-q"]));
        assert!(gen(&["-t", "ed25519", "-N", "test-passphrase", "-f", temp_dir.join("putty_ed_enc").to_str().unwrap(), "-q"]));

        // Read expected fingerprints from generated .pub files, then delete .pub files
        // so scan_directory must parse the private PEM files directly (just like PuTTYgen exports).
        let mut expected_fps = Vec::new();
        for name in ["putty_rsa", "putty_ecdsa", "putty_pkcs8", "putty_ed_enc"] {
            let pub_path = temp_dir.join(format!("{name}.pub"));
            let pub_str = std::fs::read_to_string(&pub_path).unwrap();
            let fp = PublicKey::from_openssh(pub_str.trim()).unwrap().fingerprint(HashAlg::Sha256).to_string();
            expected_fps.push((name, fp));
            std::fs::remove_file(&pub_path).unwrap();
        }

        let discovered = scan_directory(&temp_dir, &[]);
        assert_eq!(discovered.len(), 4, "expected all 4 private keys without .pub files: {discovered:?}");
        for (name, fp) in expected_fps {
            assert!(
                discovered.iter().any(|k| k.fingerprint == fp && k.has_private_key),
                "missing or mismatched fingerprint for {name} ({fp})"
            );
        }

        let _ = std::fs::remove_dir_all(&temp_dir);
    }
}
