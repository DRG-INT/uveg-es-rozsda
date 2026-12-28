//! Magyar menü és tálcaikon.

use tauri::menu::{
    AboutMetadata, HELP_SUBMENU_ID, Menu, MenuBuilder, MenuItemBuilder,
    SubmenuBuilder, WINDOW_SUBMENU_ID,
};
use tauri::tray::TrayIconBuilder;
use tauri::{AppHandle, Emitter, Runtime};

use crate::ablakok;

// #resz fo
pub fn fo<R: Runtime>(app: &AppHandle<R>) -> tauri::Result<Menu<R>> {
    let beallitasok =
        MenuItemBuilder::with_id("beallitasok", "Beállítások…")
            .accelerator("CmdOrCtrl+,")
            .build(app)?;
    let uj = MenuItemBuilder::with_id("uj", "Új cédula")
        .accelerator("CmdOrCtrl+N")
        .build(app)?;
    let nevjegy = AboutMetadata {
        copyright: app.config().bundle.copyright.clone(),
        ..Default::default()
    };

    let program = SubmenuBuilder::new(app, "Cédula")
        .about_with_text("A Cédula névjegye", Some(nevjegy))
        .separator()
        .item(&beallitasok)
        .separator()
        .hide_with_text("Elrejtés")
        .hide_others_with_text("A többi elrejtése")
        .show_all_with_text("Mind látszik")
        .separator()
        .quit_with_text("Kilépés")
        .build()?;
    let cedula = SubmenuBuilder::new(app, "Kártya")
        .item(&uj)
        .text("behoz", "Behozás fájlból…")
        .build()?;
    let szerkeszt = SubmenuBuilder::new(app, "Szerkesztés")
        .undo_with_text("Visszavonás")
        .redo_with_text("Mégis")
        .separator()
        .cut_with_text("Kivágás")
        .copy_with_text("Másolás")
        .paste_with_text("Beillesztés")
        .select_all_with_text("Mindent kijelöl")
        .build()?;
    // e két azonosítót a macOS a maga Ablak és Súgó menüjéhez keresi
    let ablak = SubmenuBuilder::with_id(app, WINDOW_SUBMENU_ID, "Ablak")
        .minimize_with_text("Kicsinyítés")
        .close_window_with_text("Bezárás")
        .build()?;
    let sugo =
        SubmenuBuilder::with_id(app, HELP_SUBMENU_ID, "Súgó").build()?;

    MenuBuilder::new(app)
        .items(&[&program, &cedula, &szerkeszt, &ablak, &sugo])
        .build()
}
// #vege

// #resz esemeny
/// A menü és a tálcaikon közös kezelője, azonosító szerint.
pub fn kezel<R: Runtime>(app: &AppHandle<R>, mi: &str) {
    let kesz = match mi {
        "uj" | "behoz" => ablakok::elohiv(app)
            .and_then(|()| app.emit_to(ablakok::FO, "menu", mi)),
        "elo" => ablakok::elohiv(app),
        "beallitasok" => {
            // külön szálon: Windowson az eseménykezelőből nyitott
            // ablak megakasztaná a programot
            let app = app.clone();
            std::thread::spawn(move || {
                if let Err(h) = ablakok::beallitasok(&app) {
                    log::error!("beállításablak: {h}");
                }
            });
            Ok(())
        }
        "kilep" => {
            app.exit(0);
            Ok(())
        }
        _ => Ok(()),
    };
    if let Err(h) = kesz {
        log::error!("menüpont ({mi}): {h}");
    }
}
// #vege

// #resz talca
pub fn talca<R: Runtime>(app: &AppHandle<R>) -> tauri::Result<()> {
    let menu = MenuBuilder::new(app)
        .text("uj", "Új cédula")
        .text("elo", "Megnyitás")
        .separator()
        .text("kilep", "Kilépés")
        .build()?;
    TrayIconBuilder::with_id("fo")
        .icon_templated(tauri::include_image!("icons/talca.png"))
        .tooltip("Cédula")
        .menu(&menu)
        .build(app)?;
    Ok(())
}
// #vege
