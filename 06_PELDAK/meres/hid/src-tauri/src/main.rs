//! Mérőprogram: a felület futtatja a feladatot, és a végén jelent.

use std::time::{Duration, SystemTime, UNIX_EPOCH};

use serde_json::Value;
use tauri::ipc::{Channel, InvokeBody, Request, Response};
use tauri::{
    AppHandle, Emitter, EventTarget, Listener, Manager, WebviewUrl,
    WebviewWindowBuilder,
};

fn most() -> f64 {
    let t = SystemTime::now().duration_since(UNIX_EPOCH).expect("óra");
    t.as_secs_f64() * 1000.0
}

// #resz ures
#[tauri::command]
fn ures() {}

#[tauri::command]
async fn ures_async() {}
// #vege

// #resz bajtok
/// Nyers válasz: a bájtok átalakítás nélkül érkeznek.
#[tauri::command]
fn bajtok(n: usize) -> Response {
    Response::new(vec![7_u8; n])
}

/// Ugyanaz JSON-ként: minden bájtból tízes számrendszerű szám lesz.
#[tauri::command]
fn szamok(n: usize) -> Vec<u8> {
    vec![7_u8; n]
}

/// Feltöltés nyersen: a hívás törzse maga az adat.
#[tauri::command]
fn kap(keres: Request<'_>) -> usize {
    match keres.body() {
        InvokeBody::Raw(b) => b.len(),
        InvokeBody::Json(_) => 0,
    }
}
// #vege

#[tauri::command]
fn kap_json(adat: Vec<u8>) -> usize {
    adat.len()
}

#[tauri::command]
fn szoveg(n: usize) -> String {
    "ő".repeat(n / 2)
}

// #resz csatorna
#[tauri::command]
async fn csatorna(ki: Channel<u32>, db: u32) {
    for i in 0..db {
        let _ = ki.send(i);
    }
}

#[tauri::command]
async fn csatorna_nyers(ki: Channel<Response>, db: u32, n: usize) {
    for _ in 0..db {
        let _ = ki.send(Response::new(vec![7_u8; n]));
    }
}

#[tauri::command]
async fn esemeny(app: AppHandle, db: u32) {
    for i in 0..db {
        let _ = app.emit("szam", i);
    }
}
// #vege

// #resz alszik
/// Rossz minta: a szinkron parancs a főszálon alszik.
#[tauri::command]
fn alszik(ms: u64) {
    std::thread::sleep(Duration::from_millis(ms));
}

#[tauri::command]
async fn alszik_async(ms: u64) {
    std::thread::sleep(Duration::from_millis(ms));
}
// #vege

// #resz cel
/// Minden célzási mód egyszer; a két ablak megszámolja, mit hallott.
#[tauri::command]
async fn celoz(app: AppHandle) {
    let kuld = |cel: EventTarget, mit: &str| {
        app.emit_to(cel, "cel", mit).expect("küldés");
    };
    app.emit("cel", "mindenki").expect("küldés");
    kuld(EventTarget::webview_window("a"), "webview_window a");
    kuld(EventTarget::webview("a"), "webview a");
    kuld(EventTarget::window("a"), "window a");
    kuld(EventTarget::labeled("a"), "labeled a");
    kuld(EventTarget::app(), "app");
    kuld(EventTarget::any(), "any");
}
// #vege

#[tauri::command]
fn feladat() -> String {
    std::env::var("MERES").unwrap_or_default()
}

#[tauri::command]
fn atmeneti() -> String {
    std::env::temp_dir().join("hidmeres").display().to_string()
}

#[tauri::command]
fn most_ms() -> f64 {
    most()
}

/// Mikor futott le a felület első hívása a `setup` végéhez képest?
#[tauri::command]
async fn mikor(app: AppHandle) -> Option<f64> {
    app.try_state::<SetupVege>().map(|v| most() - v.0)
}

struct SetupVege(f64);

