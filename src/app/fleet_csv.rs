//! Fleet CSV bulk import and export actions (#12).

use std::path::PathBuf;

use gpui_kit::{Context, PathPromptOptions};

use super::poll::seed_metrics;
use super::{CrowApp, Screen};
use crate::fleet_csv::{export_servers_csv, parse_servers_csv};

impl CrowApp {
    /// Opens a native save dialog and writes all enrolled SSH servers to a CSV file.
    pub fn export_servers_csv(&mut self, cx: &mut Context<Self>) {
        let default_dir = dirs::document_dir()
            .or_else(dirs::desktop_dir)
            .or_else(dirs::home_dir)
            .unwrap_or_else(|| PathBuf::from("."));
        let (csv, count) = export_servers_csv(&self.fleet.servers, &self.keys.enrolled);
        if count == 0 {
            self.fleet.notice = Some(t!("fleet-csv-nothing-to-export").to_string());
            self.screen = Screen::Fleet;
            cx.notify();
            return;
        }
        let picked = cx.prompt_for_new_path(&default_dir, Some("crow-fleet.csv"));
        cx.spawn(async move |entity, cx| {
            let Ok(Ok(Some(dest))) = picked.await else { return };
            let dest_for_write = dest.clone();
            let res = cx
                .background_executor()
                .spawn(async move { std::fs::write(&dest_for_write, csv.as_bytes()).map_err(|e| e.to_string()) })
                .await;
            let _ = entity.update(cx, |this, cx| {
                this.fleet.notice = Some(match res {
                    Ok(()) => {
                        let file = dest.file_name().and_then(|f| f.to_str()).unwrap_or("crow-fleet.csv");
                        t!("fleet-csv-exported", count = count, file = file)
                    }
                    Err(err) => t!("fleet-csv-export-failed", err = err),
                });
                this.screen = Screen::Fleet;
                cx.notify();
            });
        })
        .detach();
    }

    /// Opens a native file picker and bulk-imports SSH servers from a CSV file.
    pub fn import_servers_csv(&mut self, cx: &mut Context<Self>) {
        if !self.allowed(crate::team::Permission::Vault, None, cx) {
            return;
        }
        let picked = cx.prompt_for_paths(PathPromptOptions {
            files: true,
            directories: false,
            multiple: false,
            prompt: Some(t!("fleet-csv-choose-file").into()),
        });
        cx.spawn(async move |entity, cx| {
            let Ok(Ok(Some(paths))) = picked.await else { return };
            let Some(source) = paths.into_iter().next() else { return };
            let text_res = cx
                .background_executor()
                .spawn(async move { std::fs::read_to_string(&source).map_err(|e| e.to_string()) })
                .await;
            let _ = entity.update(cx, |this, cx| {
                this.screen = Screen::Fleet;
                let text = match text_res {
                    Ok(t) => t,
                    Err(err) => {
                        this.fleet.notice = Some(t!("fleet-csv-read-failed", err = err));
                        cx.notify();
                        return;
                    }
                };

                let mut existing = this.fleet.servers.clone();
                existing.extend(this.fleet.archived.iter().cloned());

                let report = match parse_servers_csv(&text, &existing, &this.keys.enrolled) {
                    Ok(r) => r,
                    Err(err) => {
                        this.fleet.notice = Some(t!("fleet-csv-parse-failed", err = err));
                        cx.notify();
                        return;
                    }
                };

                let imported_count = report.servers.len();
                if imported_count > 0 {
                    if let Ok(db) = this.vault.db().lock() {
                        for group in &report.new_groups {
                            let _ = db.create_server_group(group);
                        }
                        for srv in &report.servers {
                            let _ = db.upsert_server(srv);
                            if let Some(ref kid) = srv.key_id {
                                let _ = db.attach_server_to_key(kid, &srv.name);
                            }
                        }
                    }
                    let (metrics, buffers) = seed_metrics(&report.servers);
                    this.fleet.metrics_store.extend(metrics);
                    this.fleet.buffered_stores.extend(buffers);
                    this.reload_servers();
                    this.reload_server_groups();
                    this.refresh_keys(cx);
                }

                let mut parts = vec![t!("fleet-csv-imported-count", count = imported_count)];
                if report.skipped_duplicates > 0 {
                    parts.push(t!("fleet-csv-skipped-duplicates", count = report.skipped_duplicates));
                }
                if !report.invalid_rows.is_empty() {
                    parts.push(t!("fleet-csv-invalid-rows", count = report.invalid_rows.len()));
                }
                if report.ignored_password_column {
                    parts.push(t!("fleet-csv-password-column-ignored").to_string());
                }
                this.fleet.notice = Some(parts.join(" · "));
                cx.notify();
            });
        })
        .detach();
    }
}
