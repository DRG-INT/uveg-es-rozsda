use std::sync::Mutex;

use probak::{ablak, app, hiv, hiv_fejleccel, hiv_innen};
use serde_json::{Value, json};
use tauri::Manager;

// #resz ablakonkent
#[test]
fn az_engedely_ablakra_szol() {
    let app = app();
    app.add_capability(
        r#"{ "identifier": "a", "windows": ["egy"],
             "permissions": ["allow-alfa"] }"#,
    )
    .expect("a");
    let (egy, ketto) = (ablak(&app, "egy"), ablak(&app, "ketto"));
    assert!(hiv(&egy, "alfa").is_ok());
    assert!(hiv(&ketto, "alfa").is_err());
    assert!(hiv(&egy, "beta").is_err());
}
// #vege

// #resz tiltas
#[test]
fn a_tiltas_viszont_mindenkire() {
    let app = app();
    for jog in [
        r#"{ "identifier": "a", "windows": ["egy"],
             "permissions": ["allow-alfa"] }"#,
        r#"{ "identifier": "b", "windows": ["ketto"],
             "permissions": ["deny-alfa"] }"#,
    ] {
        app.add_capability(jog).expect("jog");
    }
    let egy = ablak(&app, "egy");
    let h = hiv(&egy, "alfa").expect_err("a másik ablak tiltása miatt");
    println!("{h}");
}
// #vege

// #resz kimaradt
#[test]
fn ami_a_listabol_kimaradt_az_hivhatatlan() {
    let app = app();
    let egy = ablak(&app, "egy");
    let h = hiv(&egy, "kimaradt").expect_err("nincs rá jog");
    println!("{h}");
    let h = app.add_capability(
        r#"{ "identifier": "a", "windows": ["*"],
             "permissions": ["allow-beta"] }"#,
    );
    assert!(h.is_ok());
    assert!(hiv(&egy, "beta").is_ok());
}
// #vege

// #resz idegen
#[test]
fn idegen_webhely_kulon_engedellyel() {
    let app = app();
    app.add_capability(
        r#"{ "identifier": "helyi", "windows": ["*"],
             "permissions": ["allow-alfa"] }"#,
    )
    .expect("helyi");
    let egy = ablak(&app, "egy");
    let onnan = |cim| hiv_innen(&egy, cim, "alfa", Value::Null);
    assert!(onnan("tauri://localhost").is_ok());
    assert!(onnan("https://pelda.hu/lap").is_err());

    app.add_capability(
        r#"{ "identifier": "tavoli", "windows": ["*"],
             "local": false,
             "remote": { "urls": ["https://*.pelda.hu"] },
             "permissions": ["allow-alfa"] }"#,
    )
    .expect("távoli");
    assert!(onnan("https://app.pelda.hu/lap").is_ok());
    assert!(onnan("https://pelda.hu/lap").is_err());
    assert!(onnan("https://app.pelda.hu.gonosz.hu/").is_err());
    assert!(onnan("http://app.pelda.hu/").is_err());
}
// #vege

// #resz mintak
#[test]
fn ablaknevek_mintaval() {
    let app = app();
    app.add_capability(
        r#"{ "identifier": "sz", "windows": ["lap-*"],
             "permissions": ["allow-alfa"] }"#,
    )
    .expect("jog");
    assert!(hiv(&ablak(&app, "lap-1"), "alfa").is_ok());
    assert!(hiv(&ablak(&app, "lap-1-2"), "alfa").is_ok());
    assert!(hiv(&ablak(&app, "lap"), "alfa").is_err());
}
// #vege

// #resz allapot
#[test]
fn a_kezeletlen_allapot_futas_kozben_derul_ki() {
    let app = app();
    app.add_capability(
        r#"{ "identifier": "a", "windows": ["*"],
             "permissions": ["allow-allapotos"] }"#,
    )
    .expect("jog");
    let egy = ablak(&app, "egy");
    app.manage(5_u32); // nem Mutex<u32>
    let h = hiv(&egy, "allapotos").expect_err("más típus");
    println!("{h}");
    assert!(app.manage(Mutex::new(5_u32)));
    assert!(!app.manage(Mutex::new(9_u32)), "a második nem írja felül");
    assert_eq!(hiv(&egy, "allapotos"), Ok(json!(6)));
}
// #vege

// #resz http
/// A http bővítmény leírásának példája: a minta https, a kérés http.
#[test]
fn a_leiras_peldaja_tiltott() {
    let app = app();
    app.add_capability(
        r#"{ "identifier": "h", "windows": ["*"],
             "permissions": [{ "identifier": "http:default",
               "allow": [{ "url": "https://*.tauri.app" }] }] }"#,
    )
    .expect("jog");
    let egy = ablak(&app, "egy");
    let keres = |url: &str| {
        // a bővítmény a beállításokat fejlécben, kódolva várja
        let adat = json!({ "method": "GET", "url": url, "headers": [] });
        let kod: String = adat
            .to_string()
            .bytes()
            .map(|b| format!("%{b:02X}"))
            .collect();
        let mut fejlec = tauri::http::HeaderMap::new();
        fejlec.insert("client-config", kod.parse().expect("fejléc"));
        hiv_fejleccel(
            &egy,
            "tauri://localhost",
            "plugin:http|fetch",
            json!([]),
            fejlec,
        )
    };
    let h = keres("http://test.tauri.app/data.json").expect_err("http");
    println!("{h}");
    assert!(h.contains("url not allowed"), "{h}");
    assert!(keres("https://test.tauri.app/data.json").is_ok());
}
// #vege
