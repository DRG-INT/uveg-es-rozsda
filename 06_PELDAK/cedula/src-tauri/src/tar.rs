//! A cédulák tára: SQLite, a mag oldalán. A felület SQL-t nem lát.

use std::path::Path;
use std::time::{SystemTime, UNIX_EPOCH};

use rusqlite::{Connection, OptionalExtension, Row, params};

use crate::adat::{Cedula, Vazlat, cimkek};
use crate::hiba::{Eredmeny, Hiba};

// #resz lepcsok
/// Az adatbázis lépcsői. Kiadott lépcsőt nem írunk át, csak újat adunk.
const LEPCSOK: &[&str] = &[
    "CREATE TABLE cedula (
        id        INTEGER PRIMARY KEY,
        cim       TEXT    NOT NULL CHECK (length(cim) BETWEEN 1 AND 120),
        szoveg    TEXT    NOT NULL DEFAULT '',
        modositva INTEGER NOT NULL
    ) STRICT;",
    "CREATE VIRTUAL TABLE kereso USING fts5(
        cim, szoveg, content = 'cedula', content_rowid = 'id',
        tokenize = 'unicode61 remove_diacritics 2'
    );
    CREATE TRIGGER cedula_be AFTER INSERT ON cedula BEGIN
        INSERT INTO kereso(rowid, cim, szoveg)
        VALUES (new.id, new.cim, new.szoveg);
    END;
    CREATE TRIGGER cedula_ki AFTER DELETE ON cedula BEGIN
        INSERT INTO kereso(kereso, rowid, cim, szoveg)
        VALUES ('delete', old.id, old.cim, old.szoveg);
    END;
    CREATE TRIGGER cedula_at AFTER UPDATE ON cedula BEGIN
        INSERT INTO kereso(kereso, rowid, cim, szoveg)
        VALUES ('delete', old.id, old.cim, old.szoveg);
        INSERT INTO kereso(rowid, cim, szoveg)
        VALUES (new.id, new.cim, new.szoveg);
    END;",
    // mérés után: százezer cédulánál a lista 97 ms-ról 1 alá ment
    "CREATE INDEX cedula_ido ON cedula (modositva DESC, id DESC);",
];
// #vege

pub struct Tar {
    db: Connection,
}

fn most() -> i64 {
    let ota = SystemTime::now().duration_since(UNIX_EPOCH);
    ota.map_or(0, |t| i64::try_from(t.as_millis()).unwrap_or(i64::MAX))
}

fn sorbol(sor: &Row<'_>) -> rusqlite::Result<Cedula> {
    let szoveg: String = sor.get("szoveg")?;
    Ok(Cedula {
        id: sor.get("id")?,
        cim: sor.get("cim")?,
        cimkek: cimkek(&szoveg),
        szoveg,
        modositva: sor.get("modositva")?,
    })
}

// #resz kereses
/// A beírt szavakból keresőkifejezés: minden szó idézőjelben, a végén
/// csillaggal. Így a beírt írásjel nem válik lekérdezéssé.
fn kifejezes(keresett: &str) -> String {
    let szavak = keresett.split_whitespace();
    let reszek: Vec<String> = szavak
        .map(|sz| format!("\"{}\"*", sz.replace('"', "\"\"")))
        .collect();
    reszek.join(" ")
}
// #vege

impl Tar {
    // #resz megnyit
    pub fn megnyit(ut: &Path) -> Eredmeny<Self> {
        if let Some(mappa) = ut.parent() {
            std::fs::create_dir_all(mappa)?;
        }
        let db = Connection::open(ut)?;
        db.pragma_update(None, "journal_mode", "wal")?;
        Self::elokeszit(db)
    }

    fn elokeszit(mut db: Connection) -> Eredmeny<Self> {
        let hol: u32 =
            db.pragma_query_value(None, "user_version", |s| s.get(0))?;
        for (szam, lepcso) in (1..).zip(LEPCSOK) {
            if szam > hol {
                let csomag = db.transaction()?;
                csomag.execute_batch(lepcso)?;
                csomag.pragma_update(None, "user_version", szam)?;
                csomag.commit()?;
            }
        }
        Ok(Self { db })
    }
    // #vege

