//! Amit a felület hívhat. Itt csak átvétel, ellenőrzés és továbbadás van.

use std::path::PathBuf;
use std::sync::{Mutex, MutexGuard, PoisonError, RwLock};

use serde::Serialize;
use tauri::ipc::Channel;
use tauri::{AppHandle, Emitter, Manager, Runtime, State};
use tauri_plugin_dialog::{DialogExt, MessageDialogButtons};

use crate::adat::{Cedula, Vazlat};
use crate::beallitas::{self, Beallitas};
use crate::behozatal::darabol;
use crate::hiba::{Eredmeny, Hiba};
use crate::seged::{self, Szamlalas};
use crate::tar::Tar;

// #resz allapot
/// A mag állapota. A `manage` adja oda a keretrendszernek.
pub struct Allapot {
    pub tar: Mutex<Tar>,
    pub beallitas: RwLock<Beallitas>,
    pub beallitas_ut: PathBuf,
    /// Hivatkozásból érkezett vázlat, amíg a felület el nem kéri.
    pub varakozo: Mutex<Option<Vazlat>>,
}

impl Allapot {
    pub fn uj(tar: Tar, beallitas_ut: PathBuf) -> Self {
        Self {
            tar: Mutex::new(tar),
            beallitas: RwLock::new(beallitas::olvas(&beallitas_ut)),
            beallitas_ut,
            varakozo: Mutex::new(None),
        }
    }

    /// A pillanatnyi beállítások másolata; a zár azonnal elenged.
    pub fn beallitva(&self) -> Beallitas {
        let b = self.beallitas.read();
        b.unwrap_or_else(PoisonError::into_inner).clone()
    }
}

/// Zárolás. Ha egy másik szál közben összeomlott, az adat attól még jó:
/// a tár minden írása tranzakció.
pub fn zar<T>(m: &Mutex<T>) -> MutexGuard<'_, T> {
    m.lock().unwrap_or_else(PoisonError::into_inner)
}
// #vege

// #resz esemeny
pub const VALTOZOTT: &str = "cedula-valtozott";

/// Az esemény rakománya: mi történt, és melyik cédulával.
#[derive(Clone, Serialize)]
pub struct Valtozas {
    pub mi: &'static str,
    pub id: Option<i64>,
}

fn szol<R: Runtime>(
    app: &AppHandle<R>,
    mi: &'static str,
    id: Option<i64>,
) -> Eredmeny<()> {
    Ok(app.emit(VALTOZOTT, Valtozas { mi, id })?)
}
// #vege

// #resz lista
#[tauri::command]
pub async fn cedula_lista(
    allapot: State<'_, Allapot>,
    keresett: String,
) -> Eredmeny<Vec<Cedula>> {
    zar(&allapot.tar).lista(&keresett)
}
// #vege

// #resz letrehoz
#[tauri::command]
pub async fn cedula_letrehoz<R: Runtime>(
    app: AppHandle<R>,
    allapot: State<'_, Allapot>,
    vazlat: Vazlat,
) -> Eredmeny<Cedula> {
    let vazlat = vazlat.ellenoriz()?;
    let c = zar(&allapot.tar).letrehoz(&vazlat)?;
    szol(&app, "letrejott", Some(c.id))?;
    Ok(c)
}
// #vege

#[tauri::command]
pub async fn cedula_modosit<R: Runtime>(
    app: AppHandle<R>,
    allapot: State<'_, Allapot>,
    id: i64,
    vazlat: Vazlat,
) -> Eredmeny<Cedula> {
    let c = zar(&allapot.tar).modosit(id, &vazlat.ellenoriz()?)?;
    szol(&app, "atirt", Some(c.id))?;
    Ok(c)
}

// #resz torol
/// Igaz, ha a cédula tényleg eltűnt; hamis, ha a kérdésre nem volt a válasz.
#[tauri::command]
pub async fn cedula_torol<R: Runtime>(
    app: AppHandle<R>,
    allapot: State<'_, Allapot>,
    id: i64,
) -> Eredmeny<bool> {
    let kerdez = allapot.beallitva().torles_elott_kerdez;
    if kerdez && !biztos(app.clone()).await? {
        return Ok(false);
    }
    zar(&allapot.tar).torol(id)?;
    szol(&app, "torolt", Some(id))?;
    Ok(true)
}

