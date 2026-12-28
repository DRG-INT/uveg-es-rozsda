#A|Időrend|Huszonhét év három táblában. A Tauri kiadásainak napja a csomagtárból való, a többi az eredeti közleményekből.

{TABLA|Előzmények|mikor;mi történt
1999;az Internet Explorer 5 elindítja a HTA-fájlokat: kívül HTML, belül egy program jogai [@hta]
2008;megszületik a PhoneGap: a telefon böngészője, híddal a kamerához és a névjegyekhez [@cordova]
2011;a PhoneGap az Adobe-é lesz, a kódja Apache Cordova néven él tovább [@cordova]
2011;elindul a node-webkit, később már egész böngészőt csomagol a program mellé [@nwjs]
2013;Atom Shell, a GitHub szövegszerkesztőjéhez [@electron10]
2015;az Atom Shell új neve Electron [@electron10]
2020. október 19.;a Microsoft kiadja a WebView2-t [@webview2]}

{TABLA|A Tauri|mikor;mi történt
2019. július 13.;a tár első bemutatkozó lapja, még Proton néven [@readme]
2019. augusztus 14.;a tárban Taurira írják át a nevet, a miértje szeptemberben jön [@nevado]
2019. november 27.;0.1.0, az első csomag [@crates]
2021. február 25.;a beépített kiszolgáló helyére saját protokoll kerül [@valtozasok]
2021. május 11.;az 1.0 első bétája [@crates]
2021. július 16.;a projekt a Commons Conservancy alá kerül [@program]
2022. június 16.;1.0.0 [@crates]
2022. december 9.;a 2.0 első alfája [@crates]
2023. november 13.;a CrabNebula a fejlesztés hivatalos partnere
2024. február 3.;a 2.0 első bétája [@crates]
2024. augusztus 2.;a 2.0 első jelöltje [@crates]
2024. október 2.;2.0.0, már telefonra is [@blog20]
2025. március 17.;kísérlet a Verso motorral [@verso]
2026. szeptember 13.;a 3.0 első alfája [@crates]
2026. szeptember 26.;2.12, a Windows 7 támogatása véget ér [@blog212]
2026. december 12.;2.13.1, a könyv ezzel készült [@crates]}

{TABLA|Ami a Tauri körül változott|mikor;mi történt
2023. június 1.;a kódaláíró kulcsnak hardveres tárban kell lennie
2024. április 9.;kiderül, hogy a `.bat` fájlok paramétereit több nyelv rosszul védi [@batbadbut]
2024. szeptember 16.;macOS 15: a hitelesítetlen program indításához a Beállításokba kell menni [@gatekeeper]
2025. március 12-15.;a `tj-actions/changed-files` átirányított címkéi titkokat szivárogtatnak [@tjactions]
2026. március 1.;a kódaláíró tanúsítvány legfeljebb 460 napra szól [@csc31]}

{TABLA|A tizenegy biztonsági közlemény, pontszámmal, ahol kapott|mikor;súly;mi volt a hiba;azonosító
2022. szeptember 15.;alacsony;a könyvtárlistázás szimbolikus hivatkozáson át kilépett a hatókörből;`GHSA-28m8-9j7v-x499`
2022. november 8.;alacsony;a fájlhatókör részben megkerülhető volt;`GHSA-q9wv-22m9-vhqh`
2022. december 22.;6,8;a csillag átment a mappahatáron [@ghsaglob];`GHSA-6mv3-wm7j-h4w5`
2023. május 3.;4,8;átirányítás után az idegen lap megkapta a hidat [@ghsaredirect];`GHSA-4wm2-cwcf-wwvp`
2023. június 21.;4,8;a ponttal kezdődő fájlok újra átjutottak [@ghsaujra];`GHSA-wmff-grcw-jcfm`
2023. október 19.;alacsony;az ajánlott Vite-beállítás a lapba írta az aláírókulcsot [@ghsavite];`GHSA-2rcp-jvr4-r259`
2024. május 23.;közepes;a beágyazott lap a gazdája jogaival hívott [@ghsaiframe];`GHSA-57fm-592m-34r7`
2025. április 2.;magas;a `shell` bővítmény bármit megnyitott [@ghsaopen];`GHSA-c9pr-q8gx-3mgp`
2026. május 6.;közepes;a `http://app.evil.com` helyi címnek látszott [@ghsaorigin];`GHSA-7gmj-67g7-phm9`
2026. augusztus 31.;alacsony;az `fs` alaptiltása egy mappában nem élt [@ghsafs];`GHSA-9g54-6x48-9vpw`
2026. szeptember 26.;7,6;a csatorna sorszámát ki lehetett találni [@ghsacsatorna];`GHSA-w28w-mhc8-qvjv`}