    /// Próbához: a memóriában él, a végén eltűnik.
    #[cfg(test)]
    pub fn memoriaban() -> Eredmeny<Self> {
        Self::elokeszit(Connection::open_in_memory()?)
    }

    // #resz letrehoz
    pub fn letrehoz(&mut self, v: &Vazlat) -> Eredmeny<Cedula> {
        self.db.execute(
            "INSERT INTO cedula (cim, szoveg, modositva)
             VALUES (?1, ?2, ?3)",
            params![v.cim, v.szoveg, most()],
        )?;
        self.egy(self.db.last_insert_rowid())
    }
    // #vege

    fn egy(&self, id: i64) -> Eredmeny<Cedula> {
        self.db
            .query_row("SELECT * FROM cedula WHERE id = ?1", [id], sorbol)
            .optional()?
            .ok_or(Hiba::NincsIlyen(id))
    }

    // #resz lista
    pub fn lista(&self, keresett: &str) -> Eredmeny<Vec<Cedula>> {
        let kif = kifejezes(keresett);
        let sql = if kif.is_empty() {
            "SELECT * FROM cedula WHERE ?1 = ''
             ORDER BY modositva DESC, id DESC LIMIT 500"
        } else {
            "SELECT c.* FROM kereso k JOIN cedula c ON c.id = k.rowid
             WHERE kereso MATCH ?1 ORDER BY k.rank LIMIT 500"
        };
        let mut kerdes = self.db.prepare_cached(sql)?;
        let sorok = kerdes.query_map([kif], sorbol)?;
        Ok(sorok.collect::<Result<_, _>>()?)
    }
    // #vege

    pub fn modosit(&mut self, id: i64, v: &Vazlat) -> Eredmeny<Cedula> {
        let n = self.db.execute(
            "UPDATE cedula SET cim = ?2, szoveg = ?3, modositva = ?4
             WHERE id = ?1",
            params![id, v.cim, v.szoveg, most()],
        )?;
        if n == 0 {
            return Err(Hiba::NincsIlyen(id));
        }
        self.egy(id)
    }

    pub fn torol(&mut self, id: i64) -> Eredmeny<()> {
        let n =
            self.db.execute("DELETE FROM cedula WHERE id = ?1", [id])?;
        if n == 0 { Err(Hiba::NincsIlyen(id)) } else { Ok(()) }
    }

    // #resz sokat
    /// Egész köteg egyetlen tranzakcióban: vagy mind bekerül, vagy egy sem.
    pub fn sokat(&mut self, kotegek: &[Vazlat]) -> Eredmeny<usize> {
        let csomag = self.db.transaction()?;
        {
            let mut be = csomag.prepare_cached(
                "INSERT INTO cedula (cim, szoveg, modositva)
                 VALUES (?1, ?2, ?3)",
            )?;
            for v in kotegek {
                be.execute(params![v.cim, v.szoveg, most()])?;
            }
        }
        csomag.commit()?;
        Ok(kotegek.len())
    }
    // #vege
}

#[cfg(test)]
mod proba {
    use super::*;

    fn v(cim: &str, szoveg: &str) -> Vazlat {
        Vazlat { cim: cim.into(), szoveg: szoveg.into() }
    }

    fn cimek(tar: &Tar, keresett: &str) -> Vec<String> {
        let mind = tar.lista(keresett).expect("lista");
        mind.into_iter().map(|c| c.cim).collect()
    }

    // #resz proba
    #[test]
    fn ekezet_nelkul_is_megtalalja() {
        let mut tar = Tar::memoriaban().expect("tár");
        tar.letrehoz(&v("Tűzőgép", "kapocs #iroda")).expect("be");
        tar.letrehoz(&v("Olló", "a fiókban")).expect("be");
        assert_eq!(cimek(&tar, "tuzo"), ["Tűzőgép"]);
        assert_eq!(cimek(&tar, "FIÓK"), ["Olló"]);
        assert_eq!(cimek(&tar, "").len(), 2);
    }