async fn biztos<R: Runtime>(app: AppHandle<R>) -> Eredmeny<bool> {
    let gombok = MessageDialogButtons::OkCancelCustom(
        "Törlés".into(),
        "Mégse".into(),
    );
    let kerdes = app
        .dialog()
        .message("A cédula végleg eltűnik.")
        .title("Törlöd?")
        .buttons(gombok);
    let varakozas = tauri::async_runtime::spawn_blocking(move || {
        kerdes.blocking_show()
    });
    Ok(varakozas.await?)
}
// #vege

// #resz haladas
/// A behozás üzenetei. A `fajta` mező mondja meg, melyik érkezett.
#[derive(Clone, Debug, PartialEq, Eq, Serialize)]
#[serde(tag = "fajta", rename_all = "camelCase")]
pub enum Haladas {
    Indul { osszes: usize },
    Halad { kesz: usize },
    Vege { bekerult: usize, kimaradt: usize },
}
// #vege

// #resz betolt
const KOTEG: usize = 200;

/// A darabolt szöveg betöltése kötegenként; minden köteg után jelez.
pub fn betolt(
    tar: &Mutex<Tar>,
    szoveg: &str,
    jelez: impl Fn(Haladas),
) -> Eredmeny<()> {
    let mind = darabol(szoveg);
    let osszes = mind.len();
    jelez(Haladas::Indul { osszes });
    let jok: Vec<Vazlat> =
        mind.into_iter().filter_map(|v| v.ellenoriz().ok()).collect();
    let mut kesz = 0;
    for koteg in jok.chunks(KOTEG) {
        // a zár csak egy kötegig él: közben a lista is szóhoz jut
        kesz += zar(tar).sokat(koteg)?;
        jelez(Haladas::Halad { kesz });
    }
    jelez(Haladas::Vege { bekerult: kesz, kimaradt: osszes - kesz });
    Ok(())
}
// #vege

// #resz behoz
const FAJL_MAX: u64 = 20 * 1024 * 1024;

#[tauri::command]
pub async fn cedula_behoz<R: Runtime>(
    app: AppHandle<R>,
    haladas: Channel<Haladas>,
) -> Eredmeny<()> {
    let munka = tauri::async_runtime::spawn_blocking(move || {
        let ablak = app.dialog().file().set_title("Cédulák behozása");
        let valasztott = ablak
            .add_filter("Szöveg", &["txt", "md"])
            .blocking_pick_file();
        let Some(fajl) = valasztott else { return Ok(()) };
        let ut = fajl
            .into_path()
            .map_err(|_| Hiba::Ervenytelen("Ez nem fájl.".into()))?;
        if std::fs::metadata(&ut)?.len() > FAJL_MAX {
            return Err(Hiba::Ervenytelen("Túl nagy fájl.".into()));
        }
        let szoveg = std::fs::read_to_string(ut)?;
        betolt(&app.state::<Allapot>().tar, &szoveg, |h| {
            // a csatorna zárva, ha az ablak közben becsukódott
            let _ = haladas.send(h);
        })?;
        szol(&app, "behozott", None)
    });
    munka.await?
}
// #vege

#[tauri::command]
pub async fn cedula_szoszam<R: Runtime>(
    app: AppHandle<R>,
    szoveg: String,
) -> Eredmeny<Szamlalas> {
    seged::szamol(&app, &szoveg).await
}

// #resz varakozo
/// A hivatkozásból érkezett vázlat átvétele. Másodszor már üres.
#[tauri::command]
pub async fn cedula_varakozo(
    allapot: State<'_, Allapot>,
) -> Eredmeny<Option<Vazlat>> {
    Ok(zar(&allapot.varakozo).take())
}
// #vege

#[tauri::command]
pub async fn beallitas_olvas(
    allapot: State<'_, Allapot>,
) -> Eredmeny<Beallitas> {
    Ok(allapot.beallitva())
}

// #resz beallitas
#[tauri::command]
pub async fn beallitas_ir<R: Runtime>(
    app: AppHandle<R>,
    allapot: State<'_, Allapot>,
    uj: Beallitas,
) -> Eredmeny<()> {
    beallitas::ir(&allapot.beallitas_ut, &uj)?;
    app.set_theme(uj.tema.ablaknak());
    let mut hely =
        allapot.beallitas.write().unwrap_or_else(PoisonError::into_inner);
    *hely = uj.clone();
    drop(hely);
    app.emit("beallitas-valtozott", uj)?;
    Ok(())
}
// #vege
