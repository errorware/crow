//! Pure-Rust public key extraction from OpenSSH, legacy PEM (PKCS#1 RSA, SEC1 EC),
//! PKCS#8 private key files, and RFC 4716 SSH2 public key files.
//!
//! PuTTYgen's "Conversions -> Export OpenSSH key" exports RSA and ECDSA keys as
//! legacy PEM (`-----BEGIN RSA PRIVATE KEY-----` / `-----BEGIN EC PRIVATE KEY-----`)
//! and Ed25519 keys as modern OpenSSH (`-----BEGIN OPENSSH PRIVATE KEY-----`),
//! without forcing `id_*` / `.pem` / `.key` filenames or generating a `.pub` file.

use std::path::Path;

use base64::Engine;
use ssh_key::public::{EcdsaPublicKey, KeyData, RsaPublicKey};
use ssh_key::{Mpint, PrivateKey, PublicKey};

/// Maximum file size scanned as a candidate private key (128 KiB).
const MAX_KEY_FILE_BYTES: u64 = 128 * 1024;

/// OID 1.2.840.113549.1.1.1 (rsaEncryption)
const OID_RSA: &[u8] = &[0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x01, 0x01];
/// OID 1.2.840.10045.2.1 (id-ecPublicKey)
const OID_EC: &[u8] = &[0x2a, 0x86, 0x48, 0xce, 0x3d, 0x02, 0x01];

/// Extracts `(PublicKey, optional_comment)` from a private key file on disk.
///
/// Supports:
/// - Modern OpenSSH (`-----BEGIN OPENSSH PRIVATE KEY-----`, encrypted or unencrypted)
/// - Legacy PKCS#1 RSA PEM (`-----BEGIN RSA PRIVATE KEY-----`, unencrypted)
/// - Legacy SEC1 EC PEM (`-----BEGIN EC PRIVATE KEY-----`, unencrypted, P-256/P-384/P-521)
/// - PKCS#8 PEM (`-----BEGIN PRIVATE KEY-----`, unencrypted RSA or EC)
pub fn extract_public_key_from_private_file(path: &Path) -> Option<(PublicKey, Option<String>)> {
    let meta = std::fs::metadata(path).ok()?;
    if !meta.is_file() || meta.len() == 0 || meta.len() > MAX_KEY_FILE_BYTES {
        return None;
    }
    let raw = std::fs::read_to_string(path).ok()?;
    extract_public_key_from_private_str(&raw)
}

/// Parses a private key string (any supported OpenSSH/PEM format) and returns its public key
/// and optional embedded comment.
pub fn extract_public_key_from_private_str(raw: &str) -> Option<(PublicKey, Option<String>)> {
    let trimmed = raw.trim_start_matches('\u{feff}').trim();
    if !trimmed.starts_with("-----BEGIN ") {
        return None;
    }

    // Normalize Windows CRLF line endings.
    let normalized = if trimmed.contains('\r') {
        trimmed.replace("\r\n", "\n").replace('\r', "\n")
    } else {
        trimmed.to_string()
    };

    let first_line = normalized.lines().next()?.trim();

    if first_line == "-----BEGIN OPENSSH PRIVATE KEY-----" {
        let priv_key = PrivateKey::from_openssh(&normalized).ok()?;
        let pub_key = priv_key.public_key().clone();
        let comment = if priv_key.comment().is_empty() {
            None
        } else {
            Some(priv_key.comment().to_string())
        };
        return Some((pub_key, comment));
    }

    let (label, der) = decode_unencrypted_pem(&normalized)?;
    let pub_key = match label {
        "RSA PRIVATE KEY" => parse_pkcs1_rsa_public(&der)?,
        "EC PRIVATE KEY" => parse_sec1_ec_public(&der)?,
        "PRIVATE KEY" => parse_pkcs8_public(&der)?,
        _ => return None,
    };
    Some((pub_key, None))
}

