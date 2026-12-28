//! Próbák ablak nélkül: a híd és a kapu együtt, a valódi beállításokkal.

use std::sync::Mutex;

use serde_json::{Value, json};
use tauri::ipc::{CallbackFn, InvokeBody};
use tauri::test::{INVOKE_KEY, MockRuntime, mock_builder};
use tauri::webview::InvokeRequest;
use tauri::{App, Manager, WebviewWindow, WebviewWindowBuilder};

use crate::parancsok::{Allapot, Haladas, betolt};
use crate::tar::Tar;

// #resz app
/// Ugyanaz a parancslista és ugyanaz a kapu, mint élesben; csak az ablak
/// és a tár van a memóriában.
fn app() -> App<MockRuntime> {
    let app = mock_builder()
        .plugin(tauri_plugin_opener::init())
        .invoke_handler(crate::kezelo())
        .build(crate::keret())
        .expect("app");
    let ut = std::env::temp_dir().join("cedula-proba-nincs.json");
    app.manage(Allapot::uj(Tar::memoriaban().expect("tár"), ut));
    app
}

fn ablak(
    app: &App<MockRuntime>,
    nev: &str,
) -> WebviewWindow<MockRuntime> {
    app.get_webview_window(nev).unwrap_or_else(|| {
        WebviewWindowBuilder::new(app, nev, Default::default())
            .build()
            .expect("ablak")
    })
}
// #vege

// #resz hiv
/// Úgy hív, ahogyan a felület hívna: név és JSON.
fn hiv(
    ablak: &WebviewWindow<MockRuntime>,
    parancs: &str,
    adat: Value,
) -> Result<Value, Value> {
    let keres = InvokeRequest {
        cmd: parancs.into(),
        callback: CallbackFn(0),
        error: CallbackFn(1),
        url: ablak.url().expect("cím"),
        body: InvokeBody::Json(adat),
        headers: Default::default(),
        invoke_key: INVOKE_KEY.into(),
    };
    tauri::test::get_ipc_response(ablak, keres)
        .map(|b| b.deserialize().expect("json"))
}
// #vege

// #resz korut
#[test]
fn letrehoz_keres_torol() {
    let app = app();
    let fo = ablak(&app, "main");
    let vazlat = json!({ "cim": " Tűzőgép ", "szoveg": "#iroda" });
    let c = hiv(&fo, "cedula_letrehoz", json!({ "vazlat": vazlat }))
        .expect("létrejön");
    assert_eq!(c["cim"], "Tűzőgép");
    assert_eq!(c["cimkek"], json!(["iroda"]));

    let mind = hiv(&fo, "cedula_lista", json!({ "keresett": "tuzo" }));
    assert_eq!(mind.expect("lista").as_array().map(Vec::len), Some(1));

    let id = json!({ "id": c["id"] });
    assert_eq!(hiv(&fo, "cedula_torol", id.clone()), Ok(json!(true)));
    let h = hiv(&fo, "cedula_torol", id).expect_err("már nincs");
    assert_eq!(h["kod"], "nincs-ilyen");
}
// #vege

// #resz kapu
#[test]
fn a_beallitasablak_nem_fer_a_cedulakhoz() {
    let app = app();
    let fo = ablak(&app, "main");
    let b = ablak(&app, "beallitasok");
    let ures = || json!({ "keresett": "" });

    assert!(hiv(&fo, "cedula_lista", ures()).is_ok());
    assert!(hiv(&b, "beallitas_olvas", json!({})).is_ok());

    let h = hiv(&b, "cedula_lista", ures()).expect_err("tiltott");
    let h = h.as_str().expect("szöveg").to_owned();
    assert!(h.contains("not allowed"), "{h}");
    println!("{h}");

    let ir = json!({ "uj": { "tema": "sotet" } });
    assert!(hiv(&fo, "beallitas_ir", ir).is_err());
    let idegen = ablak(&app, "idegen");
    assert!(hiv(&idegen, "cedula_lista", ures()).is_err());
}
// #vege

// #resz lap
/// A jogosultsági lap, próbaként. Sorrend: főablak, beállításablak,
/// és egy olyan ablak, amelynek senki nem adott jogot.
#[test]
fn a_jogosultsagi_lap_igaz() {
    let app = app();
    let hol = ["main", "beallitasok", "idegen"].map(|c| ablak(&app, c));
    for (parancs, lap) in [
        ("cedula_lista", "x--"),
        ("cedula_letrehoz", "x--"),
        ("cedula_modosit", "x--"),
        ("cedula_torol", "x--"),
        ("cedula_behoz", "x--"),
        ("cedula_szoszam", "x--"),
        ("cedula_varakozo", "x--"),
        ("beallitas_olvas", "xx-"),
        ("beallitas_ir", "-x-"),
    ] {
        let kapott: String = hol
            .iter()
            .map(|a| if atjut(a, parancs) { 'x' } else { '-' })
            .collect();
        assert_eq!(kapott, lap, "{parancs}");
    }
}

/// Adat nélkül hívunk. Aki a hiányzó adatra panaszkodik, az a kapun
/// már átjutott.
fn atjut(ablak: &WebviewWindow<MockRuntime>, parancs: &str) -> bool {
    match hiv(ablak, parancs, json!({})) {
        Ok(_) => true,
        Err(h) => !h.as_str().is_some_and(|h| h.contains("not allowed")),
    }
}
// #vege

// #resz hatokor
/// Csak a tiltást próbáljuk ki: a jó cím tényleg megnyitná a böngészőt.
#[test]
fn a_lap_csak_https_cimet_nyithat() {
    let app = app();
    let fo = ablak(&app, "main");
    for cim in [
        "http://pelda.hu",
        "file:///etc/passwd",
        "javascript:alert(1)",
        "smb://pelda.hu/mappa",
    ] {
        let h = hiv(&fo, "plugin:opener|open_url", json!({ "url": cim }))
            .expect_err(cim);
        assert_eq!(h, format!("Not allowed to open url {cim}"));
    }
}
// #vege

// #resz hibas
#[test]
fn a_hibas_hivas_nem_jut_a_fuggvenyig() {
    let app = app();
    let fo = ablak(&app, "main");
    for adat in [
        json!({}),
        json!({ "vazlat": { "szoveg": "cím nélkül" } }),
        json!({ "vazlat": { "cim": "a", "admin": true } }),
        json!({ "vazlat": { "cim": 5 } }),
    ] {
        let h = hiv(&fo, "cedula_letrehoz", adat).expect_err("hibás");
        println!("{h}");
    }
}
// #vege

// #resz betolt
#[test]
fn a_behozas_minden_kotegrol_szol() {
    let tar = Mutex::new(Tar::memoriaban().expect("tár"));
    let mut szoveg = String::from("# \nnincs címe\n");
    for i in 0..450 {
        szoveg.push_str(&format!("# {i}. cédula\nszöveg\n"));
    }
    let uzenetek = Mutex::new(Vec::new());
    betolt(&tar, &szoveg, |h| {
        uzenetek.lock().expect("zár").push(h);
    })
    .expect("betölt");
    assert_eq!(
        uzenetek.into_inner().expect("zár"),
        [
            Haladas::Indul { osszes: 451 },
            Haladas::Halad { kesz: 200 },
            Haladas::Halad { kesz: 400 },
            Haladas::Halad { kesz: 450 },
            Haladas::Vege { bekerult: 450, kimaradt: 1 },
        ]
    );
}
// #vege
