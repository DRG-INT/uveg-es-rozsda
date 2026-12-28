#!/bin/sh
# Négy eset, mindegyik háromszor: saját protokoll és helyi kiszolgáló, fejléccel és nélküle.
set -eu
cd "$(dirname "$0")"
ideiglenes=$(mktemp -d)
kapu=${1:-48125}
clang -fobjc-arc -framework Cocoa -framework WebKit \
  kozos_memoria.m -o "$ideiglenes/kozos_memoria"
python3 -I kiszolgalo.py "$kapu" &
kiszolgalo=$!
trap 'kill "$kiszolgalo"; rm -r "${ideiglenes:?}"' EXIT
sleep 1
for _ in 1 2 3; do
  for f in 0 1; do
    "$ideiglenes/kozos_memoria" lap.html "$f" || true
    "$ideiglenes/kozos_memoria" lap.html "$f" "http://localhost:$kapu/$f" || true
  done
done
