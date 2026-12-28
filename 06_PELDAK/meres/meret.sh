#!/bin/zsh
# A generált sablon lefordítása különböző beállításokkal: méret, idő, a munkamappa mérete.
# Minden változat üres munkamappából indul, és a mérés végén a mappa törlődik.
set -u
cd "$(dirname "$0")/sablon" || exit 1
export CARGO_TARGET_DIR="$PWD/../../target-meret" CARGO_INCREMENTAL=0 CI=true
KI="$PWD/../../../05_KUTATAS/adat/m1_meret.tsv"
[ -f "$KI" ] || printf 'valtozat\tbajt\tmasodperc\tmunkamappa_kb\n' > "$KI"
ALAP='profile.release'
meres() {
  local nev="$1" conf="$2"; shift 2
  grep -q "^$nev	" "$KI" && return
  rm -rf "$CARGO_TARGET_DIR"
  local a=() x
  for x in "$@"; do a+=(--config "$ALAP.$x"); done
  local t0=$EPOCHREALTIME
  nice -n 5 npx tauri build --no-bundle --ci -c "$conf" -- -j6 "${a[@]}" > "$PWD/../naplo_$nev.txt" 2>&1 || { echo "HIBA $nev"; tail -5 "$PWD/../naplo_$nev.txt"; return; }
  local t1=$EPOCHREALTIME
  printf '%s\t%s\t%.1f\t%s\n' "$nev" "$(stat -f %z "$CARGO_TARGET_DIR/release/cedula")" "$((t1 - t0))" "$(du -sk "$CARGO_TARGET_DIR" | cut -f1)" | tee -a "$KI"
  cp "$CARGO_TARGET_DIR/release/cedula" "$PWD/../bin_$nev"
  rm -rf "$CARGO_TARGET_DIR"
}
zmodload zsh/datetime
N='{}'
U='{"build":{"removeUnusedCommands":true}}'
KEZDO=('codegen-units=16' 'lto=false' 'opt-level=3' 'panic="unwind"' 'strip="none"')
meres cargo_alap "$N" $KEZDO
meres strip "$N" 'codegen-units=16' 'lto=false' 'opt-level=3' 'panic="unwind"' 'strip=true'
meres lto_cgu1 "$N" 'codegen-units=1' 'lto=true' 'opt-level=3' 'panic="unwind"' 'strip=true'
meres sablon "$N" 'codegen-units=1' 'lto=true' 'opt-level=3' 'panic="abort"' 'strip=true'
meres opt_s "$N" 'codegen-units=1' 'lto=true' 'opt-level="s"' 'panic="abort"' 'strip=true'
meres opt_z "$N" 'codegen-units=1' 'lto=true' 'opt-level="z"' 'panic="abort"' 'strip=true'
meres opt_s_torolt "$U" 'codegen-units=1' 'lto=true' 'opt-level="s"' 'panic="abort"' 'strip=true'
