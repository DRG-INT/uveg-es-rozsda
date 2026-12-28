/// Amit a felület hívhat. Ha itt van a neve, csak joggal hívható.
const PARANCSOK: &[&str] = &[
    "cedula_lista",
    "cedula_letrehoz",
    "cedula_modosit",
    "cedula_torol",
    "cedula_behoz",
    "cedula_szoszam",
    "cedula_varakozo",
    "beallitas_olvas",
    "beallitas_ir",
];

fn main() {
    let kapu = tauri_build::AppManifest::new().commands(PARANCSOK);
    let jellemzok = tauri_build::Attributes::new().app_manifest(kapu);
    tauri_build::try_build(jellemzok)
        .expect("hibás beállítás vagy jogosultság");
}
