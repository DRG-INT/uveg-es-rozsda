//! A mellékelt segédprogram (sidecar) hívása: soronként egy JSON.

use serde::{Deserialize, Serialize};
use tauri::{AppHandle, Runtime};
use tauri_plugin_shell::ShellExt;
use tauri_plugin_shell::process::CommandEvent;

use crate::hiba::{Eredmeny, Hiba};

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Szamlalas {
    pub szo: usize,
    pub jel: usize,
    pub mondat: usize,
}

// #resz szamol
pub async fn szamol<R: Runtime>(
    app: &AppHandle<R>,
    szoveg: &str,
) -> Eredmeny<Szamlalas> {
    let hiba = |h: tauri_plugin_shell::Error| Hiba::Seged(h.to_string());
    let seged = app.shell().sidecar("szamlalo").map_err(hiba)?;
    let (mut jon, mut gyerek) = seged.spawn().map_err(hiba)?;

    let kerdes = serde_json::json!({ "szoveg": szoveg });
    gyerek.write(format!("{kerdes}\n").as_bytes()).map_err(hiba)?;

    while let Some(esemeny) = jon.recv().await {
        match esemeny {
            CommandEvent::Stdout(sor) => {
                gyerek.kill().map_err(hiba)?;
                return serde_json::from_slice(&sor)
                    .map_err(|h| Hiba::Seged(h.to_string()));
            }
            CommandEvent::Stderr(sor) => {
                log::warn!("{}", String::from_utf8_lossy(&sor));
            }
            CommandEvent::Error(h) => return Err(Hiba::Seged(h)),
            _ => break,
        }
    }
    Err(Hiba::Seged("válasz nélkül kilépett".into()))
}
// #vege