/// Parses either a standard OpenSSH `.pub` line or an RFC 4716 SSH2 public key file
/// (`---- BEGIN SSH2 PUBLIC KEY ----`, as saved by PuTTYgen's "Save public key").
pub fn parse_public_key_file_str(raw: &str) -> Option<(PublicKey, String)> {
    let trimmed = raw.trim_start_matches('\u{feff}').trim();
    if trimmed.starts_with("---- BEGIN SSH2 PUBLIC KEY ----") {
        let mut comment: Option<String> = None;
        let mut b64 = String::new();
        let mut in_body = false;
        let mut continuation = false;
        for raw_line in trimmed.lines() {
            let line = raw_line.trim();
            if line == "---- BEGIN SSH2 PUBLIC KEY ----" {
                in_body = true;
                continue;
            }
            if line == "---- END SSH2 PUBLIC KEY ----" {
                break;
            }
            if !in_body || line.is_empty() {
                continue;
            }
            if continuation {
                continuation = line.ends_with('\\');
                continue;
            }
            if let Some((k, v)) = line.split_once(':') {
                if k.trim().eq_ignore_ascii_case("Comment") {
                    let val = v.trim().trim_matches('"').trim_end_matches('\\').trim();
                    if !val.is_empty() {
                        comment = Some(val.to_string());
                    }
                }
                continuation = line.ends_with('\\');
                continue;
            }
            b64.push_str(line);
        }
        let wire = base64::engine::general_purpose::STANDARD.decode(&b64).ok()?;
        let mut pub_key = PublicKey::from_bytes(&wire).ok()?;
        if let Some(c) = comment {
            pub_key.set_comment(c);
        }
        let openssh_line = pub_key.to_openssh().ok()?;
        return Some((pub_key, openssh_line));
    }

    let line = trimmed
        .lines()
        .find(|l| !l.trim().is_empty() && !l.trim_start().starts_with('#'))?
        .trim();
    let pub_key = PublicKey::from_openssh(line).ok()?;
    Some((pub_key, line.to_string()))
}

/// Decodes a single unencrypted PEM block (`-----BEGIN <LABEL>-----` ... `-----END <LABEL>-----`).
/// Returns `None` if the block has encryption headers (`Proc-Type: 4,ENCRYPTED` or `DEK-Info:`).
fn decode_unencrypted_pem(pem: &str) -> Option<(&str, Vec<u8>)> {
    let mut lines = pem.lines();
    let header = lines.next()?.trim();
    let label = header.strip_prefix("-----BEGIN ")?.strip_suffix("-----")?;
    let end_marker = format!("-----END {label}-----");

    let mut b64 = String::new();
    let mut found_end = false;
    for raw_line in lines {
        let line = raw_line.trim();
        if line == end_marker {
            found_end = true;
            break;
        }
        if line.is_empty() {
            continue;
        }
        // RFC 1421 legacy PEM headers (e.g. Proc-Type: 4,ENCRYPTED / DEK-Info: ...)
        if line.contains(':') {
            if line.to_ascii_uppercase().contains("ENCRYPTED")
                || line.to_ascii_uppercase().starts_with("DEK-INFO:")
            {
                return None;
            }
            continue;
        }
        b64.push_str(line);
    }

    if !found_end || b64.is_empty() {
        return None;
    }

    let der = base64::engine::general_purpose::STANDARD.decode(&b64).ok()?;
    Some((label, der))
}

/// Reads one ASN.1 DER TLV `(tag, value_slice)` and advances `input`.
fn read_der_tlv<'a>(input: &mut &'a [u8]) -> Option<(u8, &'a [u8])> {
    if input.len() < 2 {
        return None;
    }
    let tag = input[0];
    let len_byte = input[1];
    let (len, header_len) = if len_byte & 0x80 == 0 {
        (len_byte as usize, 2)
    } else {
        let num_bytes = (len_byte & 0x7f) as usize;
        if num_bytes == 0 || num_bytes > 4 || input.len() < 2 + num_bytes {
            return None;
        }
        let mut len: usize = 0;
        for &b in &input[2..2 + num_bytes] {
            len = (len << 8) | (b as usize);
        }
        (len, 2 + num_bytes)
    };
    if input.len() < header_len + len {
        return None;
    }
    let value = &input[header_len..header_len + len];
    *input = &input[header_len + len..];
    Some((tag, value))
}

