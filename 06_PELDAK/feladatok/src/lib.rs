//! A harminckettedik fejezet feladatainak megoldásai.

use std::collections::HashMap;
use std::sync::mpsc::{Receiver, Sender, channel};

use rusqlite::Connection;

// #resz verzio
/// Ha az adatbázis újabb, mint a program, nem nyúlunk hozzá.
pub fn lepcso(db: &Connection, ismert: u32) -> Result<u32, String> {
    let hol: u32 = db
        .pragma_query_value(None, "user_version", |s| s.get(0))
        .map_err(|h| h.to_string())?;
    if hol > ismert {
        return Err(format!(
            "Ezt az adatbázist a program újabb változata készítette \
             ({hol}. lépcső, ez a változat {ismert}-ig ismeri). \
             Frissítsd a programot."
        ));
    }
    Ok(hol)
}
// #vege

// #resz fajlnev
/// Szűk készlet, és a Windows foglalt nevei kizárva.
pub fn jo_fajlnev(nev: &str) -> bool {
    let Some(to) = nev.strip_suffix(".txt") else {
        return false;
    };
    let jo = |c: char| {
        c.is_ascii_lowercase() || c.is_ascii_digit() || "-_".contains(c)
    };
    let kapu =
        to.len() == 4 && (to.starts_with("com") || to.starts_with("lpt"));
    let foglalt = kapu || ["con", "prn", "aux", "nul"].contains(&to);
    (1..=60).contains(&to.len()) && to.chars().all(jo) && !foglalt
}
// #vege

// #resz parosit
/// A segéd nem biztos, hogy sorrendben felel: a sorszám párosít.
#[derive(Default)]
pub struct Varolista {
    kovetkezo: u64,
    varok: HashMap<u64, Sender<String>>,
}

impl Varolista {
    /// Új kérdés: a sorszám a kérdés mellé megy, a másik fele vár.
    pub fn kerdes(&mut self) -> (u64, Receiver<String>) {
        self.kovetkezo += 1;
        let (ad, vesz) = channel();
        self.varok.insert(self.kovetkezo, ad);
        (self.kovetkezo, vesz)
    }

    /// Válasz jött. Ismeretlen vagy lejárt sorszámra `false`.
    pub fn valasz(&mut self, sorszam: u64, szoveg: String) -> bool {
        self.varok
            .remove(&sorszam)
            .is_some_and(|ad| ad.send(szoveg).is_ok())
    }

    /// A segéd kilépett: mindenki, aki vár, hibát kap.
    pub fn vege(&mut self) {
        self.varok.clear();
    }
}
// #vege

// #resz fokozat
/// Melyik gép kapja meg az első körben? Egy gép mindig ugyanazt a
/// választ kapja, de minden kiadásnál más gépek kezdenek.
pub fn elso_korben(gep: &str, verzio: &str, szazalek: u64) -> bool {
    let kivonat = gep
        .bytes()
        .chain(verzio.bytes())
        .fold(0xcbf2_9ce4_8422_2325_u64, |h, b| {
            (h ^ u64::from(b)).wrapping_mul(0x0100_0000_01b3)
        });
    kivonat % 100 < szazalek
}
// #vege

#[cfg(test)]
mod proba {
    use super::*;

    #[test]
    fn ujabb_adatbazis() {
        let db = Connection::open_in_memory().expect("db");
        db.pragma_update(None, "user_version", 3).expect("lépcső");
        assert_eq!(lepcso(&db, 3), Ok(3));
        assert_eq!(lepcso(&db, 4), Ok(3));
        let hiba = lepcso(&db, 2).expect_err("újabb");
        assert!(hiba.contains("3. lépcső"), "{hiba}");
        println!("{hiba}");
    }

    #[test]
    fn fajlnevek() {
        for jo in ["bevasarlas.txt", "2026-12.txt", "com.txt", "a_b.txt"]
        {
            assert!(jo_fajlnev(jo), "{jo}");
        }
        for rossz in [
            "",
            ".txt",
            "../titok.txt",
            "a/b.txt",
            "a\\b.txt",
            "con.txt",
            "lpt1.txt",
            "Lista.txt",
            "tűző.txt",
            "a.exe",
            "a.txt.exe",
            "a b.txt",
            "a\0.txt",
        ] {
            assert!(!jo_fajlnev(rossz), "{rossz:?}");
        }
        assert!(!jo_fajlnev(&format!("{}.txt", "a".repeat(61))));
    }

    #[test]
    fn felcserelt_valaszok() {
        let mut v = Varolista::default();
        let (egy, elso) = v.kerdes();
        let (ket, masodik) = v.kerdes();
        assert!(v.valasz(ket, "b".into()));
        assert!(v.valasz(egy, "a".into()));
        assert!(!v.valasz(egy, "még egyszer".into()));
        assert_eq!(elso.recv().as_deref(), Ok("a"));
        assert_eq!(masodik.recv().as_deref(), Ok("b"));

        let (_, varakozo) = v.kerdes();
        v.vege();
        assert!(varakozo.recv().is_err(), "nem vár örökké");
    }

    #[test]
    fn tizedannyi_gep() {
        let db = |verzio: &str| {
            (0..10_000)
                .filter(|i| elso_korben(&format!("gep-{i}"), verzio, 10))
                .count()
        };
        for verzio in ["1.1.0", "1.2.0", "2.0.0"] {
            let n = db(verzio);
            println!("{verzio}: {n}");
            assert!((900..1100).contains(&n), "{verzio}: {n}");
        }
        assert!(elso_korben("gep-1", "1.1.0", 100));
        assert!(!elso_korben("gep-1", "1.1.0", 0));
    }
}
