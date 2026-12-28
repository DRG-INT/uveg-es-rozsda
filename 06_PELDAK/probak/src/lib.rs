//! Üres mag három paranccsal; a jogokat a próbák futás közben adják hozzá.

use std::sync::Mutex;

use serde_json::Value;
use tauri::http::HeaderMap;
use tauri::ipc::{CallbackFn, InvokeBody};
use tauri::test::{INVOKE_KEY, MockRuntime, mock_builder};
use tauri::webview::InvokeRequest;
use tauri::{App, State, WebviewWindow, WebviewWindowBuilder};

#[tauri::command]
fn alfa() -> &'static str {
    "alfa"
}

#[tauri::command]
fn beta() -> &'static str {
    "beta"
}

/// Nincs a build.rs listájában.
#[tauri::command]
fn kimaradt() -> &'static str {
    "kimaradt"
}

#[tauri::command]
fn allapotos(szam: State<'_, Mutex<u32>>) -> u32 {
    let mut sz = szam.lock().expect("zár");
    *sz += 1;
    *sz
}

pub fn app() -> App<MockRuntime> {
    app_ezzel("mentes", Value::Null)
}

/// A beállítófájl `plugins` szakaszában egy bővítmény beállítását
/// kiegészíti a megadott kulcsokkal.
pub fn app_ezzel(nev: &str, plusz: Value) -> App<MockRuntime> {
    let mut keret = tauri::generate_context!();
    let regi = keret.config_mut().plugins.0.entry(nev.into());
    if let (Value::Object(mi), Value::Object(uj)) =
        (regi.or_insert(Value::Null), plusz)
    {
        mi.extend(uj);
    }
    mock_builder()
        .plugin(tauri_plugin_http::init())
        .plugin(tauri_plugin_mentes::init())
        .plugin(tauri_plugin_updater::Builder::new().build())
        .invoke_handler(tauri::generate_handler![
            alfa, beta, kimaradt, allapotos
        ])
        .build(keret)
        .expect("app")
}

pub fn ablak(
    app: &App<MockRuntime>,
    nev: &str,
) -> WebviewWindow<MockRuntime> {
    WebviewWindowBuilder::new(app, nev, Default::default())
        .build()
        .expect("ablak")
}

/// Hívás a megadott címről: helyi lapról vagy idegen webhelyről.
pub fn hiv_innen(
    ablak: &WebviewWindow<MockRuntime>,
    cim: &str,
    parancs: &str,
    adat: Value,
) -> Result<Value, String> {
    hiv_fejleccel(ablak, cim, parancs, adat, HeaderMap::new())
}

pub fn hiv_fejleccel(
    ablak: &WebviewWindow<MockRuntime>,
    cim: &str,
    parancs: &str,
    adat: Value,
    fejlec: HeaderMap,
) -> Result<Value, String> {
    let keres = InvokeRequest {
        cmd: parancs.into(),
        callback: CallbackFn(0),
        error: CallbackFn(1),
        url: cim.parse().expect("cím"),
        body: InvokeBody::Json(adat),
        headers: fejlec,
        invoke_key: INVOKE_KEY.into(),
    };
    tauri::test::get_ipc_response(ablak, keres)
        .map(|b| b.deserialize().expect("json"))
        .map_err(|h| {
            h.as_str().map_or_else(|| h.to_string(), str::to_owned)
        })
}

pub fn hiv(
    ablak: &WebviewWindow<MockRuntime>,
    parancs: &str,
) -> Result<Value, String> {
    hiv_innen(ablak, "tauri://localhost", parancs, Value::Null)
}