/// Strips a single leading zero sign-padding byte from an ASN.1 positive INTEGER.
fn positive_der_int(bytes: &[u8]) -> Option<&[u8]> {
    if bytes.is_empty() {
        return None;
    }
    if bytes[0] == 0x00 && bytes.len() > 1 {
        Some(&bytes[1..])
    } else {
        Some(bytes)
    }
}

/// Parses PKCS#1 `RSAPrivateKey ::= SEQUENCE { version, modulus n, publicExponent e, ... }`.
fn parse_pkcs1_rsa_public(der: &[u8]) -> Option<PublicKey> {
    let mut outer = der;
    let (tag, mut seq) = read_der_tlv(&mut outer)?;
    if tag != 0x30 {
        return None;
    }
    // version
    let (t_ver, _) = read_der_tlv(&mut seq)?;
    if t_ver != 0x02 {
        return None;
    }
    // modulus n
    let (t_n, n_bytes) = read_der_tlv(&mut seq)?;
    if t_n != 0x02 {
        return None;
    }
    // publicExponent e
    let (t_e, e_bytes) = read_der_tlv(&mut seq)?;
    if t_e != 0x02 {
        return None;
    }

    let n = Mpint::from_positive_bytes(positive_der_int(n_bytes)?).ok()?;
    let e = Mpint::from_positive_bytes(positive_der_int(e_bytes)?).ok()?;
    Some(PublicKey::new(KeyData::Rsa(RsaPublicKey { e, n }), ""))
}

/// Parses SEC1 `ECPrivateKey ::= SEQUENCE { version(1), privateKey, [0] curve OPTIONAL, [1] publicKey OPTIONAL }`.
fn parse_sec1_ec_public(der: &[u8]) -> Option<PublicKey> {
    let mut outer = der;
    let (tag, mut seq) = read_der_tlv(&mut outer)?;
    if tag != 0x30 {
        return None;
    }
    // version INTEGER (1)
    let (t_ver, _) = read_der_tlv(&mut seq)?;
    if t_ver != 0x02 {
        return None;
    }
    // privateKey OCTET STRING
    let (t_priv, _) = read_der_tlv(&mut seq)?;
    if t_priv != 0x04 {
        return None;
    }
    // Scan optional context-specific fields for [1] EXPLICIT BIT STRING publicKey (tag 0xa1)
    while !seq.is_empty() {
        let (field_tag, mut field_val) = read_der_tlv(&mut seq)?;
        if field_tag == 0xa1 {
            let (bit_tag, bit_val) = read_der_tlv(&mut field_val)?;
            if bit_tag != 0x03 || bit_val.len() < 2 || bit_val[0] != 0x00 {
                return None;
            }
            let sec1_point = &bit_val[1..];
            let ecdsa = EcdsaPublicKey::from_sec1_bytes(sec1_point).ok()?;
            return Some(PublicKey::new(KeyData::Ecdsa(ecdsa), ""));
        }
    }
    None
}

/// Parses PKCS#8 `PrivateKeyInfo ::= SEQUENCE { version, AlgorithmIdentifier, privateKey OCTET STRING }`.
fn parse_pkcs8_public(der: &[u8]) -> Option<PublicKey> {
    let mut outer = der;
    let (tag, mut seq) = read_der_tlv(&mut outer)?;
    if tag != 0x30 {
        return None;
    }
    // version
    let (t_ver, _) = read_der_tlv(&mut seq)?;
    if t_ver != 0x02 {
        return None;
    }
    // AlgorithmIdentifier SEQUENCE { algorithm OID, parameters OPTIONAL }
    let (t_alg, mut alg_seq) = read_der_tlv(&mut seq)?;
    if t_alg != 0x30 {
        return None;
    }
    let (t_oid, oid_bytes) = read_der_tlv(&mut alg_seq)?;
    if t_oid != 0x06 {
        return None;
    }
    // privateKey OCTET STRING
    let (t_key, key_bytes) = read_der_tlv(&mut seq)?;
    if t_key != 0x04 {
        return None;
    }

    if oid_bytes == OID_RSA {
        parse_pkcs1_rsa_public(key_bytes)
    } else if oid_bytes == OID_EC {
        parse_sec1_ec_public(key_bytes)
    } else {
        None
    }
}
