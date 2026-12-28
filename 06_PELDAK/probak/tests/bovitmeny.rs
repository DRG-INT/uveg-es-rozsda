use std::fs;

use probak::{ablak, app, hiv_innen};
use serde_json::json;
use tauri::Manager;
use tauri_plugin_mentes::{Beallitas, Mentes};

// #resz kapu
#[test]
fn a_bovitmeny_alapbol_zarva() {
    let app = app();
    let egy = ablak(&app, "egy");
    let hiv = |parancs: &str, fajl: &str| {
        let parancs = format!("plugin:mentes|{parancs}");
        let adat = json!({ "fajl": fajl });
        hiv_innen(&egy, "tauri://localhost", &parancs, adat)
            .expect_err("nem futhat le")
    };
    println!("jog nélkül: {}", hiv("keszit", "lista.txt"));

    app.add_capability(
        r#"{ "identifier": "m", "windows": ["egy"],
             "permissions": ["mentes:default",
               { "identifier": "mentes:allow-keszit",
                 "allow": [{ "fajl": "nincs-ilyen.txt" }] }] }"#,
    )
    .expect("jog");
    println!("más fájlra: {}", hiv("keszit", "../titok.txt"));
    println!("jó fájlra:  {}", hiv("keszit", "nincs-ilyen.txt"));
    // a hatókör csak ahhoz a parancshoz szól, amelyik mellé írtuk
    println!("listázás:   {}", hiv("lista", "nincs-ilyen.txt"));
}
// #vege

// #resz forgas
#[test]
fn csak_az_utolso_harom_marad() {
    let mappa = std::env::temp_dir().join("mentes-proba");
    let _ = fs::remove_dir_all(&mappa);
    fs::create_dir_all(&mappa).expect("mappa");
    fs::write(mappa.join("lista.txt"), "tej").expect("fájl");

    let b = Beallitas { megtart: 3, ..Beallitas::default() };
    let mentes = Mentes::uj(mappa.clone(), b);
    let nevek: Vec<_> = (0..5)
        .map(|_| {
            std::thread::sleep(std::time::Duration::from_millis(3));
            mentes.keszit("lista.txt").expect("másolat").nev
        })
        .collect();

    let marad = mentes.lista("lista.txt").expect("lista");
    assert_eq!(marad.len(), 3);
    assert_eq!(marad[0].nev, nevek[4], "a legfrissebb van elöl");
    fs::remove_dir_all(mappa).expect("takarítás");
}
// #vege
