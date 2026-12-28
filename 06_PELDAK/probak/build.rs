fn main() {
    let kapu = tauri_build::AppManifest::new().commands(&[
        "alfa",
        "beta",
        "allapotos",
    ]);
    tauri_build::try_build(
        tauri_build::Attributes::new().app_manifest(kapu),
    )
    .expect("hibás jogosultság");
}
