//! A cédula mint adat: típusok és ellenőrzés, ablak és tár nélkül.

use serde::{Deserialize, Serialize};

use crate::hiba::{Eredmeny, Hiba};

pub const CIM_MAX: usize = 120;
pub const SZOVEG_MAX: usize = 100_000;

// #resz tipusok
/// Egy jegyzetcédula, ahogyan a tárból kijön.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct Cedula {
    pub id: i64,
    pub cim: String,
    pub szoveg: String,
    pub cimkek: Vec<String>,
    /// Utolsó módosítás: ezredmásodperc 1970 óta.
    pub modositva: i64,
}

/// Új vagy átírt cédula a felületről. Az ismeretlen mező hiba.
#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct Vazlat {
    pub cim: String,
    #[serde(default)]
    pub szoveg: String,
}
// #vege

// #resz ellenoriz
impl Vazlat {
    /// Itt a határ: ami ezen átjut, abban már megbízunk.
    pub fn ellenoriz(self) -> Eredmeny<Self> {
        let cim = self.cim.trim().to_owned();
        if cim.is_empty() {
            return Err(Hiba::Ervenytelen(
                "A cím nem lehet üres.".into(),
            ));
        }
        if cim.chars().count() > CIM_MAX {
            let szoveg = format!("A cím legfeljebb {CIM_MAX} jel.");
            return Err(Hiba::Ervenytelen(szoveg));
        }
        if self.szoveg.chars().count() > SZOVEG_MAX {
            return Err(Hiba::Ervenytelen("Túl hosszú szöveg.".into()));
        }
        Ok(Self { cim, szoveg: self.szoveg })
    }
}
// #vege

// #resz cimkek
/// A szövegben álló `#címke` szavak: kisbetűvel, ismétlés nélkül.
pub fn cimkek(szoveg: &str) -> Vec<String> {
    let mut ki: Vec<String> = Vec::new();
    for szo in szoveg.split_whitespace() {
        let Some(nev) = szo.strip_prefix('#') else { continue };
        let nev: String = nev
            .chars()
            .take_while(|c| c.is_alphanumeric() || *c == '-')
            .collect();
        let nev = nev.to_lowercase();
        if !nev.is_empty() && !ki.contains(&nev) {
            ki.push(nev);
        }
    }
    ki
}
// #vege

#[cfg(test)]
mod proba {
    use super::*;

    fn vazlat(cim: &str) -> Vazlat {
        Vazlat { cim: cim.into(), szoveg: String::new() }
    }

    // #resz proba
    #[test]
    fn a_cim_hataresetei() {
        assert!(vazlat("  ").ellenoriz().is_err());
        assert!(vazlat(&"ű".repeat(120)).ellenoriz().is_ok());
        assert!(vazlat(&"ű".repeat(121)).ellenoriz().is_err());
        assert_eq!(vazlat(" a ").ellenoriz().expect("jó").cim, "a");
    }

    #[test]
    fn a_cimke_ekezettel_is_cimke() {
        let c = cimkek("Vegyél #Tűzőgépet, #kapocs és #tűzőgépet!");
        assert_eq!(c, ["tűzőgépet", "kapocs"]);
    }
    // #vege

    #[test]
    fn ismeretlen_mezo_hiba() {
        let j = r#"{"cim":"a","szoveg":"b","admin":true}"#;
        assert!(serde_json::from_str::<Vazlat>(j).is_err());
        assert!(serde_json::from_str::<Vazlat>(r#"{"cim":"a"}"#).is_ok());
    }
}