#B|Fogalomtár|A könyv szavai, az angol eredetivel. A leírásban és a hibaüzenetben az angolt fogod látni.

{TABLA|A felépítés|magyarul;angolul;mit jelent
mag;core process;a Rust-program, minden joggal, amije a felhasználónak van
webnézet;webview;a rendszer ablakba ágyazott böngészőmotorja
felület, lap;frontend;a HTML, CSS és JavaScript, amelyet a webnézet mutat
híd;IPC;üzenetváltás a felület és a mag között
futtató;runtime;a réteg, amely a webnézetet kezeli; a hármasban cserélhető
WRY, TAO;WRY, TAO;a csapat saját könyvtárai: webnézet és ablak
crate;crate;a Rust csomagja, a `Cargo.toml` sorolja fel
bővítmény;plugin;külön csomagban érkező parancsok és életciklus}

{TABLA|A híd|magyarul;angolul;mit jelent
parancs;command;a felületről név szerint hívható Rust-függvény
hívás;invoke;egy parancs elindítása a felületről
esemény;event;üzenet mindenkinek, aki figyel, név szerint
csatorna;channel;sorszámozott üzenetek annak, aki a parancsot hívta
állapot;managed state;a mag közös adata, típus szerint elérhető
hívókulcs;invoke key;a lap indulásakor kapott titok, nélküle nincs hívás
nyers válasz;raw response;bájtok JSON nélkül, `ArrayBuffer` a lapon
saját protokoll;custom protocol;`tauri://`, `ipc://`, `asset://`: a program szolgálja ki, nem a hálózat}

{TABLA|A kapu|magyarul;angolul;mit jelent
kapu, jogosultsági rendszer;ACL, runtime authority;a mag része, amely minden hívásnál dönt
engedély;permission;egy vagy több parancs megnyitása vagy tiltása
engedélykészlet;permission set;több engedély közös néven
hatókör;scope;az engedély határa: mappa, cím, név
jogosítvány;capability;melyik ablak melyik engedélyeket kapja
címke;label;az ablak neve a kódban, a jogosítvány erre szól
eredet;origin;a lap címének eleje: protokoll, gépnév, kapu
tartalombiztonsági szabályzat;Content Security Policy;honnan tölthet és kivel beszélhet a lap
elkülönítés;isolation pattern;titkosító, ellenőrző lap a felület és a híd között}

{TABLA|A kikötő|magyarul;angolul;mit jelent
csomag, csomagoló;bundle, bundler;a telepíthető végtermék, és ami készíti
célhármas;target triple;a célgép neve: processzor, gyártó, rendszer
kiadási és fejlesztői fordítás;release, debug build;az egyik gyors és kicsi, a másik beszédes
mellékelt program, oldalkocsi;sidecar;a csomagban utazó másik program
erőforrás;resource;a csomagban utazó egyéb fájl
hitelesítés;notarization;az Apple gépi átnézése, igazolással
frissítő;updater;letölti, ellenőrzi és telepíti az új változatot
jegyzék;update manifest;a frissítő által olvasott JSON: verzió, cím, aláírás
saját hivatkozás;deep link;a programot megnyitó cím, például `cedula://`
tálca, tálcaikon;system tray;az ikon az óra mellett}

{TABLA|A Rust, amennyi a könyvhöz kell|szó;mit jelent
`Result`, `Ok`, `Err`;eredmény: vagy érték, vagy hiba
`Option`, `Some`, `None`;van érték, vagy nincs
`?`;ha hiba, azonnal visszatér vele
`Mutex`, `RwLock`;zár: egyszerre egy szál, illetve sok olvasó vagy egy író
`async`, `await`;a függvény várakozás közben átadja a szálat
`trait`;képesség, amelyet egy típus megvalósít
`#[…]`;jelölés: a fordító vagy egy makró olvassa
`unwrap`, `expect`;érték kivétele; ha hiba van, összeomlás
`feature`;fordítási kapcsoló egy csomagban}
#C|Parancsok és kapcsolók|A 2.13-as parancssori eszközből, ahogy ezen a gépen a súgója kiírja. Csak az áll itt, amit a könyv is használ, vagy amit érdemes ismerni.

