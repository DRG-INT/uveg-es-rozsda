//! Amit a felület hívhat. Itt dől el, melyik fájlhoz nyúlhat.

use std::sync::Arc;

use serde::Deserialize;
use tauri::ipc::{CommandScope, GlobalScope};
use tauri::{AppHandle, Runtime};

use crate::{Hiba, Masolat, MentesExt};

// #resz hatokor
/// Egy hatókör-bejegyzés a jogosítványban: `{ "fajl": "lista.txt" }`
#[derive(Debug, Deserialize)]
pub struct Bejegyzes {
    fajl: String,
}

fn ellenoriz(
    fajl: &str,
    sajat: &CommandScope<Bejegyzes>,
    kozos: &GlobalScope<Bejegyzes>,
) -> Result<(), Hiba> {
    let van =
        |lista: &[Arc<Bejegyzes>]| lista.iter().any(|b| b.fajl == fajl);
    let tiltott = van(sajat.denies()) || van(kozos.denies());
    let engedett = van(sajat.allows()) || van(kozos.allows());
    if engedett && !tiltott {
        Ok(())
    } else {
        Err(Hiba::Tiltott(fajl.to_owned()))
    }
}
// #vege

// #resz parancs
#[tauri::command]
pub(crate) async fn keszit<R: Runtime>(
    app: AppHandle<R>,
    sajat: CommandScope<Bejegyzes>,
    kozos: GlobalScope<Bejegyzes>,
    fajl: String,
) -> Result<Masolat, Hiba> {
    ellenoriz(&fajl, &sajat, &kozos)?;
    app.mentes().keszit(&fajl)
}
// #vege

#[tauri::command]
pub(crate) async fn lista<R: Runtime>(
    app: AppHandle<R>,
    sajat: CommandScope<Bejegyzes>,
    kozos: GlobalScope<Bejegyzes>,
    fajl: String,
) -> Result<Vec<Masolat>, Hiba> {
    ellenoriz(&fajl, &sajat, &kozos)?;
    app.mentes().lista(&fajl)
}
