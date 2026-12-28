//! Szövegfájl feldarabolása cédulákra. Tiszta függvény, ablak nélkül.

use crate::adat::Vazlat;

// #resz darabol
/// `# ` kezdetű sor: új cédula címe. Az első cím előtti szöveg kimarad.
pub fn darabol(szoveg: &str) -> Vec<Vazlat> {
    let mut ki: Vec<Vazlat> = Vec::new();
    for sor in szoveg.lines() {
        if let Some(cim) = sor.strip_prefix("# ") {
            ki.push(Vazlat { cim: cim.into(), szoveg: String::new() });
        } else if let Some(utolso) = ki.last_mut() {
            utolso.szoveg.push_str(sor);
            utolso.szoveg.push('\n');
        }
    }
    for v in &mut ki {
        v.szoveg = v.szoveg.trim().to_owned();
    }
    ki
}
// #vege

#[cfg(test)]
mod proba {
    use super::*;

    #[test]
    fn cimenkent_egy_cedula() {
        let mind = darabol("bevezető\n# Egy\nsor\n\nsor\n# Kettő\n");
        assert_eq!(mind.len(), 2);
        assert_eq!(mind[0].szoveg, "sor\n\nsor");
        assert_eq!(
            (mind[1].cim.as_str(), mind[1].szoveg.as_str()),
            ("Kettő", "")
        );
    }
}