{TABLA|A tauri parancs|parancs;mire való
`tauri init`;Tauri-rész egy meglévő webes projektbe
`tauri dev`;fejlesztői futtatás, figyeli a fájlokat
`tauri build`;kiadási fordítás és csomagolás
`tauri build --debug`;ugyanaz a csomag, konzollal és részletes hibákkal
`tauri build --no-bundle`;csak a futtatható fájl
`tauri bundle --bundles app,dmg`;csomagolás a már kész fájlból
`tauri add <név>`;bővítmény felvétele mindkét oldalon, alapjogokkal
`tauri remove <név>`;a bővítmény kivétele
`tauri permission ls`;az összes adható engedély, bővítményenként
`tauri permission add <név>`;engedély hozzáadása egy jogosítványhoz
`tauri capability new`;új jogosítványfájl
`tauri icon kep.png`;ikonok minden rendszerre egyetlen négyzetes képből
`tauri signer generate`;kulcspár a frissítőhöz
`tauri signer sign <fájl>`;csomag aláírása kézzel; `--app-version` nélkül nincs benne a verzió
`tauri migrate`;átállás egyesről kettesre
`tauri info`;a gép, a Rust, a Node és a csomagok változata; hibajelentéshez ezt mellékeld
`tauri android`, `tauri ios`;`init`, `dev`, `build` a telefonokhoz}

{TABLA|Kapcsolók, amelyekért érdemes ide lapozni|kapcsoló;mit tesz
`--config <fájl vagy JSON>`;még egy beállítás az alap fölé, több is lehet
`--target <célhármas>`;másik processzorra; `universal-apple-darwin` mindkét Apple-géphez
`--features <név>`;Cargo-kapcsolók
`--no-watch`;a `dev` ne figyelje a fájlokat
`--no-sign`;aláírás nélkül csomagol
`--skip-stapling`;nem várja meg az Apple hitelesítését
`--ci`;nem kérdez semmit
`-- <…>`;ami utána áll, a Cargóhoz megy; a `dev` alatt a második `--` után a programhoz}

{TABLA|Környezeti változók|változó;mire való
`CI`;kérdés nélkül fut; a DMG ablakrendezése is kimarad
`TAURI_CONFIG`;JSON, amely a beállítófájlra olvad
`TAURI_SIGNING_PRIVATE_KEY`;a frissítő titkos kulcsa
`TAURI_SIGNING_PRIVATE_KEY_PASSWORD`;a kulcs jelszava
`TAURI_ENV_PLATFORM`, `TAURI_ENV_ARCH`;a célgép, a felület fordítójának
`TAURI_ENV_DEBUG`;csak `dev` és `--debug` alatt van beállítva
`TAURI_DEV_HOST`;a hálózati cím, ha valódi telefonon próbálsz
`WEBKIT_DISABLE_DMABUF_RENDERER`;Linux, NVIDIA: `1`, ha üres vagy villog az ablak
`CARGO_TARGET_DIR`;közös munkamappa több projektnek
`CARGO_RESOLVER_INCOMPATIBLE_RUST_VERSIONS`;`fallback`: a fordítódhoz illő csomagváltozatokat választ}

{TABLA|Beállítások, amelyeknek az alapértékét ismerni kell|kulcs;alap;mit ajánl a könyv
`app.security.csp`;nincs;saját szabályzat, a tizennegyedik fejezet szerint
`app.security.freezePrototype`;`false`;`true`
`app.security.assetProtocol.enable`;`false`;csak ha kell, szűk hatókörrel
`app.withGlobalTauri`;`false`;maradjon, ha importálni tudsz
`app.windows[].create`;`true`;`false`, ha kódból nyitod
`app.windows[].dragDropEnabled`;`true`;`false`, ha a lapon belül húzogatsz
`app.windows[].useHttpsScheme`;`false`;egyesről átállva `true`, különben elvész a webes tároló
`build.removeUnusedCommands`;`false`;`true`
`bundle.createUpdaterArtifacts`;`false`;`true`, ha van frissítő
`bundle.macOS.minimumSystemVersion`;`10.13`;amit ki is próbáltál
`bundle.windows.webviewInstallMode`;letöltő;maradjon
`bundle.windows.nsis.installMode`;`currentUser`;maradjon
`plugins.updater.requireSignedVersion`;`false`;`true`}

~~~sh|Minden kiadás előtt, ebben a sorrendben. A Cédulánál ez együtt pár perc.
cargo fmt --check
cargo clippy --all-targets --locked -- -D warnings
cargo test --locked
cargo deny check
npm ci && npm run lint && npm test
npm audit
tauri build
~~~
#D|Ellenőrző lapok|Másolni és kitölteni való. A „nem” is jó válasz, ha oda tudod írni mellé, miért.