#[tauri::command]
fn jelent(app: AppHandle, mut adat: Value) {
    if let Ok(t) = std::env::var("INDULT")
        && let Ok(t) = t.parse::<f64>()
    {
        adat["ossz_ms"] = (most() - t).into();
        adat["setup_ms"] = app.state::<Kezdet>().0.into();
        adat["setup_ms"] =
            (adat["setup_ms"].as_f64().unwrap_or(0.0) - t).into();
    }
    adat["pid"] = std::process::id().into();
    adat["build"] =
        if cfg!(debug_assertions) { "debug" } else { "release" }.into();
    let ki = std::env::var("KI").expect("KI");
    std::fs::write(ki, adat.to_string()).expect("írás");
    if std::env::var("MARAD").is_err() {
        app.exit(0);
    }
}

struct Kezdet(f64);

/// `ELET=1`: kiírja az események sorrendjét, és egyszer nem enged bezárni.
fn elet(app: &AppHandle, e: &tauri::RunEvent) {
    static ELSO: std::sync::Once = std::sync::Once::new();
    if std::env::var("ELET").is_err()
        || matches!(e, tauri::RunEvent::MainEventsCleared)
    {
        return;
    }
    eprintln!("{e:?}");
    if let tauri::RunEvent::WindowEvent {
        label,
        event: tauri::WindowEvent::CloseRequested { api, .. },
        ..
    } = e
    {
        let ujra = app.get_webview_window(label);
        ELSO.call_once(|| {
            eprintln!("  -> prevent_close");
            api.prevent_close();
            std::thread::spawn(move || {
                std::thread::sleep(Duration::from_millis(300));
                let _ = ujra.map(|a| a.close());
            });
        });
    }
}

fn main() {
    tauri::Builder::default()
        .invoke_handler(tauri::generate_handler![
            ures,
            ures_async,
            bajtok,
            szamok,
            kap,
            kap_json,
            szoveg,
            csatorna,
            csatorna_nyers,
            esemeny,
            alszik,
            alszik_async,
            celoz,
            feladat,
            atmeneti,
            most_ms,
            mikor,
            jelent
        ])
        .setup(|app| {
            app.manage(Kezdet(most()));
            #[cfg(target_os = "macos")]
            app.set_activation_policy(
                tauri::ActivationPolicy::Accessory,
            );
            let ket = std::env::var("MERES").as_deref() == Ok("cel");
            // ha a beállítófájlban van ablak, az a setup előtt elkészült
            let van = app.get_webview_window("a").is_some();
            eprintln!("setup: kész ablak a beállításból: {van}");
            for (i, nev) in
                ["a", "b"].iter().take(1 + usize::from(ket)).enumerate().skip(usize::from(van))
            {
                let lap = WebviewUrl::App("index.html".into());
                WebviewWindowBuilder::new(app, *nev, lap)
                    .title("mérés")
                    .inner_size(260.0, 120.0)
                    .position(20.0 + 280.0 * i as f64, 700.0)
                    .focused(false)
                    .background_throttling(
                        tauri::utils::config::BackgroundThrottlingPolicy::Disabled,
                    )
                    .build()?;
            }
            app.listen_any("cel", |e| eprintln!("mag, any: {}", e.payload()));
            app.listen("cel", |e| eprintln!("mag, app: {}", e.payload()));
            if let Ok(ms) = std::env::var("LASSU") {
                let ms = ms.parse().unwrap_or(0);
                std::thread::sleep(Duration::from_millis(ms));
            }
            if std::env::var("ELET").is_ok() {
                let a = app.get_webview_window("a").expect("ablak");
                std::thread::spawn(move || {
                    std::thread::sleep(Duration::from_millis(1200));
                    let _ = a.close();
                });
            }
            app.manage(SetupVege(most()));
            Ok(())
        })
        .build(tauri::generate_context!())
        .expect("mérés")
        .run(|app, e| elet(app, &e));
}
