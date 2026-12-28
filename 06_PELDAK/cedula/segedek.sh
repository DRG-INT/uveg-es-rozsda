#!/bin/sh
# A segédprogram fordítása, és a célgép nevével ellátott másolat.
# A Tauri csomagolója ezt a nevet keresi: szamlalo-<cél>[.exe]
set -eu
cd "$(dirname "$0")"
cel="${1:-$(rustc --print host-tuple)}"
veg=""
case "$cel" in *windows*) veg=".exe" ;; esac
cargo build --release --manifest-path szamlalo/Cargo.toml --target "$cel"
hova="src-tauri/binaries/szamlalo-$cel$veg"
mkdir -p src-tauri/binaries
cp "${CARGO_TARGET_DIR:-szamlalo/target}/$cel/release/szamlalo$veg" "$hova"
echo "$hova"