{TABLA|Választólap: mielőtt keretet döntesz|kérdés;válasz és indok
Mit kell a programnak a gépen elérnie, amit weboldal nem tud?;
Hány rendszerre kell, és melyikre először?;
Van-e a felületben olyan elem, amelynek mindenhol képpontra egyformának kell lennie?;
Milyen nyelven van a program nehéz része most?;
Ki fogja olvasni a Rust-kódot két év múlva?;
Mi lenne az a tény, amelytől mást választanál?;}

{TABLA|Parancslap: minden saját parancshoz egy|kérdés;válasz
A neve, és mit tesz egy mondatban;
Melyik ablaknak kell, melyiknek nem;
Mi a legrosszabb, ami vele tehető;
Mit ellenőriz a mag, mielőtt bármit csinál;
Kérdezzen-e a felhasználótól, mielőtt lefut;
Melyik próba bukik el, ha valaki elrontja;}

{TABLA|Biztonsági lap: egy óra, kiadás előtt|kérdés;igen vagy nem, és hol
Minden saját parancs szerepel a `build.rs` listájában?;
Minden ablaknak külön jogosítványa van, csillag nélkül?;
Nincs `default` készlet, amelynek a tartalmát nem ismered?;
A szabályzat nem `null`, és nincs benne `unsafe-eval` vagy sima `https:`?;
A lap nem navigálhat idegen címre?;
Idegen szöveg sehol nem kerül HTML-ként a lapra?;
A csomagban nincs kulcs, jelszó, belső cím?;
A frissítőnél be van kapcsolva a `requireSignedVersion`?;
A naplóban nincs olyasmi, amit a felhasználó írt be?;
A hibaüzenet nem árul el útvonalat?;}

{TABLA|Kiadási lap|kérdés;kész, dátum
A verziószám egy helyen van, és nagyobb, mint az előző;
A próbák zöldek, az ismert hibák listája átnézve;
A csomag olyan gépen is elindult, amelyen soha nem fejlesztettél;
Az előző kiadásról frissítve megmaradt az adat;
Az aláírás ellenőrizve, letöltés után is;
Megvan, hogyan vonod vissza, ha baj van;
A kiadási jegyzék emberi nyelven írja le, mi változott;}

{TABLA|Mérőlap: kiadásonként egy oszlop|mit mérsz;most;előző
a csomag mérete;;
a program mérete telepítve;;
indulás a kész lapig, öt mérés közepe;;
memória egy perc nyugalom után, minden folyamat;;
a leggyakoribb művelet ideje;;
gép, rendszer, dátum;;}
#E|A Cédula jogosultsági lapja|Ki mit hívhat, egyetlen táblában. A tábla nem ígéret: próba tartja igaznak.

{TABLA|Kilenc saját parancs, két ablak|parancs;főablak;beállítás-ablak;mit ellenőriz még a mag
`cedula_lista`;igen;nem;a keresőszó nem lehet lekérdezés
`cedula_letrehoz`;igen;nem;cím és szöveg hossza, ismeretlen mező hiba
`cedula_modosit`;igen;nem;ugyanaz, és létező azonosító kell
`cedula_torol`;igen;nem;rendszerablakban rákérdez, ha a beállítás kéri
`cedula_behoz`;igen;nem;a fájlt a felhasználó választja, legfeljebb 20 MB
`cedula_szoszam`;igen;nem;a segédprogram neve a magban rögzített
`cedula_varakozo`;igen;nem;egyszer adja oda, másodszor üres
`beallitas_olvas`;igen;igen;semmi, nincs benne titok
`beallitas_ir`;nem;igen;a típus: ismert téma, a többi igen vagy nem}

{TABLA|Amit a keret és a bővítmények adnak|jog;főablak;beállítás-ablak;mire kell
`core:event:allow-listen`;igen;nem;a lista frissül, ha változott valami
`core:event:allow-unlisten`;igen;nem;leiratkozás
`opener:allow-open-url`;igen, csak `https`;nem;a cédulában lévő hivatkozás a böngészőben nyílik
`deep-link`, `dialog`, `log`, `shell`, `single-instance`, `window-state`;nem;nem;csak a mag használja őket}

Az utolsó sorra érdemes kétszer ránézni. A program hét bővítményt használ, és ezek közül egyetlenhez van joga a lapnak. A többit a Rust-kód hívja, arra pedig a kapu nem vonatkozik.

{KOD|cedula/src-tauri/capabilities/beallitasok.json|A beállításablak jogosítványa. A főablaké a tizenharmadik fejezetben áll.}

