// Kiadásban ne nyíljon külön konzolablak Windowson.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() {
    cedula_lib::run();
}
