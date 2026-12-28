//! Cédula: a könyv példaprogramja.

mod ablakok;
mod adat;
mod beallitas;
mod behozatal;
mod hiba;
mod hivatkozas;
mod menu;
mod parancsok;
mod seged;
mod tar;

use tauri::{App, AppHandle, Emitter, Manager, Runtime, Url};
use tauri_plugin_deep_link::DeepLinkExt;

use parancsok::{Allapot, zar};

// #resz elokeszit
/// A főszálon fut, amikor az ablak már áll. A felület hívásai csak
/// ezután kerülnek sorra, tehát az állapotnak itt kell elkészülnie.
fn elokeszit<R: Runtime>(
    app: &mut App<R>,
) -> Result<(), Box<dyn std::error::Error>> {
    let adat = app.path().app_data_dir()?;
    let beall = app.path().app_config_dir()?.join("beallitas.json");
    let tar = tar::Tar::megnyit(&adat.join("cedula.db"))?;
    let allapot = Allapot::uj(tar, beall);
    app.handle().set_theme(allapot.beallitva().tema.ablaknak());
    app.manage(allapot);

    app.set_menu(menu::fo(app.handle())?)?;
    menu::talca(app.handle())?;
    app.on_menu_event(|app, esemeny| {
        menu::kezel(app, esemeny.id().as_ref());
    });
    figyel(app);
    Ok(())
}
// #vege

// #resz figyel
fn figyel<R: Runtime>(app: &App<R>) {
    // Windowson és Linuxon az indító hivatkozás ekkorra már megjött
    if let Ok(Some(cimek)) = app.deep_link().get_current() {
        atvesz(app.handle(), &cimek);
    }
    let kezelo = app.handle().clone();
    app.deep_link().on_open_url(move |esemeny| {
        atvesz(&kezelo, &esemeny.urls());
    });
}

/// A vázlat előbb az állapotba kerül, aztán szól az esemény. Ha a
/// felület még nem él, az esemény elvész, a vázlat nem.
fn atvesz<R: Runtime>(app: &AppHandle<R>, cimek: &[Url]) {
    let Some(v) = cimek.iter().find_map(hivatkozas::ertelmez) else {
        log::warn!("ismeretlen hivatkozás");
        return;
    };
    *zar(&app.state::<Allapot>().varakozo) = Some(v);
    let _ = ablakok::elohiv(app);
    let _ = app.emit_to(ablakok::FO, "menu", "varakozo");
}
// #vege

// #resz run
#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    panik_a_naploba();
    tauri::Builder::default()
        // ennek kell elsőnek lennie: a második példány itt lép ki
        .plugin(tauri_plugin_single_instance::init(|app, _, _| {
            let _ = ablakok::elohiv(app);
        }))
        .plugin(naplo())
        .plugin(orseg())
        .plugin(tauri_plugin_deep_link::init())
        .plugin(tauri_plugin_dialog::init())
        .plugin(tauri_plugin_opener::init())
        .plugin(tauri_plugin_shell::init())
        .plugin(tauri_plugin_window_state::Builder::new().build())
        .setup(elokeszit)
        .on_window_event(ablakok::bezaras)
        .invoke_handler(kezelo())
        .build(keret())
        .expect("a Cédula nem indult el")
        .run(|app, esemeny| ablakok::futas(app, &esemeny));
}
// #vege

// #resz orseg
/// A tartalomszabályzat az elnavigálást nem fogja meg: a lap egy idegen
/// cím végén kivihetné az adatot. Ezért a saját címén marad.
fn orseg<R: Runtime>() -> tauri::plugin::TauriPlugin<R> {
    tauri::plugin::Builder::new("orseg")
        .on_navigation(|_, cim| {
            let marad = sajat_lap(cim);
            if !marad {
                log::warn!("tiltott navigáció: {:?}", cim.host_str());
            }
            marad
        })
        .build()
}

fn sajat_lap(cim: &Url) -> bool {
    match (cim.scheme(), cim.host_str()) {
        ("tauri", Some("localhost")) => true,
        ("http" | "https", Some("tauri.localhost")) => true,
        // `tauri dev` alatt a lap a helyi kiszolgálóról jön
        ("http", Some("localhost")) => cfg!(dev),
        _ => false,
    }
}
// #vege

// #resz naplo
/// Szint nélkül a bővítmény kiadásban is mindent ír, nyomkövetéssel.
fn naplo<R: Runtime>() -> tauri::plugin::TauriPlugin<R> {
    tauri_plugin_log::Builder::new().level(log::LevelFilter::Info).build()
}
// #vege

// #resz panik
/// Ablakos programnál a pánik üzenetét senki nem látja: naplóba is írjuk.
fn panik_a_naploba() {
    let eredeti = std::panic::take_hook();
    std::panic::set_hook(Box::new(move |p| {
        log::error!("váratlan leállás: {p}");
        eredeti(p);
    }));
}
// #vege

// #resz keret
/// A beállítások és a beépített fájlok. A makró egy programban csak
/// egyszer bontható ki, ezért a próbák is ezt a függvényt hívják.
fn keret<R: Runtime>() -> tauri::Context<R> {
    tauri::generate_context!()
}
// #vege

// #resz kezelo
/// Külön függvény, hogy a próbák is ugyanezt a listát használják.
fn kezelo<R: Runtime>()
-> impl Fn(tauri::ipc::Invoke<R>) -> bool + Send + Sync + 'static {
    tauri::generate_handler![
        parancsok::cedula_lista,
        parancsok::cedula_letrehoz,
        parancsok::cedula_modosit,
        parancsok::cedula_torol,
        parancsok::cedula_behoz,
        parancsok::cedula_szoszam,
        parancsok::cedula_varakozo,
        parancsok::beallitas_olvas,
        parancsok::beallitas_ir,
    ]
}
// #vege

#[cfg(test)]
mod proba;

// #resz orproba
#[cfg(test)]
#[test]
fn csak_a_sajat_lapra_mehet() {
    let jo = |s: &str| sajat_lap(&s.parse().expect("cím"));
    assert!(jo("tauri://localhost/index.html"));
    assert!(jo("http://tauri.localhost/"));
    assert!(!jo("https://pelda.hu/?adat=titok"));
    assert!(!jo("http://tauri.localhost.pelda.hu/"));
    assert!(!jo("data:text/html,x"));
}
// #vege

#[cfg(test)]
#[test]
fn a_panik_a_naploba_is_bekerul() {
    use std::sync::Mutex;
    static SOROK: Mutex<Vec<String>> = Mutex::new(Vec::new());
    struct Gyujto;
    impl log::Log for Gyujto {
        fn enabled(&self, _: &log::Metadata<'_>) -> bool {
            true
        }
        fn log(&self, r: &log::Record<'_>) {
            SOROK.lock().expect("zár").push(r.args().to_string());
        }
        fn flush(&self) {}
    }
    log::set_logger(&Gyujto).expect("napló");
    log::set_max_level(log::LevelFilter::Error);
    panik_a_naploba();
    let _ = std::panic::catch_unwind(|| panic!("próbapánik"));
    let sorok = SOROK.lock().expect("zár");
    assert!(sorok.iter().any(|s| {
        s.starts_with("váratlan leállás") && s.contains("próbapánik")
    }));
}
