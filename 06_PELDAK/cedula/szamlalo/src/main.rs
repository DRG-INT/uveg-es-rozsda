//! Szövegszámláló segédprogram: soronként egy JSON be, egy JSON ki.

use std::io::{self, BufRead, Write};

use serde_json::{Value, json};

fn szamol(szoveg: &str) -> Value {
    let mondat = szoveg
        .split(['.', '!', '?'])
        .filter(|m| m.chars().any(char::is_alphanumeric))
        .count();
    json!({
        "szo": szoveg.split_whitespace().count(),
        "jel": szoveg.chars().count(),
        "mondat": mondat,
    })
}

fn main() -> io::Result<()> {
    let mut ki = io::stdout().lock();
    for sor in io::stdin().lock().lines() {
        let valasz = match serde_json::from_str::<Value>(&sor?) {
            Ok(v) => szamol(v["szoveg"].as_str().unwrap_or_default()),
            Err(h) => json!({ "hiba": h.to_string() }),
        };
        writeln!(ki, "{valasz}")?;
        ki.flush()?;
    }
    Ok(())
}

#[cfg(test)]
mod proba {
    use super::*;

    #[test]
    fn ekezetes_szoveg() {
        let v = szamol("Árvíztűrő tükörfúrógép. Jó!");
        assert_eq!(v, json!({ "szo": 3, "jel": 27, "mondat": 2 }));
    }
}
