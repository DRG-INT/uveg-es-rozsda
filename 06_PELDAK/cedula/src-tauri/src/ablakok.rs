//! Ablakok nyitása és előhívása.

use tauri::{
    AppHandle, Manager, RunEvent, Runtime, WebviewUrl,
    WebviewWindowBuilder, Window, WindowEvent,
};

use crate::parancsok::Allapot;

pub const FO: &str = "main";
pub const BEALLITASOK: &str = "beallitasok";

// #resz elohiv
pub fn elohiv<R: Runtime>(app: &AppHandle<R>) -> tauri::Result<()> {
    let Some(ablak) = app.get_webview_window(FO) else { return Ok(()) };
    ablak.show()?;
    ablak.unminimize()?;
    ablak.set_focus()
}
// #vege

// #resz bezaras
/// Ha a felhasználó így kérte, a bezárás csak elrejti a főablakot.
pub fn bezaras<R: Runtime>(ablak: &Window<R>, esemeny: &WindowEvent) {
    let WindowEvent::CloseRequested { api, .. } = esemeny else { return };
    let marad = ablak.state::<Allapot>().beallitva().talcan_marad;
    if marad && ablak.label() == FO {
        api.prevent_close();
        let _ = ablak.hide();
    }
}

/// macOS-en a Dock-ikonra kattintva a rejtett ablaknak elő kell jönnie.
pub fn futas<R: Runtime>(app: &AppHandle<R>, esemeny: &RunEvent) {
    #[cfg(target_os = "macos")]
    if let RunEvent::Reopen { has_visible_windows: false, .. } = esemeny {
        let _ = elohiv(app);
    }
    #[cfg(not(target_os = "macos"))]
    let _ = (app, esemeny);
}
// #vege

// #resz beallitasok
/// A címke alapján kapja meg a maga szűkebb jogait.
pub fn beallitasok<R: Runtime>(app: &AppHandle<R>) -> tauri::Result<()> {
    if let Some(van) = app.get_webview_window(BEALLITASOK) {
        return van.set_focus();
    }
    let lap = WebviewUrl::App("beallitasok.html".into());
    WebviewWindowBuilder::new(app, BEALLITASOK, lap)
        .title("Beállítások")
        .inner_size(440.0, 290.0)
        .resizable(false)
        .build()?;
    Ok(())
}
// #vege
