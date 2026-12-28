/// Köszönés; az üres név hiba.
#[tauri::command]
fn koszon(nev: &str) -> Result<String, String> {
    let nev = nev.trim();
    if nev.is_empty() {
        return Err("A név üres.".into());
    }
    Ok(format!("Szervusz, {nev}! Ezt a Rust írta."))
}

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .invoke_handler(tauri::generate_handler![koszon])
        .run(tauri::generate_context!())
        .expect("a program nem indult el");
}
