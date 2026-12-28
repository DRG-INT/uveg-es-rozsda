//! `cedula://uj?cim=…&szoveg=…` alakú hivatkozás értelmezése.

use tauri::Url;

use crate::adat::Vazlat;

// #resz ertelmez
/// Bárki küldhet ilyen hivatkozást, ezért csak vázlat lesz belőle:
/// menteni a felhasználó ment, gombbal.
pub fn ertelmez(cim: &Url) -> Option<Vazlat> {
    if cim.scheme() != "cedula" || cim.host_str() != Some("uj") {
        return None;
    }
    let mut v = Vazlat { cim: String::new(), szoveg: String::new() };
    for (nev, ertek) in cim.query_pairs() {
        match nev.as_ref() {
            "cim" => v.cim = ertek.into_owned(),
            "szoveg" => v.szoveg = ertek.into_owned(),
            _ => return None,
        }
    }
    v.ellenoriz().ok()
}
// #vege

#[cfg(test)]
mod proba {
    use super::*;

    fn e(s: &str) -> Option<Vazlat> {
        ertelmez(&s.parse().expect("url"))
    }

    // #resz proba
    #[test]
    fn csak_a_vart_alak_jut_at() {
        let v =
            e("cedula://uj?cim=Tej%20%C3%A9s%20keny%C3%A9r").expect("v");
        assert_eq!(v.cim, "Tej és kenyér");
        assert!(e("cedula://uj").is_none());
        assert!(e("cedula://torol?cim=a").is_none());
        assert!(e("cedula://uj?cim=a&parancs=b").is_none());
        assert!(e("https://uj/?cim=a").is_none());
    }
    // #vege
}