{KOD|cedula/src-tauri/src/proba.rs#lap|A fenti tábla próbaként. Aki jogot ad vagy vesz el, annak ezt is át kell írnia, és akkor már gondolkodik is rajta.}

Két ötlet van ebben. Az első: adat nélkül hívunk, tehát egyetlen parancs sem csinál semmit, a válaszból mégis kiderül, átjutott-e a kapun. A második: a harmadik ablak, az „idegen”. Őt senki nem ismeri, és pontosan ezért kell minden sorban nemet kapnia.

{LEP|Készíts ilyet a sajátodhoz|Írd a sorokba a `build.rs` listáját, az oszlopokba az ablakaid címkéit.
Töltsd ki fejből, mielőtt megnézed a jogosítványokat.
Másold a próbát a saját programodba, és futtasd.
Ahol eltér attól, amit fejből írtál, ott vagy a jogosítvány rossz, vagy az emlékezeted. Mindkettőt jó tudni.}
#F|Mérések|Egy gép, egy nap. Az abszolút számok a tiédtől eltérnek majd, az arányoknak hasonlítaniuk kell.

{TABLA|A gép és az eszközök|mi;változat
gép;Apple M2, 8 mag, 8 GB memória, SSD
rendszer;macOS 27.3, WebKit 22626
Rust;1.95.0, kiadási fordítás, ahol más nincs odaírva
Tauri;2.13.1, wry 0.58.2, tao 0.38.0
Electron;45.8.2
Node;26.7.0}

{TABLA|Méret, bájtban|mi;eredmény
üres program, Cargo-alap;9 163 752
nevek nélkül;6 717 792
egyben optimalizálva;5 216 448
a sablon beállításai;4 026 240
`opt-level = "s"`;3 236 960
ugyanaz, `removeUnusedCommands`;2 805 696
`opt-level = "z"`;2 435 200
Electron, ugyanaz a lap, a teljes csomag;266 millió}

{TABLA|Indulás és memória, három futás egymás után|mit;Tauri;Electron
indulás a lap első hívásáig, 11 mérés közepe;326, 337, 309 ms;307, 318, 427 ms
fizikai lábnyom, 8 másodperc nyugalom után;61-64 MB;88 MB
folyamatok;mag, lap, rajz, hálózat;fő, renderelő, két segéd}

{TABLA|A híd, három futás középértéke, ezredmásodpercben|mit;rendes;tartalék;elkülönítés
üres hívás, szinkron;0,183;0,065;0,255
1000 hívás egyszerre;75;22;82
10 MB le, nyersen;3,5;249;3,5
10 MB fel, nyersen;3;771;4257
1000 csatornaüzenet, 64 KB;110;924;133}

{TABLA|Szálak|mit;eredmény
várakozás egy alvó szinkron parancs mellett;482 ms
ugyanez aszinkron alvó mellett;1 ms
négy hívás, egyenként 200 ms, szinkron;808 ms
négy hívás, egyenként 200 ms, aszinkron;205 ms
nyolc, kilenc, tizenhét alvó hívás egyszerre;210, 414, 617 ms}

{TABLA|Adatbázis, százezer cédula|mit;eredmény
1000 beírás egyenként;95 ms
1000 beírás egy tranzakcióban;12 ms
gyakori szó keresése;52 ms
ritka szó keresése;0,1 ms
a lista eleje, index nélkül és indexszel;97 ms és 0,8 ms
a fájl mérete;52 MB, az indexszel 56 MB}

{TABLA|Fejlesztői fordítás, a Cédulán|beállítás;elölről;egy sor után;munkamappa
alap;41,7 s;10,0 s;2,5 GB
`debug = "line-tables-only"`;44,4 s;1,7 s;1,8 GB
`debug = 0`;35,9 s;1,7 s;1,4 GB}

## Hogyan készültek

Az indulást a folyamat indítása és a lap első hívása közt mértem, melegen, tehát a fájlok már a memóriában voltak. A memóriánál a rendszer fizikai lábnyomát adtam össze, minden folyamatra, a WebKit segédjeit is beleszámítva. A hídnál maga a lap mért, a saját órájával, ötször egymás után, és ezt háromszor ismételtem.

Közben más programok is futottak a gépen, ahogy nálad is futnak. Ezért van minden szám mögött több futás, és ezért a középső érték áll itt, nem a legjobb.

{LEP|Ha meg akarod ismételni|A mérőprogramok a példamappa `meres` könyvtárában vannak, a Cédula adatbázis-mérése pedig `cargo test --release -- --ignored` paranccsal fut.
Csukd be, amit be tudsz, és hagyd a gépet töltőn.
Írd fel a rendszer és a csomagok változatát.
Ha az arányaid nagyon mások, az érdekes. Ilyenkor előbb a különbség okát keresd, ne a hibásat.}
