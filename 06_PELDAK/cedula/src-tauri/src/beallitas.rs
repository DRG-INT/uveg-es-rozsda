//! A program beállításai: kis JSON-fájl a rendszer kijelölte mappában.

use std::path::{Path, PathBuf};

use serde::{Deserialize, Serialize};

use crate::hiba::Eredmeny;

// #resz tipus
#[derive(
    Debug, Clone, Copy, Default, PartialEq, Eq, Serialize, Deserialize,
)]
#[serde(rename_all = "camelCase")]
pub enum Tema {
    #[default]
    Rendszer,
    Vilagos,
    Sotet,
}

impl Tema {
    /// Ugyanez a keretrendszer szavával; a `None` a rendszert követi.
    pub fn ablaknak(self) -> Option<tauri::Theme> {
        match self {
            Self::Rendszer => None,
            Self::Vilagos => Some(tauri::Theme::Light),
            Self::Sotet => Some(tauri::Theme::Dark),
        }
    }
}

#[derive(
    Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize,
)]
#[serde(rename_all = "camelCase", default)]
pub struct Beallitas {
    pub tema: Tema,
    pub torles_elott_kerdez: bool,
    /// Bezáráskor az ablak elrejtőzik, a program a tálcán tovább él.
    pub talcan_marad: bool,
}
// #vege

// #resz olvas
/// Hiányzó vagy sérült fájl esetén az alapértékek érvényesek.
pub fn olvas(ut: &Path) -> Beallitas {
    let Ok(szoveg) = std::fs::read_to_string(ut) else {
        return Beallitas::default();
    };
    serde_json::from_str(&szoveg).unwrap_or_else(|h| {
        log::warn!("sérült beállítófájl: {h}");
        Beallitas::default()
    })
}

/// Előbb melléír, aztán átnevez: félbeszakadt írás nem rontja el a régit.
pub fn ir(ut: &Path, b: &Beallitas) -> Eredmeny<()> {
    if let Some(mappa) = ut.parent() {
        std::fs::create_dir_all(mappa)?;
    }
    let uj: PathBuf = ut.with_extension("uj");
    let szoveg =
        serde_json::to_vec_pretty(b).map_err(std::io::Error::other)?;
    std::fs::write(&uj, szoveg)?;
    std::fs::rename(&uj, ut)?;
    Ok(())
}
// #vege

#[cfg(test)]
mod proba {
    use super::*;

    #[test]
    fn oda_es_vissza() {
        let mappa = std::env::temp_dir()
            .join(format!("cedula-beall-{}", std::process::id()));
        let ut = mappa.join("beallitas.json");
        assert_eq!(olvas(&ut), Beallitas::default());
        let b = Beallitas {
            tema: Tema::Sotet,
            torles_elott_kerdez: true,
            ..Beallitas::default()
        };
        ir(&ut, &b).expect("írás");
        assert_eq!(olvas(&ut), b);
        std::fs::write(&ut, "{ez nem json").expect("rontás");
        assert_eq!(olvas(&ut), Beallitas::default());
        let _ = std::fs::remove_dir_all(mappa);
    }
}
