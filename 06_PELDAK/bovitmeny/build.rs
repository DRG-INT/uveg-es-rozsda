const PARANCSOK: &[&str] = &["keszit", "lista"];

fn main() {
    tauri_plugin::Builder::new(PARANCSOK).build();
}
