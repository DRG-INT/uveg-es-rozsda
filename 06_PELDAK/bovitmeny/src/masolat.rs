//! A másolás maga. Nem tud arról, hogy Tauri hívja.

use std::fs;
use std::io;
use std::path::PathBuf;
use std::time::{SystemTime, UNIX_EPOCH};

use serde::{Serialize, Serializer};

use crate::Beallitas;

// #resz hiba
#[derive(Debug, thiserror::Error)]
pub enum Hiba {
    #[error("ehhez a fájlhoz nincs engedély: {0}")]
    Tiltott(String),
    #[error("a másolat nem készült el: {0}")]
    Fajl(#[from] io::Error),
}

impl Serialize for Hiba {
    fn serialize<S: Serializer>(&self, s: S) -> Result<S::Ok, S::Error> {
        s.collect_str(self)
    }
}
// #vege

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Masolat {
    pub nev: String,
    pub bajt: u64,
}

pub struct Mentes {
    mappa: PathBuf,
    beallitas: Beallitas,
}

// #resz keszit
impl Mentes {
    pub fn uj(mappa: PathBuf, beallitas: Beallitas) -> Self {
        Self { mappa, beallitas }
    }

    pub fn keszit(&self, fajl: &str) -> Result<Masolat, Hiba> {
        let forras = self.mappa.join(fajl);
        let meret = fs::metadata(&forras)?.len();
        let most = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .map_or(0, |t| t.as_millis());
        let nev = format!("{fajl}.{most}.mentes");
        fs::copy(&forras, self.mappa.join(&nev))?;
        self.ritkit(fajl)?;
        Ok(Masolat { nev, bajt: meret })
    }

    /// A legfrissebb van elöl: a névben az idő ugyanolyan hosszú.
    pub fn lista(&self, fajl: &str) -> Result<Vec<Masolat>, Hiba> {
        let eleje = format!("{fajl}.");
        let mut ki = Vec::new();
        for elem in fs::read_dir(&self.mappa)? {
            let elem = elem?;
            let nev = elem.file_name().to_string_lossy().into_owned();
            if nev.starts_with(&eleje) && nev.ends_with(".mentes") {
                ki.push(Masolat { nev, bajt: elem.metadata()?.len() });
            }
        }
        ki.sort_by(|a, b| b.nev.cmp(&a.nev));
        Ok(ki)
    }

    fn ritkit(&self, fajl: &str) -> Result<(), Hiba> {
        for regi in self.lista(fajl)?.iter().skip(self.beallitas.megtart)
        {
            fs::remove_file(self.mappa.join(&regi.nev))?;
        }
        Ok(())
    }
}
// #vege

impl Mentes {
    pub(crate) fn kilepeskor(&self) {
        if let Some(fajl) = &self.beallitas.kilepeskor
            && let Err(hiba) = self.keszit(fajl)
        {
            eprintln!("mentes: {hiba}");
        }
    }
}
