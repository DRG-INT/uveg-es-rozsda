//! Egyetlen hibatípus, amelyet a felület is megért.

use serde::ser::{Serialize, SerializeStruct, Serializer};

// #resz tipus
#[derive(Debug, thiserror::Error)]
pub enum Hiba {
    #[error("{0}")]
    Ervenytelen(String),
    #[error("Nincs {0} számú cédula.")]
    NincsIlyen(i64),
    #[error("adatbázis: {0}")]
    Adatbazis(#[from] rusqlite::Error),
    #[error("fájl: {0}")]
    Fajl(#[from] std::io::Error),
    #[error("keretrendszer: {0}")]
    Keret(#[from] tauri::Error),
    #[error("segédprogram: {0}")]
    Seged(String),
}

pub type Eredmeny<T> = Result<T, Hiba>;
// #vege

// #resz atalakit
impl Hiba {
    /// Rövid, állandó kód: erre építhet a felület.
    pub fn kod(&self) -> &'static str {
        match self {
            Self::Ervenytelen(_) => "ervenytelen",
            Self::NincsIlyen(_) => "nincs-ilyen",
            _ => "belso",
        }
    }

    /// Amit a felhasználó láthat. A belső hiba részlete nem az.
    fn uzenet(&self) -> String {
        match self {
            Self::Ervenytelen(_) | Self::NincsIlyen(_) => {
                self.to_string()
            }
            _ => "Belső hiba történt, a részlet a naplóban van.".into(),
        }
    }
}

impl Serialize for Hiba {
    fn serialize<S: Serializer>(&self, s: S) -> Result<S::Ok, S::Error> {
        if self.kod() == "belso" {
            log::error!("{self}");
        }
        let mut ki = s.serialize_struct("Hiba", 2)?;
        ki.serialize_field("kod", self.kod())?;
        ki.serialize_field("uzenet", &self.uzenet())?;
        ki.end()
    }
}
// #vege

#[cfg(test)]
mod proba {
    use super::*;

    // #resz proba
    #[test]
    fn a_belso_reszlet_nem_jut_ki() {
        let h = Hiba::Fajl(std::io::Error::other("/Users/titok/a.db"));
        let j = serde_json::to_string(&h).expect("json");
        assert!(j.contains(r#""kod":"belso""#));
        assert!(!j.contains("titok"));
    }
    // #vege

    #[test]
    fn a_felhasznaloi_hiba_kijut() {
        let j = serde_json::to_value(Hiba::NincsIlyen(7)).expect("json");
        assert_eq!(j["kod"], "nincs-ilyen");
        assert_eq!(j["uzenet"], "Nincs 7 számú cédula.");
    }
}
