#!/bin/sh
# Próbakulcsok és aláírt próbacsomagok a frissítő teszteléséhez.
# A titkos kulcsok a végén eltűnnek: a próbának csak a nyilvános kell.
set -eu
tauri=${1:?a tauri parancs útvonala}
ide=$(cd "$(dirname "$0")" && pwd)/alairt
ideiglenes=$(mktemp -d)
trap 'rm -r "${ideiglenes:?}"' EXIT

for k in sajat idegen; do
  "$tauri" signer generate --ci -p '' -w "$ideiglenes/$k" >/dev/null
done
cp "$ideiglenes/sajat.pub" "$ide/sajat.pub"

alair() { # csomag, kulcs, a .sig neve, kapcsolók
  csomag=$1 kulcs=$2 ki=$3
  shift 3
  "$tauri" signer sign -f "$ideiglenes/$kulcs" -p '' "$@" \
    "$ide/$csomag" >/dev/null
  mv "$ide/$csomag.sig" "$ide/$ki"
}
printf 'a program 1.0.0 csomagja, benne egy ismert hibával\n' \
  >"$ide/regi.csomag"
printf 'a program 1.1.0 csomagja, a hiba javítva\n' >"$ide/uj.csomag"
alair uj.csomag sajat uj.sig --app-version 1.1.0
alair regi.csomag sajat regi.sig --app-version 1.0.0
alair regi.csomag sajat regi_verzio_nelkul.sig
alair uj.csomag idegen uj_idegen_kulccsal.sig --app-version 1.1.0