    #[test]
    fn a_keresomezo_nem_lekerdezes() {
        let mut tar = Tar::memoriaban().expect("tár");
        tar.letrehoz(&v("a", "b")).expect("be");
        for x in ["\"", "a OR b", "cim:a", "*", "a\" OR \"b", "'; --"] {
            assert!(tar.lista(x).is_ok(), "{x}");
        }
        assert_eq!(cimek(&tar, "a OR b").len(), 0);
    }
    // #vege

    #[test]
    fn atiras_es_torles_a_keresoben_is_latszik() {
        let mut tar = Tar::memoriaban().expect("tár");
        let c = tar.letrehoz(&v("Alma", "piros")).expect("be");
        tar.modosit(c.id, &v("Körte", "sárga #gyümölcs")).expect("át");
        assert!(cimek(&tar, "alma").is_empty());
        let mind = tar.lista("sarga").expect("lista");
        assert_eq!(mind[0].cimkek, ["gyümölcs"]);
        tar.torol(c.id).expect("ki");
        assert!(cimek(&tar, "korte").is_empty());
        assert!(matches!(tar.torol(c.id), Err(Hiba::NincsIlyen(_))));
    }

    #[test]
    fn a_lepcsok_egyszer_futnak() {
        let ut = std::env::temp_dir()
            .join(format!("cedula-proba-{}.db", std::process::id()));
        let _ = std::fs::remove_file(&ut);
        for _ in 0..2 {
            let mut tar = Tar::megnyit(&ut).expect("tár");
            tar.letrehoz(&v("x", "")).expect("be");
        }
        let tar = Tar::megnyit(&ut).expect("tár");
        assert_eq!(cimek(&tar, "").len(), 2);
        drop(tar);
        for veg in ["db", "db-wal", "db-shm"] {
            let _ = std::fs::remove_file(ut.with_extension(veg));
        }
    }
    /// Ennyi különböző cédula, hatvanszavas szöveggel.
    fn sokfele(mettol: usize, db: usize) -> Vec<Vazlat> {
        let szavak = ["híd", "kapu", "üveg", "rozsda", "ablak", "tűző"];
        let egy = |n: usize| {
            let szoveg: Vec<&str> = (0..60)
                .map(|i| szavak[(n * 7 + i * i) % szavak.len()])
                .collect();
            v(&format!("{n}. cédula"), &szoveg.join(" "))
        };
        (mettol..mettol + db).map(egy).collect()
    }

    fn ido(nev: &str, munka: impl FnOnce()) {
        let mikor = std::time::Instant::now();
        munka();
        let ms = mikor.elapsed().as_secs_f64() * 1e3;
        println!("{nev}: {ms:.1} ms");
    }

    // #resz meres
    /// Mérés, nem próba: `cargo test --release meres -- --ignored`
    #[test]
    #[ignore = "mérés"]
    fn meres() {
        let mappa = std::env::temp_dir().join("cedula-meres");
        let _ = std::fs::remove_dir_all(&mappa);
        let mut tar = Tar::megnyit(&mappa.join("a.db")).expect("tár");

        let ezer = sokfele(1, 1000);
        ido("1000 egyenként", || {
            ezer.iter().for_each(|x| drop(tar.letrehoz(x)));
        });
        let ezer = sokfele(1001, 1000);
        ido("1000 egy tranzakcióban", || drop(tar.sokat(&ezer)));
        let sok = sokfele(2001, 98_000);
        ido("98 000 kötegenként", || {
            sok.chunks(200).for_each(|k| drop(tar.sokat(k)));
        });
        for mit in ["", "tuzo", "híd kap", "99999", "nincsilyen"] {
            ido(&format!("keresés: „{mit}”"), || {
                drop(tar.lista(mit))
            });
        }
        assert_eq!(tar.lista("99999").expect("lista").len(), 1);
        drop(tar);
        std::fs::remove_dir_all(mappa).expect("takarítás");
    }
    // #vege
}
