use std::io::{BufRead, BufReader, Write};
use std::net::{TcpListener, TcpStream};

use probak::app_ezzel;
use serde_json::{Value, json};
use tauri_plugin_updater::{Error, UpdaterExt};

const UJ: &[u8] = include_bytes!("../alairt/uj.csomag");
const REGI: &[u8] = include_bytes!("../alairt/regi.csomag");

// #resz kiszolgalo
/// Két címet szolgál ki: `/jegyzek` és `/csomag`.
fn kiszolgalo(verzio: &str, alairas: &str, csomag: &[u8]) -> String {
    let fulel = TcpListener::bind("127.0.0.1:0").expect("kapu");
    let cim = format!("http://{}", fulel.local_addr().expect("cím"));
    let gep = tauri_plugin_updater::target().expect("célrendszer");
    let jegyzek = json!({
        "version": verzio,
        "platforms": { gep: {
            "url": format!("{cim}/csomag"),
            "signature": alairas.trim(),
        }}
    });
    let csomag = csomag.to_vec();
    std::thread::spawn(move || {
        for k in fulel.incoming().map_while(Result::ok) {
            valaszol(k, jegyzek.to_string().as_bytes(), &csomag);
        }
    });
    format!("{cim}/jegyzek")
}
// #vege

fn valaszol(mut k: TcpStream, jegyzek: &[u8], csomag: &[u8]) {
    let mut sorok = BufReader::new(&k).lines().map_while(Result::ok);
    let elso = sorok.next().unwrap_or_default();
    // a fejlécek végéig olvasunk, különben a kapcsolat megszakad
    sorok.take_while(|s| !s.is_empty()).for_each(drop);
    let test = if elso.contains("/jegyzek") { jegyzek } else { csomag };
    let fej = format!(
        "HTTP/1.1 200 OK\r\nContent-Length: {}\r\n\
         Connection: close\r\n\r\n",
        test.len()
    );
    let _ = k.write_all(&[fej.as_bytes(), test].concat());
}

// #resz tolt
/// Megnézi, van-e új verzió, letölti, és ellenőrzi az aláírást.
fn tolt(cim: &str, plusz: Value) -> Result<Option<usize>, Error> {
    let app = app_ezzel("updater", plusz);
    tauri::async_runtime::block_on(async {
        let frissito = app
            .updater_builder()
            .endpoints(vec![cim.parse().expect("cím")])?
            .build()?;
        match frissito.check().await? {
            Some(uj) => {
                let bajtok = uj.download(|_, _| {}, || {}).await?;
                Ok(Some(bajtok.len()))
            }
            None => Ok(None),
        }
    })
}
// #vege

// #resz probak
#[test]
fn a_jo_csomag_atmegy() {
    let cim = kiszolgalo("1.1.0", include_str!("../alairt/uj.sig"), UJ);
    let bajt = tolt(&cim, Value::Null).expect("érvényes aláírás");
    assert_eq!(bajt, Some(UJ.len()));
}

#[test]
fn egyetlen_bit_is_szamit() {
    let mut rossz = UJ.to_vec();
    rossz[10] ^= 1;
    let cim =
        kiszolgalo("1.1.0", include_str!("../alairt/uj.sig"), &rossz);
    println!("{}", tolt(&cim, Value::Null).expect_err("átírták"));
}

#[test]
fn idegen_kulcs_nem_eleg() {
    let alairas = include_str!("../alairt/uj_idegen_kulccsal.sig");
    let cim = kiszolgalo("1.1.0", alairas, UJ);
    println!("{}", tolt(&cim, Value::Null).expect_err("más írta alá"));
}

#[test]
fn a_regi_verziot_nem_ajanlja() {
    let cim =
        kiszolgalo("0.0.9", include_str!("../alairt/regi.sig"), REGI);
    assert_eq!(tolt(&cim, Value::Null).expect("válasz"), None);
}
// #vege

// #resz visszaleptetes
/// A jegyzéket senki sem írta alá: a verziószám bármi lehet benne.
#[test]
fn regi_csomag_uj_szam_alatt() {
    // olyan aláírás, amelyben nincs benne a verzió
    let alairas = include_str!("../alairt/regi_verzio_nelkul.sig");
    let cim = kiszolgalo("9.9.9", alairas, REGI);
    let bajt = tolt(&cim, Value::Null).expect("alapbeállítással");
    assert_eq!(bajt, Some(REGI.len()), "a hibás régi verzió átjutott");

    let szigoru = json!({ "requireSignedVersion": true });
    println!("{}", tolt(&cim, szigoru).expect_err("nincs verzió"));
}

#[test]
fn ha_a_verzio_is_alairt() {
    let cim =
        kiszolgalo("9.9.9", include_str!("../alairt/regi.sig"), REGI);
    println!("{}", tolt(&cim, Value::Null).expect_err("eltér"));
}
// #vege
