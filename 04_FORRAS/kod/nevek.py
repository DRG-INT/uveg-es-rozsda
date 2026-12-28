"""A név- és tárgymutató szócikkei: megjelenített alak = keresőminta; minta nélkül a szó maga."""

import re

_E = """Ablakcímke=\\b[Cc]ímk[eé]\\w* (?:a határ|azonosít)|ablakcímk|label
Ablaknyitás, lefagyás=ablaknyitás|nyitott ablak megáll
Adatbázis=[Aa]datbázis
Ad hoc aláírás=ad hoc
Alapjogok (default)=\\bdefault\\b
Aláírás=[Aa]láírás
Állapot=\\bmanage\\b|[Áá]llapot(?:ba|nak|ból)\\b|State<
Android
App Store
AppImage
AppManifest
Artifact Signing
Árva folyamat=[Áá]rva folyamat
Asset protokoll=[Aa]sset protokoll|assetProtocol
Átállás=[Áá]tállás|tauri migrate
Berners-Lee, Tim=Berners-Lee
Bishop Fox
Bővítmény=[Bb]ővítmény
cargo audit
cargo deny
CEF
Cédula (mintaprogram)=\\bCédul(?:a|ában|ának|át)\\b
Célhármas=[Cc]élhármas
Chromium
Cordova, PhoneGap=Cordova|PhoneGap
CORS=\\bCORS\\b
CrabNebula
Csatorna=[Cc]satorn
Csomagoló=[Cc]somagoló
DMG=\\bDMG\\b|\\.dmg
Ed25519
Egy példány=single-instance|Egyetlen példány
Electron=\\bElectron
Elkülönítés=[Ee]lkülönít
Elnavigálás=on_navigation|elnavigál|navigáció
Engedélykészlet=[Ee]ngedélykészlet
Eredet=\\b[Ee]redet(?:e|et|nek|hez|től)?\\b
Esemény=\\b[Ee]semény
Ékezet nélküli keresés=remove_diacritics|leveszi az ékezet
Fájlhatókör=[Ff]ájlhatókör|\\$TEMP/|fs:scope
Fehér villanás=villanás
Folyamat=\\bfolyamat(?:ból|ban|ot|ok|a)\\b
Fokozatos kiengedés=[Ff]okozatos kiengedés|kérések tizede|tíz százalékra
freezePrototype
Frissítő=[Ff]rissítő
Fő szál=[Ff]őszál
FTS5
Gatekeeper=Gatekeeper|Control-kattintás|jobb kattintás átsegített
glibc
Hatókör=[Hh]atókör
Hibatípus=[Hh]ibatípus
Híd=\\b[Hh]íd(?:on|ja|nál|ról|at|dal)?\\b
Hitelesítés (notarization)=[Hh]itelesítés
Hívókulcs=[Hh]ívókulcs
Hoare, Graydon=Hoare
HTA=\\bHTA\\b
Hyadok=Hyado
iframe
iOS=\\biOS\\b
Jackson, Mary=Mary Jackson
Jegyzék=\\b[Jj]egyzék(?:et|e|ben|nek)?\\b
Jogosítvány=[Jj]ogosítvány
JSON Merge Patch=Merge Patch|7396
Kapu=\\b[Kk]apu(?:t|ja|n|ba|ban)?\\b
Kardex
Képpont, logikai és fizikai=[Ll]ogikai képpont|képponttal
Kódaláíró tanúsítvány=[Kk]ódaláír
Kulcstár=[Kk]ulcstár|keyring
Legkisebb jogosultság=[Ll]egkisebb jogosultság
Lépcsők, adatbázis=\\b[Ll]épcső
Lezárt változatok (--locked)=--locked
Linux
localhost bővítmény=`?localhost`? bővítmény
macOS
Magyar telepítő=Hungarian\\.nsh|Magyarul telepít|magyar NSIS
Mellékelt program=[Mm]ellékelt program|oldalkocsi
Memóriaigény=lábnyom|[Mm]emóriaigény
Menü=\\b[Mm]enü(?:t|ben|nek|je|pont)?\\b
minisign
mockIPC
Moinet, Louis=Moinet
Mundaneum, Otlet=Mundaneum|Otlet
Napló=\\b[Nn]apló(?:ba|ban|bővítmény|fájl)
Navigációs őr=orseg|őrség
NLnet
Node
NSIS
NVIDIA
NW.js, node-webkit=node-webkit|NW\\.js
Nyers bájt=[Nn]yers(?:en)? (?:bájt|törzs|válasz|feltölt)|nyersen
Pánik=[Pp]ánik
Párbeszédablak=[Pp]árbeszéd
persisted-scope
Placcius, Vincent=Placcius
Próba, ablak nélkül=MockRuntime|ablak nélkül
Radically Open Security
Reguláris kifejezés=[Rr]eguláris kifejezés
removeUnusedCommands
requireSignedVersion
Rust-kiadás (MSRV)=1\\.92
Saltzer, Jerome=Saltzer
Saját hivatkozás=[Ss]aját hivatkozás|cedula://
Saját parancsok nyitottsága=alapból nem vonatkozik|alapból nyitva|alapból szabad
Séma, beállítófájl=\\bséma|sémára
serde
Servo
SmartScreen
SQLite
Szál=\\bháttérszál|\\bfőszál
Szabályzat (CSP)=\\bCSP\\b|[Ss]zabályzat
Szimbolikus hivatkozás=[Ss]zimbolikus hivatkozás
Tálcaikon=[Tt]álcaikon
TAO=\\bTAO\\b
Tauri 3=\\b3\\.0\\b|[Hh]árma(?:s|sra|son|sban) (?:Tauri|válto|alfá|nem)|a hármas
tauri-specta
Telepítőkészlet=[Tt]elepítő
Théta Tauri=[Tt]héta Tauri
Thompson, Ken=Ken Thompson|Thompson, K
Tiltás (deny)=\\bdeny\\b
tj-actions
Típusok generálása=ts-rs|typeshare|taurpc
TypeScript
Védjegy=[Vv]édjegy
Verso=\\bVerso\\b
Vite=\\bVite\\b
VACUUM INTO=VACUUM INTO
WebDriver
WebKitGTK=WebKitGTK|webkit2gtk
WebView2
Windows 7
withGlobalTauri
WRY=\\bWRY\\b
XSS, bejutott kód=\\b[Bb]ejutott (?:kód|szöveg)|[Ii]degen kód
Zár (Mutex)=\\bMutex\\b|\\bRwLock\\b"""

NEVEK = []
for _s in _E.split("\n"):
    _n, _, _m = _s.partition("=")
    NEVEK.append((_n.strip(), _m or r"\b" + re.escape(_n.strip()) + r"(?=\b|\W|$)"))
_R = str.maketrans("áéíóöőúüűÁÉÍÓÖŐÚÜŰ", "aeiooouuuAEIOOOUUU")
NEVEK.sort(key=lambda x: x[0].translate(_R).lower())
