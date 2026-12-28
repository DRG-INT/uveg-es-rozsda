# Üveg és rozsda

Könyv a Tauri v2-ről. Írta: Lizicska Péter Pál. Minősítés: doktrína.

## Mit nyiss meg?

| fájl | mire való |
| --- | --- |
| `00_KESZ_KONYV/Tauri_v2_konyv.pdf` | olvasásra, borítóval és előzékekkel |
| `00_KESZ_KONYV/Tauri_v2_konyv.html` | egyetlen fájl, hálózat nélkül is működik, telefonon is |
| `00_KESZ_KONYV/Tauri_v2_konyv_nyomdai_belivek.pdf` | nyomdának, 3 mm kifutóval |
| `01_BORITO_ELOZEK/borito_puha.pdf`, `borito_kemenytablas.pdf` | borítóív, gerinccel |
| `01_BORITO_ELOZEK/elozek_elso.pdf`, `elozek_hatso.pdf` | előzékek |

A lap mérete 170 × 240 mm. A gerinc vastagsága 115 grammos papírral számolva készült; más papírnál a nyomda adatával újra kell számolni.

## Mappák

- `02_ILLUSZTRACIOK`: a könyv rajzai, SVG-ben.
- `03_KEPEK_RENDEREK`: fényképek a szerzőjükkel és a licencükkel (`fotok/fotok.json`), számítógépes jelenetek, ablakképek a mintaprogramról.
- `04_FORRAS/szoveg`: a kézirat, fejezetenként egy fájl.
- `04_FORRAS/kod`: a tördelés, az ábrák, a borító és az ellenőrzés programjai.
- `05_KUTATAS`: a mérések naplói és az ábrák adatai. A kutatási jegyzetek és a letöltött lapok nem részei a nyilvános tárnak.
- `06_PELDAK`: a könyvben szereplő programok.

## A példaprogramok

| mappa | mi ez |
| --- | --- |
| `06_PELDAK/elso` | az első program a 4. fejezetből |
| `06_PELDAK/cedula` | a Cédula, a könyv jegyzetkezelője |
| `06_PELDAK/bovitmeny` | a saját bővítmény a 28. fejezetből |
| `06_PELDAK/feladatok` | a programozós feladatok megoldása, próbákkal |
| `06_PELDAK/probak`, `06_PELDAK/meres` | a mérések és a biztonsági próbák programjai |

A `meres/meret.sh` az érintetlen hivatalos sablont méri. Ez nincs a tárban, mert a Tauri emblémája is benne van. A `meres` mappában így készíthető el:

```sh
npm create tauri-app@latest cedula -- --template vanilla-ts --manager npm --identifier hu.pelda.cedula
mv cedula sablon && cd sablon && npm install
```

A Cédula futtatása (Rust 1.92 vagy újabb kell hozzá, és Node: 20.19, 22.13, 24 vagy újabb):

```sh
cd 06_PELDAK/cedula
npm ci
sh segedek.sh            # a mellékelt számláló program lefordítása
npm run tauri dev        # fejlesztés közben
npm test                 # a lap próbái
cd src-tauri && cargo test --locked   # a mag próbái
```

## A könyv újraépítése

```sh
cd 04_FORRAS/kod
python3 -m venv .venv && .venv/bin/pip install -r requirements.txt
.venv/bin/python epit.py          # minden
.venv/bin/python epit.py gyors    # az ábrák újrarajzolása nélkül
.venv/bin/python lint_szoveg.py   # helyesírás, források, jelölés
.venv/bin/python lint_kesz.py     # a kész PDF és HTML
.venv/bin/ruff check . && .venv/bin/ruff format --check .
```

A programrészleteket az építés a `06_PELDAK` forrásfájljaiból emeli át, ezért a két mappa összetartozik.

## Licencek

A szöveg és a rajzok: © Lizicska Péter Pál, 2026. A programrészletek az MIT-licenc feltételeivel használhatók. A fényképek szerzője és licence az I függelékben áll. Betűk: Source Serif 4 (átalakított metszet, ezért más néven: Konyv Serif) és Recursive, SIL Open Font License; a licenc szövege a `04_FORRAS/betuk/eredeti` mappában van.

Az ábrákhoz használt adatok (`05_KUTATAS/adat`): a csillagtérképé a Bright Star Catalogue 5. kiadása és a Hipparcos-katalógus (ESA, 1997), nyilvános kutatási adat; a bővítményeké a tauri-apps/plugins-workspace adatlapjai, MIT vagy Apache 2.0; a többi saját mérés.

A TAURI a The Tauri Programme within the Commons Conservancy bejegyzett védjegye. A könyv független kiadvány, a programot nem ők adták ki és nem ők hagyták jóvá.
