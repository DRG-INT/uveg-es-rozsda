//! Forgó biztonsági másolat a program adatmappájának egy fájljáról.

use serde::Deserialize;
use tauri::plugin::{Builder, TauriPlugin};
use tauri::{Manager, RunEvent, Runtime};

mod masolat;
mod parancsok;

pub use masolat::{Hiba, Masolat, Mentes};

// #resz beallitas
/// `tauri.conf.json` > `plugins` > `mentes`
#[derive(Debug, Clone, Deserialize)]
#[serde(default, rename_all = "camelCase", deny_unknown_fields)]
pub struct Beallitas {
    /// Ennyi másolat marad meg fájlonként.
    pub megtart: usize,
    /// Kilépéskor erről a fájlról magától készül másolat.
    pub kilepeskor: Option<String>,
}

impl Default for Beallitas {
    fn default() -> Self {
        Self { megtart: 5, kilepeskor: None }
    }
}
// #vege

// #resz init
pub fn init<R: Runtime>() -> TauriPlugin<R, Option<Beallitas>> {
    Builder::<R, Option<Beallitas>>::new("mentes")
        .invoke_handler(tauri::generate_handler![
            parancsok::keszit,
            parancsok::lista,
        ])
        .setup(|app, api| {
            let beallitas = api.config().clone().unwrap_or_default();
            let mappa = app.path().app_data_dir()?;
            app.manage(Mentes::uj(mappa, beallitas));
            Ok(())
        })
        .on_event(|app, esemeny| {
            if matches!(esemeny, RunEvent::Exit) {
                app.mentes().kilepeskor();
            }
        })
        .build()
}
// #vege

// #resz trait
/// A mag oldalán így hívható: `app.mentes().keszit("lista.txt")`.
pub trait MentesExt<R: Runtime> {
    fn mentes(&self) -> &Mentes;
}

impl<R: Runtime, T: Manager<R>> MentesExt<R> for T {
    fn mentes(&self) -> &Mentes {
        self.state::<Mentes>().inner()
    }
}
// #vege
