#import "/04_FORRAS/typst/sablon.typ": *
#show: konyv.with(cim: "Üveg és rozsda", szerzo: "Lizicska Péter Pál")
#csendes
#v(62mm)
#align(center, text(font: sans, size: 19pt, weight: 800)[Üveg és rozsda])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/kesz/cimkep.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt)[Lizicska Péter Pál]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7mm, text(top-edge: "cap-height", bottom-edge: "baseline", font: sans, size: 54pt, weight: 800)[#text(fill: uveg)[Üveg] és\ #text(fill: rozsda)[rozsda]]))
#v(8mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 18pt, hyphenate: false, style: "italic")[Könyv a Tauri v2-ről]))
#v(1fr)
#grid(columns: (auto, auto, auto), column-gutter: 9mm, ..((0, uveg, [biztos]), (1, rez, [valószínű]), (2, rozsda, [nyitott])).map(((i, c, s)) => box[#kor(i, c, d: 4.6mm) #h(1mm) #text(font: sans, size: 10.5pt, s)]))
#v(4mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) 34 fejezet #h(4mm) 176 számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*Üveg és rozsda* \ Könyv a Tauri v2-ről

Írta: Lizicska Péter Pál

Első kiadás, 2026. december

A szöveg, a rajzok és a számítógépes jelenetek: © Lizicska Péter Pál, 2026

Független kiadvány. A TAURI név a The Tauri Programme within the Commons Conservancy bejegyzett védjegye. A könyv nem a védjegy jogosultjának kiadványa, nem az ő megbízásából készült, és nem ő hagyta jóvá. A többi terméknév a saját jogosultjáé; a szöveg csak megnevezésre használja őket.

A könyvben álló programrészletek a mintaprogramokból valók, és az MIT-licenc feltételeivel szabadon felhasználhatók. A programok szavatosság nélkül, úgy, ahogy vannak.

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. Az ábrák adatainak forrása a képjegyzék végén áll.

A könyv tájékoztat, biztonsági vagy jogi tanácsot egy adott programhoz nem ad. A verziószámok, árak és szabályok 2026. decemberi állapotukban szerepelnek.

Betűtípus: Konyv Serif, a Source Serif 4 (Adobe) átnevezett metszete, valamint Recursive Sans és Recursive Mono (Arrow Type). Mind SIL Open Font License.

A belső címképen: a két ház hajnalban, számítógépes jelenet.]
#pagebreak()

#csendes
#metadata("Tartalom")<fejcim>
#v(12mm)
#text(font: sans, size: 25pt, weight: 800)[Tartalom]
#v(6mm)
#[#set par(first-line-indent: 0mm, justify: false)
#let s(l, a, b) = block(spacing: 2.5mm, grid(columns: (9mm, 1fr, 10mm), text(font: mono, size: 9pt, weight: 700, fill: rozsda, a), link(label(l), b), align(right, text(font: mono, size: 9pt, context counter(page).at(label(l)).first()))))
#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: uveg)[#link(label(l))[#a: #b]])
#s("elo-0", [], [Hogyan olvasd ezt a könyvet])
#s("elo-1", [], [A könyv szabályai])
#r("resz-1", [Első rész], [Alapok])
#s("fej-1", [1], [Mi a Tauri])
#s("fej-2", [2], [Honnan jött])
#s("fej-3", [3], [Három rendszer, három motor])
#s("fej-4", [4], [Az első program])
#s("fej-5", [5], [A beállítófájl])
#s("fej-6", [6], [Mikor ne ezt válaszd])
#r("resz-2", [Második rész], [A híd])
#s("fej-7", [7], [Parancsok])
#s("fej-8", [8], [Állapot és szálak])
#s("fej-9", [9], [Események és csatornák])
#s("fej-10", [10], [Mit bír a híd])
#s("fej-11", [11], [Típusok a két parton])
#r("resz-3", [Harmadik rész], [A kapu])
#s("fej-12", [12], [A bizalmi határ])
#s("fej-13", [13], [Engedélyek])
#s("fej-14", [14], [A lap szabályzata])
#s("fej-15", [15], [Amit a hibák tanítanak])
#r("resz-4", [Negyedik rész], [Az asztal])
#s("fej-16", [16], [Ablakok])
#s("fej-17", [17], [Menü és tálca])
#s("fej-18", [18], [Fájlok és párbeszédek])
#s("fej-19", [19], [Adatbázis])
#s("fej-20", [20], [Külső programok])
#s("fej-21", [21], [Hálózat, hivatkozás, egy példány])
#r("resz-5", [Ötödik rész], [A kikötő])
#s("fej-22", [22], [Fordítás és méret])
#s("fej-23", [23], [Csomagok])
#s("fej-24", [24], [Aláírás])
#s("fej-25", [25], [Frissítés])
#s("fej-26", [26], [Gépi kiadás])
#r("resz-6", [Hatodik rész], [A műhely])
#s("fej-27", [27], [Mobil])
#s("fej-28", [28], [Saját bővítmény])
#s("fej-29", [29], [Tesztelés])
#s("fej-30", [30], [Hibakeresés és teljesítmény])
#s("fej-31", [31], [Átállás])
#s("fej-32", [32], [Feladatok])
#s("fej-33", [33], [Húsz tévhit])
#s("fej-34", [34], [Ami nyitva maradt])
#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: uveg)[Függelék])
#s("fug-A", [A], [Időrend])
#s("fug-B", [B], [Fogalomtár])
#s("fug-C", [C], [Parancsok és kapcsolók])
#s("fug-D", [D], [Ellenőrző lapok])
#s("fug-E", [E], [A Cédula jogosultsági lapja])
#s("fug-F", [F], [Mérések])
#s("fug-G", [G], [Tételek jegyzéke])
#s("fug-H", [H], [Források])
#s("fug-I", [I], [Képjegyzék])
#s("fug-J", [J], [Név- és tárgymutató])
]
#nagycim([Hogyan olvasd ezt a könyvet], none, ide: "elo-0")
A borítón két sziget áll a tengerben. Az egyiken üvegház, a másikon rozsdavörös vasház. Híd köti össze őket, és a híd közepén kapu van. Így épül föl egy Tauri-program. Az üvegház a felület: világos, könnyen átrendezhető, és aki elég kitartó, belát rajta. A vasház a mag: ott vannak a fájlok, a kulcsok és a nehéz munka. Ami az egyikből a másikba jut, annak a hídon kell átmennie, és a kapuban igazolnia kell, hogy szabad neki.

A könyv erről a hídról és erről a kapuról szól. A Tauri többi része, az ablak, a menü, a telepítő, könnyen megtanulható a leírásból. Aki viszont nem érti a hidat, annak lassú lesz a programja, aki nem érti a kaput, annak pedig nyitott.

Annak készült, aki programozott már valamiben, és asztali programot akar írni. Webfejlesztőnek, aki még nem írt Rustot. Rustban otthonos embernek, aki felületet keres. És annak, aki örökölt egy Tauri-programot, és tudnia kell, mit vett át. A Rust nyelvet a könyv nem tanítja meg elölről, de a részletek logikája a nyelv ismerete nélkül is követhető.

Hat részből áll. Az első az alapoké: mi ez, honnan jött, mikor érdemes választani és mikor nem. A második a hídé, a harmadik a kapué. A negyedik az asztal: ablak, menü, fájl, adatbázis. Az ötödik a kikötő, vagyis minden, ami a kész program és a felhasználó gépe között történik. A hatodik a műhely: mobil, bővítmény, tesztelés, átállás, feladatok, tévhitek. A függelékben időrend, fogalomtár, parancslista, kitölthető ellenőrző lapok és a mérések táblázatai vannak.

== Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

#strong[Biztos], amit a forráskód, a hivatalos leírás vagy megismételhető próba igazol.

#strong[Valószínű], amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

#strong[Nyitott], amiről vita van, vagy amiről nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak. A számozott tételek a függelékben egy helyen is megvannak.

== A kód

A könyvben álló programrészletek valódi, lefordított és lefuttatott forrásfájlokból valók. A legtöbb egyetlen programból, a #emph[Cédulából]. Ez egy kis jegyzetkezelő: keres, címkéz, adatbázisba ment, fájlból behoz, segédprogramot hív, és saját hivatkozásra is megnyílik. Ezerötszáz sor Rust, négyszáz sor TypeScript, a próbákkal együtt. A teljes forrása a könyv példamappájában van. Ami benne magyarul van elnevezve, az a miénk, ami angolul, az a Taurié vagy a nyelvé. Így első látásra elválik, mi szabad választás és mi kötött név.

== A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026. december 28. A sebesség és a memória mindig legalább három futás középértéke. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.

== Amit nem próbáltam ki

Windowson, Linuxon és telefonon nem futtattam programot ehhez a könyvhöz. Ami ezekről szerepel, az a hivatalos leírásból, a forráskódból vagy mások jelentéséből való.

== Rejtett dolgok

Két feladvány nincs kiírva sehol. A fejezetek élén álló kis híd kapujában ablakok világítanak, de nem mindig ugyanazok. Az első előzék csillagtérképéről pedig hiányzik egy név. A megoldásuk a harminckettedik fejezetben van, de érdemes előbb rájuk nézni.

== A változatról

A könyv a Tauri 2.13.1-⁠es kiadásáról szól. A keret él: a 2.0 óta átlagosan kéthavonta jön új kiadás, és már készül a hármas. Az alapelvek valószínűleg sokáig igazak maradnak, egy kapcsoló neve nem biztos. Ha a könyv és a fordító vitatkozik, a fordítónak van igaza.

#nagycim([A könyv szabályai], none, ide: "elo-1")
A címoldalon ez áll: #emph[minősítés: doktrína]. A szó itt a legegyszerűbb értelmében szerepel. Doktrína az a tanítás, amely kimondja, mire támaszkodik, tételekre bontja, amit állít, és megmondja, mikor kell feladni egy tételt. Titkosságot nem jelent, és azt sem, hogy a keret készítői jóváhagyták: a könyv független tőlük. Kilenc szabály köti a szöveget, és ugyanez a kilenc ajánlható annak, aki Taurival épít.

#strong[1\. szabály. A felület idegen terület.] Te írtad, de nem te felügyeled. Amit onnan kapsz, azt a mag oldalán újra ellenőrizd, akkor is, ha a felület már megtette.

#strong[2\. szabály. Csak annyi engedély, amennyi ma kell.] A holnapit majd holnap adod meg. Engedélyt visszavenni nehezebb, mint megadni.

#strong[3\. szabály. A híd legyen keskeny.] Kevés parancs, mindegyik mögött sok munka. Ha a felület fájlokat olvas és SQL-t küld, akkor nincs mag, csak egy hosszú kar.

#strong[4\. szabály. A főszál a képernyőé.] Ami egy pillanatnál tovább tart, az máshol fusson.

#strong[5\. szabály. A böngésző nem a tiéd.] Három motorral kell számolnod, és egyiknek a kiadását sem te döntöd el.

#strong[6\. szabály. Amit nem mértél meg, azt ne állítsd.] A keretekről szóló viták nagy része olyan számokon folyik, amelyeket senki sem ellenőrzött.

#strong[7\. szabály. A hiba is felület.] Legyen kódja, amire a program építhet, legyen mondata, amit az ember ért, és ne árulja el a mag titkait.

#strong[8\. szabály. Ami kiment, azt frissíteni kell tudni.] Az aláírókulcs ezért többet ér, mint a forráskód. A kódot újra lehet írni.

#strong[9\. szabály. Írd le, mitől változna meg a döntésed.] A keret, a motorok és a rendszerek mozognak. Egy indok nélkül maradt döntésből két év múlva babona lesz.

#place.flush()
#pagebreak(weak: true)
#resz([Első rész], [Alapok], 1, uveg, ((1, [Mi a Tauri]), (2, [Honnan jött]), (3, [Három rendszer, három motor]), (4, [Az első program]), (5, [A beállítófájl]), (6, [Mikor ne ezt válaszd]),))

#fejezet(1, "Mi a Tauri", [Egy üres Electron-program ezen a gépen 266 megabájtot foglalt a lemezen. Ugyanaz a lap Taurival 4,2-⁠t. A különbség nem ügyesség, hanem egyetlen döntés: ki hozza a böngészőt.], c: uveg)
#kep("/03_KEPEK_RENDEREK/fotok/palmahaz.jpg", 126mm, "1.1", [A kew-i pálmaház Londonban, 1848-⁠ból. Vas tartja, üveg fedi: egyik sem tudná a másik dolgát.], vag: 71.3mm)

A Tauri eszközkészlet, amellyel asztali és mobilprogramot lehet írni úgy, hogy a felület weblap, a belseje pedig Rust. A felületet a gépen már meglévő böngészőmotor rajzolja ki. A program ezért nem hoz magával böngészőt, csak kéri, hogy nyíljon neki egy ablak~#hiv(43).

Ez a mondat háromszor is fontos. Az első következménye a méret. A második a sokféleség: Windowson, macOS-en és Linuxon más-más motor rajzol, tehát a felületet mindhárommal meg kell nézni. A harmadik a frissítés: a böngésző biztonsági hibáit a rendszer gyártója javítja, nem te. Ez egyszerre könnyebbség és kiszolgáltatottság.

== Két ház

Egy Tauri-program legalább két folyamatból áll~#hiv(40). A #emph[mag] a te Rust-programod. Ő indul el, ő nyitja az ablakokat, ő éri el a fájlokat, a hálózatot, az adatbázist. A #emph[webnézet] az a böngészőfolyamat, amely a lapot megjeleníti és a JavaScriptet futtatja. Ha a lap összeomlik, a mag él tovább. Ha a lapba idegen kód kerül, attól még nincs a magban.

#kep("/02_ILLUSZTRACIOK/felepites.svg", 126.0mm, "1.2", [Egy Tauri-program részei. A felület és a mag külön folyamat, közöttük csak a híd van, és a híd kapuján csak engedéllyel lehet átmenni.])

Megszámoltam, mi fut valójában. Az üres mérőprogram ezen a gépen négy folyamatot indított: a magot és a WebKit három segédjét, egyet a lapnak, egyet a rajzolásnak, egyet a hálózatnak. Együtt nagyjából 62 megabájt memóriát használtak, ennek a fele volt a mag. Ugyanez a lap Electronnal 88 megabájt, szintén négy folyamatban. A különbség valódi, de közel sem akkora, mint a lemezen. Erre a hatodik fejezetben visszatérünk.

== A híd és a kapu

A felület nem hívhat függvényt a magban. Csak #emph[üzenetet] küldhet: egy parancs nevét és hozzá az adatot. A mag megnézi, ki kérte, szabad-⁠e neki, és ha igen, lefuttatja a parancsot, majd visszaküldi az eredményt. Fordítva is megy üzenet: a mag eseményt küldhet a felületnek, vagy csatornán folyamatosan adagolhat valamit.

Az ellenőrzés nem szívesség és nem utólagos kiegészítő. A kettes változatban minden bővítmény minden parancsa alapból tiltott, és ablakonként kell kimondani, melyik mit hívhat~#hiv(27). Egy kivétel van, és ez a könyv egyik legfontosabb mondata: #emph[a saját parancsaidra ez alapból nem vonatkozik]. Amíg föl nem sorolod őket a fordítási lépésben, bármelyik ablakod bármelyiket hívhatja. A tizenharmadik fejezet erről szól.

== Mi van a dobozban

#tabla([A Tauri részei], ([rész], [mire való], [hol találkozol vele],), (([#kod("tauri")], [a keret: ablakok, parancsok, események, jogosultság], [a #kod("Cargo.toml") egyik sora],), ([WRY], [a rendszer webnézetének egységes kezelése], [hibaüzenetben, változásnaplóban],), ([TAO], [ablakok nyitása és eseményei, a #kod("winit") elágazása], [ugyanott],), ([#kod("tauri-build")], [fordítási lépés: beállítás, engedélyek, ikon], [a #kod("build.rs") fájlban],), ([parancssori eszköz], [új projekt, fejlesztés, fordítás, aláírás], [#kod("tauri dev"), #kod("tauri build")],), ([csomagoló], [telepítők készítése mindhárom rendszerre], [a #kod("bundle") beállításban],), ([bővítmények], [fájl, párbeszédablak, frissítő, értesítés és társaik], [külön csomagokban],),), (27.24, 58.47, 40.29,), egyben: true)

A csapat maga is két réteget különböztet meg. A WRY és a TAO önállóan is használható könyvtár, más keretek is építenek rájuk. A #kod("tauri") ezek fölött adja azt, amiért érdemes őt választani: a kaput, a csomagolót és a bővítményeket.

#kep("/03_KEPEK_RENDEREK/fotok/palmahaz2.jpg", 126mm, "1.3", [Ugyanaz a ház belülről. Aki az üvegen át befelé néz, mindig a vázat is látja.], vag: 79.8mm)

== Mit nem jelent

Nem jelenti, hogy a programod automatikusan biztonságos. A keret megadja a kaput, de a kapu mögé te írsz parancsot, és ha a parancsod bármilyen fájlt kiolvas, amit a felület kér, a kapu hiába működik. A hivatalos leírás ezt nyíltan kimondja: a jogosultsági rendszer nem véd a rosszul megírt Rust-kódtól, a túl tág hatókörtől és a webnézet saját hibáitól~#hiv(27).

Nem jelenti azt sem, hogy a webes tudásod egy az egyben átvihető. A lap most már nem távoli kiszolgálóval beszél, hanem egy programmal a felhasználó gépén, amely mindent megtehet, amit a felhasználó. Egy elrontott weblap kínos. Egy elrontott asztali program veszélyes.

És nem jelenti, hogy meg kell tanulnod az egész Rustot. A Cédula magjának nagy része hétköznapi kód: feltétel, ciklus, függvényhívás. Ami a nyelvben nehéz, a tulajdonlás és az élettartam, az a parancsok határán ritkán kerül elő, és ha előkerül, a fordító szól.

== A szavak

A könyv magyar szavakat használ, ahol van jó. Az első előforduláskor az angol is ott áll, mert a leírásban és a hibaüzenetben azzal találkozol. Magyarul ugyanis nincs hivatalos leírás. A 121 törzslapból japánul 118 készült el, kínaiul 100, spanyolul 16, és a spanyolból épp a biztonságról szóló tizenegy hiányzik~#hiv(74).

#tabla([Tíz szó, amely végig előkerül], ([magyarul], [angolul], [mit jelent],), (([mag], [core], [a Rust-program, minden joggal],), ([webnézet], [webview], [a rendszer böngészője, ablakba ágyazva],), ([felület], [frontend], [a weblap, amelyet a webnézet mutat],), ([parancs], [command], [a felületről hívható Rust-függvény],), ([esemény, csatorna], [event, channel], [üzenet a magból a felületnek],), ([állapot], [state], [a mag közös adata, amelyet a parancsok elérnek],), ([engedély], [permission], [egy parancs vagy parancscsoport megnyitása],), ([hatókör], [scope], [az engedély határa: melyik mappa, melyik cím],), ([jogosítvány], [capability], [melyik ablak melyik engedélyeket kapja],), ([csomag], [bundle], [a telepíthető végtermék],),), (32.17, 27.97, 65.87,), egyben: true)

#place.flush()
#biz((("1.1", [A Tauri-program nem tartalmaz böngészőmotort, a rendszerét használja.]), ("1.2", [A mag és a webnézet külön folyamat.]), ("1.3", [A bővítmények parancsai alapból tiltottak.]), ("1.4", [A saját parancsok alapból minden helyi ablakból hívhatók, amíg a fordítási lépésben fel nem soroljuk őket.]),), (("1.5", [Üres lapnál a memóriaelőny az Electronnal szemben kisebb, mint a lemezen: ezen a gépen másfélszeres, nem hatvanszoros.]),), (("1.6", [Meddig marad előny, hogy a böngészőt más frissíti?]), ("1.7", [Mi történik azokkal a gépekkel, amelyeket a gyártójuk már nem frissít?]),))

#place.flush()
#fejezet(2, "Honnan jött", [A projektet először Protonnak hívták, mert a szerzői össze akartak veszni az Electronnal. A név foglalt volt, ezért egy kettőscsillagról nevezték el.], c: uveg)
Weblapból programot csinálni régi ötlet. 1999-⁠ben az Internet Explorer ötös változata olyan fájlt is el tudott indítani, amelynek a belseje közönséges HTML volt, a jogai viszont egy programéi~#hiv(13). HTA volt a neve, és pontosan azt a hibát hordozta, amellyel ez a szakma azóta küzd: a lap mindent megtehetett, amit a felhasználó. A kártevők írói máig kihasználják.

#kep("/03_KEPEK_RENDEREK/fotok/webszerver.jpg", 126mm, "2.1", [Tim Berners-Lee NeXT-gépe, az első webkiszolgáló, a CERN kiállításán. A rajta lévő cédula arra kér mindenkit, hogy ne kapcsolja ki.], vag: 81.0mm)

2008-⁠ban egy kanadai kis cég telefonra vitte át a gondolatot. A PhoneGap a rendszer böngészőjét nyitotta meg, és hidat adott hozzá a kamerához, a névjegyekhez, a fájlokhoz. Három év múlva az Adobe megvette, a kód pedig Apache Cordova néven él tovább~#hiv(1). 2011-⁠ben indult a node-webkit, amely később már egész böngészőt csomagolt a program mellé~#hiv(81). A GitHub szövegszerkesztőjéhez, az Atomhoz 2013-⁠ban ugyanezen az úton készült az Atom Shell. Ezt 2015-⁠ben átnevezték Electronra~#hiv(10).

== Két út

A két megoldás között azóta is ugyanaz a vita folyik. Aki böngészőt csomagol a program mellé, az pontosan tudja, mi fog futni, mert ő tette oda. Cserébe minden példány száz megabájtoknál kezdődik, és a böngésző biztonsági javítását is neki kell kiadnia. Aki a rendszer böngészőjét használja, annak könnyű a csomagja, és mások javítják a motort. Cserébe sosem tudja, pontosan milyen motort kap.

A Tauri a második úton jár, és kettőt tesz hozzá: a mag Rust, a hídon pedig kapu áll, amely a bővítmények parancsai előtt alapból zárva van. A nyelvet egyébként a szerzője gombáról nevezte el. A rozsdagombák, mondta Graydon Hoare, a túlélésre vannak túlméretezve~#hiv(76).

== A név

A tár első bemutatkozó lapja 2019. július 13-⁠án még Protonról beszél, augusztus 14-⁠én írták át Taurira~#hiv(73). Az okát szeptemberben mondták el~#hiv(75). A részecskék nevét addigra más JavaScript-projektek elvitték, ezért csillagokkal folytatták. A választott név a kettőscsillagokra utal: két égitest, amely egymás körül kering, és együtt ad egyetlen fénypontot. Az emblémát egy valódi párról mintázták. Ez a théta Tauri a Bika csillagképben, a Hyadok nevű nyílthalmazban.

#keppar(("/03_KEPEK_RENDEREK/fotok/hyadok.jpg", 57.4mm, "2.2", [A Hyadok a Bika csillagképben. Ezt a felvételt nézték a tervezők, amikor a théta Tauriról emblémát rajzoltak.]), ("/03_KEPEK_RENDEREK/fotok/bika.jpg", 63.6mm, "2.3", [A Bika egy 1825 körüli londoni csillagképkártyán, Sidney Hall metszetén.]))

== Az út a kettesig

A csomag első kiadása 2019. november 27-⁠én került ki. Az eleje kísérletezés volt: a lapot többnyire kis beépített kiszolgáló szolgáltatta ki a program saját gépén, a webnézetet pedig egy kész könyvtár kezelte. 2021 februárjában mindkettőt lecserélték. A webnézethez saját réteget írtak, ez a WRY, a kiszolgáló helyére pedig saját protokoll került~#hiv(72). A lap azóta nem a hálózaton jön, hanem egyenesen a programból.

#kep("/02_ILLUSZTRACIOK/idovonal.svg", 126.0mm, "2.4", [A Tauri kiadásai és a nyilvános biztonsági közlemények 2019 és 2026 között. A közlemények többsége kiadás után pár nappal jelent meg, a javítással együtt.])

Az 1.0 2022 júniusában jelent meg, külső biztonsági vizsgálat után~#hiv(68). A következő két évben szinte mindent átépítettek, amit a program és a rendszer határán lehetett. A 2.0 2024. október 2-⁠án jött ki, jó fél évvel a korábban közölt terv után, és az első vizsgálat mellé kapott egy másodikat is~#hiv(70).

#tabla([Mi változott az egyes és a kettes között], ([egyes], [kettes],), (([közös engedélylista az egész programnak], [engedély ablakonként, hatókörrel],), ([minden üzenet JSON], [nyers bájt is átküldhető, egyedi protokollon],), ([fájl, párbeszédablak, értesítés a magban], [külön bővítményekben],), ([csak asztali gép], [iOS és Android is],), ([az eseményeket mindenki hallja], [az esemény címezhető (erről a kilencedik fejezetben kiderül, mit ér)],),), (51.11, 74.89,), egyben: true)

Azóta tizenhárom alkiadás jött, átlagosan kéthavonta. 2026 szeptemberében megjelent a hármas első alfája is, abban már maga a webnézet is cserélhető alkatrész.

== Ki tartja kézben

A név és az embléma jogai egy holland alapítvány, a Commons Conservancy ernyője alatt működő programnál vannak~#hiv(71). A fejlesztés hivatalos partnere 2023 óta a CrabNebula nevű cég, amelynek első munkatársai nagyrészt a Tauri önkéntesei közül kerültek ki~#hiv(8). 2024-⁠ben 2870 munkaórát adtak a kettes kiadáshoz~#hiv(70). A vizsgálatokat a szintén holland Radically Open Security végezte, a másodikat az NLnet alapítvány fizette~#hiv(19).

A kód kettős licencű, MIT vagy Apache 2.0, tehát zárt termékben is használható. A név viszont védjegy. Aki Taurit használ, leírhatja, hogy azt használja. Az emblémát a saját terméke jeleként nem teheti ki, és könyvet sem árulhat a névvel külön engedély nélkül~#hiv(44).

#place.flush()
#biz((("2.1", [A Tauri első csomagja 2019. november 27-⁠én, az 1.0 2022 júniusában, a 2.0 2024. október 2-⁠án jelent meg.]), ("2.2", [A WRY 2021 februárja óta a keret webnézete.]), ("2.3", [Mindkét nagy kiadást külső biztonsági vizsgálat előzte meg.]),), (("2.4", [A rendszer böngészőjére épülő megoldások hátránya nem a méret vagy a sebesség, hanem az, hogy a motor változata kicsúszik a fejlesztő kezéből.]),), (("2.5", [Fennmarad-⁠e a két út közötti különbség, ha a hármas kiadásban a saját böngésző is választható?]),))

#place.flush()
#fejezet(3, "Három rendszer, három motor", [A felületed legalább három böngészőben fog futni, és egyiknek sem te választod meg a változatát.], c: uveg)
#kep("/03_KEPEK_RENDEREK/fotok/uvegfuvo.jpg", 126mm, "3.1", [Üvegműhely New Yorkban. Az anyag ugyanaz, mégis minden kemencéből kicsit más ablak kerül ki.], vag: 76.1mm)

#kep("/02_ILLUSZTRACIOK/motorok.svg", 126.0mm, "3.2", [Melyik rendszeren mi rajzolja a felületet, milyen motorral, és ki frissíti.])

Windowson a WebView2 rajzol, vagyis az Edge belseje. Ez Chromium, és magától frissül, a böngészővel egy ütemben. Windows 11-⁠en gyárilag ott van, a régebbi rendszeren a telepítő gondoskodik róla~#hiv(48). macOS-en a WKWebView, vagyis a Safari motorja. Ez a rendszer része, és csak a rendszerrel frissül: aki nem telepíti az új macOS-t, annak a webnézete is régi marad. Linuxon a WebKitGTK, ugyanaz a WebKit, de a terjesztés csomagjaként, annyi idős változatban, amennyit a terjesztés ad.

Az első szabály: #emph[ne azt kérdezd, melyik böngésző ez, hanem azt, hogy tudja-⁠e, ami kell.] A böngésző azonosítójából úgysem derül ki: a macOS webnézete ma is azt állítja, hogy Intel gépen, hat éve kiadott rendszeren fut.

== Megkérdeztem a motort

A mérőprogram egy valódi Tauri-ablakból próbált végig ötvenhat webes képességet, macOS 27.3 alatt. A meglepetés az volt, mennyi minden van meg. Konténer-lekérdezés, #kod(":has()"), horgonyzás, felugró réteg, nézetváltás, WebGPU, WebCodecs, saját fájlrendszer, #kod("Temporal"): mind működött, a képformátumok közül a WebP, az AVIF és a JPEG XL is. Pár éve ezek többségéhez még pótló kód kellett. Ami hiányzott, abban rendszer van.

#tabla([Ami a macOS webnézetében nem volt meg, és mi pótolja], ([képesség], [Chromiumban], [mit tegyél helyette],), (([fájlválasztó API (#kod("show", "Open", "File", "Picker"))], [86 óta], [párbeszéd-bővítmény, a hatókör is ott dől el],), ([soros port, USB, Bluetooth, HID, MIDI, akkumulátor], [38–89 óta], [Rust-csomag a magban, saját parancs mögött],), ([telepített betűk listája], [103 óta], [Rust-csomag vagy lemondás],), ([színfelszedő (#kod("EyeDropper"))], [95 óta], [a rendszer saját eszköze],), ([üresjárati időzítés (#kod("request", "Idle", "Callback"))], [47 óta], [#kod("setTimeout"), vagy a munka a magba],), ([közös memória (#kod("Shared", "Array", "Buffer"))], [van, fejléccel], [itt a fejléc nem elég, a nagy számolást vidd a magba],),), (50.57, 23.42, 52.02,), egyben: true)

A hiányzó elemek szinte mind eszközhöz vagy fájlhoz nyúlnának. A WebKit fejlesztői ezeket a weben szándékosan nem adják meg, mert a felhasználó követésére is jók~#hiv(79). Tauriban viszont ez nem baj, hanem a dolgok rendje: ami a géphez nyúl, annak úgyis a magban a helye, engedéllyel. A Chromium oszlopát a Mozilla nyilvános összehasonlító adataiból vettem~#hiv(16).

A közös memóriát egy apró próbaprogrammal külön is megnéztem. A két elkülönítő fejléccel #kod("http://", "localhost") alatt megjelent, #kod("tauri://", "localhost") alatt nem. Aki erre épít, annak a programja macOS-en fejlesztés közben működik, csomagolva elromlik. A WebAssembly közös memóriája viszont itt is átadható volt egy háttérszálnak.

== Más a cím

A lapnak minden rendszeren van eredete, vagyis címe, és ez nem egyforma. macOS-en és Linuxon #kod("tauri://", "localhost"), Windowson és Androidon #kod("http://", "tauri.", "localhost")~#hiv(65). Ez akkor számít, ha a felület tárol valamit. A #kod("localStorage"), az IndexedDB és a sütik az eredethez tartoznak. Aki az egyesből úgy áll át a kettesre, hogy nem figyel erre, annak Windowson eltűnnek a felhasználói adatai, mert megváltozott a cím~#hiv(46).

#doboz([Csapda], [Fontos adatot ne a webnézet tárolójában tarts. A rendszer törölheti, a cím megváltozhat, és mentést sem lehet róla rendesen készíteni. A Cédula mindent a mag oldalán, saját mappában tárol.])

== Linuxon a legnehezebb

Ott nem egy Linux van, hanem sok. A Tauri a WebKitGTK 4.1-⁠es felületére épül, és ez az Ubuntu 22.04-⁠ben jelent meg, tehát annál régebbi rendszerre nem lehet fordítani~#hiv(25). A csomagot a legrégebbi támogatni kívánt rendszeren kell elkészíteni, mert a C-könyvtár csak előre kompatibilis, visszafelé nem.

Külön fejezet a képernyőkártya. NVIDIA-kártyával a WebKitGTK gyorsított rajzolása időről időre üres vagy villogó ablakot ad. A leírás négy kerülőutat sorol fel, és a sorrend számít: az elsők megtartják a gyors rajzolást~#hiv(35). A #kod("WEBKIT_", "DISABLE_", "DMABUF_", "RENDERER=", "1") csak a harmadik, mert azt már feladja. Ne kapcsold be mindenkinél, inkább írd bele a súgóba.

#doboz([Ahogyan ezt tudom], [A Windowsról és a Linuxról szóló részek a hivatalos leírásból valók, a macOS-ről szólók saját próbából.])

#lepesek([Motorpróba, mielőtt nekiállsz], ([Írd össze, melyik tíz webes képességre épít a felületed.], [Keresd meg mindet az összehasonlító táblázatban.], [A legrégebbi támogatott rendszer számítson, ne a sajátod.], [Ami hiányzik: pótló kód, bővítmény vagy lemondás?], [Állítsd be ugyanezt a célt a felület fordítójában is.], [Nézd meg a kész programot mindhárom rendszeren.],))

A Cédula Vite-tel készül, és a beállításában három cél áll egymás mellett: a nyelv 2022-⁠es állapota, a Safari 16 és a Chrome 111. A fordító ebből tudja, mit kell régebbi nyelvre átírnia. A hiányzó képességek pótlása a te dolgod.

#place.flush()
#biz((("3.1", [Windowson Chromium, macOS-en és Linuxon WebKit rajzolja a felületet.]), ("3.2", [A macOS webnézete csak a rendszerrel együtt frissül.]), ("3.3", [A lap eredete rendszerenként eltér, ezért a webes tároló nem hordozható.]), ("3.4", [A soros port, az USB, a Bluetooth és a fájlválasztó API a WebKitből hiányzik.]),), (("3.5", [Ha a felület a két évvel ezelőtti Safariban működik, a másik kettőben is működni fog.]),), (("3.6", [Mennyi ideig kap még új WebKitet egy átlagos linuxos gép?]), ("3.7", [Megszűnik-⁠e valaha a gyorsított rajzolás hibája NVIDIA-kártyán?]),))

#place.flush()
#fejezet(4, "Az első program", [Kilenc fájl, 139 sor, és van egy ablakod, amelyben a gomb Rust-függvényt hív. A felét nem is neked kell megírni.], c: uveg)
A legtöbb leírás a generátorral kezdi, és azzal is érdemes dolgozni. Itt viszont kézzel rakjuk össze a legkisebb programot, mert a generált projektben elvész, melyik fájl mire való. A generátorhoz a fejezet végén visszatérünk.

#kep("/03_KEPEK_RENDEREK/ablak_elso_all.jpg", 79.0mm, "4.1", [A kész program. A mondatot a Rust-oldal rakta össze, a lap csak kiírta.])

== Ami kell hozzá

#tabla([Mit kell telepíteni], ([rendszer], [kell], [megjegyzés],), (([mindegyik], [Rust, a rustup telepítővel], [legalább 1.92, a 2.13 ennyit kér],), ([macOS], [#kod("xcode-", "select --", "install")], [az asztali programhoz elég, a teljes Xcode csak iOS-hez kell],), ([Windows], [a C++ fordítóeszközök és a WebView2], [a WebView2 a Windows 11-⁠ben már benne van],), ([Linux], [#kod("libwebkit2gtk-", "4.", "1-", "dev") és társai], [a pontos lista terjesztésenként más],), ([ha van csomagolód], [Node vagy más futtató], [ehhez a fejezethez még nem kell],),), (24.41, 41.06, 60.53,), egyben: true)

A pontos parancsokat az előfeltételek lapja sorolja fel, terjesztésenként~#hiv(39). Ott még mindig a Windows 7 az alsó határ, pedig a 2.12 óta azon már nem fut a Tauri~#hiv(64). A leírás ilyen helyeken öregszik: a kiadási jegyzék frissebb nála.

== A mag

#kodlap([A mag teljes kódja.], [A #kod("#[tauri::", "command]") sor teszi a függvényt hívhatóvá.], "elso/src-tauri/src/lib.rs", false, ((0, (("c", "/// Köszönés; az üres név hiba."), )), (0, (("a", "#[tauri::command]"), )), (0, (("k", "fn "), ("f", "koszon"), ("", "(nev: "), ("k", "&"), ("t", "str"), ("", ") -> "), ("t", "Result"), ("", "<"), ("t", "String"), ("", ", "), ("t", "String"), ("", "> {"), )), (4, (("k", "    let "), ("", "nev = nev.trim();"), )), (4, (("k", "    if "), ("", "nev.is_empty() {"), )), (8, (("k", "        return "), ("t", "Err"), ("", "("), ("s", "\"A név üres.\""), ("", ".into());"), )), (4, (("", "    }"), )), (4, (("t", "    Ok"), ("", "("), ("f", "format!"), ("", "("), ("s", "\"Szervusz, {nev}! Ezt a Rust írta.\""), ("", "))"), )), (0, (("", "}"), )), (0, ()), (0, (("a", "#[cfg_attr(mobile, tauri::mobile_entry_point)]"), )), (0, (("k", "pub fn "), ("f", "run"), ("", "() {"), )), (4, (("", "    tauri::Builder::default()"), )), (8, (("", "        .invoke_handler(tauri::generate_handler![koszon])"), )), (8, (("", "        .run(tauri::generate_context!())"), )), (8, (("", "        .expect("), ("s", "\"a program nem indult el\""), ("", ");"), )), (0, (("", "}"), )),))

Tizenhét sor, és három dolog történik benne. A #kod("koszon") közönséges függvény, a fölé írt sortól lett parancs. A #kod("generate_", "handler!") felsorolja, mit hívhat a felület: ami innen kimarad, az nem létezik. A #kod("generate_", "context!") pedig fordításkor beolvassa a beállítófájlt, és beépíti a lapot a programba.

A #kod("main.rs") ennyi: #kod("elso_", "lib::", "run()"). Azért van külön, mert telefonon nincs #kod("main"), ott a rendszer könyvtárként tölti be a programot.

#doboz([Csapda], [A #kod("lib.rs")-be írt parancs nem lehet #kod("pub"). A makró ugyanis egy azonos nevű segédet is létrehoz mellé, és a kettő összeütközik: E0255. Más modulban viszont kötelező a #kod("pub").])

== A lap

#kodlap([A felület kódja.], [Az invoke neve és kulcsa a Rust-függvény neve és paramétere.], "elso/felulet/fo.js", false, ((0, (("k", "const "), ("", "{ invoke } = "), ("t", "window"), ("", ".__TAURI__.core;"), )), (0, ()), (0, (("k", "const "), ("", "urlap = "), ("t", "document"), ("", ".querySelector("), ("s", "\"#urlap\""), ("", ");"), )), (0, (("k", "const "), ("", "nev = "), ("t", "document"), ("", ".querySelector("), ("s", "\"#nev\""), ("", ");"), )), (0, (("k", "const "), ("", "valasz = "), ("t", "document"), ("", ".querySelector("), ("s", "\"#valasz\""), ("", ");"), )), (0, ()), (0, (("", "urlap.addEventListener("), ("s", "\"submit\""), ("", ", "), ("k", "async "), ("", "(esemeny) => {"), )), (2, (("", "  esemeny.preventDefault();"), )), (2, (("k", "  try "), ("", "{"), )), (4, (("", "    valasz.textContent = "), ("k", "await "), ("", "invoke("), ("s", "\"koszon\""), ("", ", { nev: nev.value });"), )), (2, (("", "  } "), ("k", "catch "), ("", "(hiba) {"), )), (4, (("", "    valasz.textContent = "), ("s", "`Hiba: ${"), ("", "hiba"), ("s", "}`"), ("", ";"), )), (2, (("", "  }"), )), (0, (("", "});"), )),))

A hívás ígérettel tér vissza. Ha a függvény #kod("Ok") értéket adott, az ígéret teljesül. Ha #kod("Err") értéket, akkor elutasít, és a hiba szövege a #kod("catch") ágba érkezik. Az üres névre ezért nem kell külön protokoll: a Rust hibája JavaScript-hiba lesz.

Itt nincs csomagoló és nincs npm, ezért a #kod("window.", "__", "TAURI_", "_") objektumon át érjük el a hidat. Ezt a #kod("with", "Global", "Tauri") beállítás teszi oda. Kényelmes, de nagyobb programban ne maradjon így: importtal a szerkesztő is tudja, mit hívsz, és a felesleges rész kimarad a csomagból.

== A beállítófájl

#kodlap([A legkisebb értelmes beállítás.], [A csp sort a generált projekt null értékkel adja, ezt írd át elsőnek.], "elso/src-tauri/tauri.conf.json", false, ((0, (("", "{"), )), (2, (("k", "  \"$schema\""), ("", ": "), ("s", "\"https://schema.tauri.app/config/2\""), ("", ","), )), (2, (("k", "  \"productName\""), ("", ": "), ("s", "\"Első\""), ("", ","), )), (2, (("k", "  \"version\""), ("", ": "), ("s", "\"0.1.0\""), ("", ","), )), (2, (("k", "  \"identifier\""), ("", ": "), ("s", "\"hu.pelda.elso\""), ("", ","), )), (2, (("k", "  \"build\""), ("", ": {"), )), (4, (("k", "    \"frontendDist\""), ("", ": "), ("s", "\"../felulet\""), )), (2, (("", "  },"), )), (2, (("k", "  \"app\""), ("", ": {"), )), (4, (("k", "    \"withGlobalTauri\""), ("", ": "), ("n", "true"), ("", ","), )), (4, (("k", "    \"windows\""), ("", ": [{ "), ("k", "\"title\""), ("", ": "), ("s", "\"Első\""), ("", ", "), ("k", "\"width\""), ("", ": "), ("n", "560"), ("", ", "), ("k", "\"height\""), ("", ": "), ("n", "300 "), ("", "}],"), )), (4, (("k", "    \"security\""), ("", ": {"), )), (6, (("k", "      \"csp\""), ("", ": "), ("s", "\"default-src 'self'; connect-src ipc: http://ipc.localhost\""), )), (4, (("", "    }"), )), (2, (("", "  },"), )), (2, (("k", "  \"bundle\""), ("", ": {"), )), (4, (("k", "    \"active\""), ("", ": "), ("n", "true"), ("", ","), )), (4, (("k", "    \"targets\""), ("", ": "), ("s", "\"all\""), ("", ","), )), (4, (("k", "    \"icon\""), ("", ": ["), ("s", "\"icons/32x32.png\""), ("", ", "), ("s", "\"icons/128x128.png\""), ("", ", "), ("s", "\"icons/128x128@2x.png\""), ("", ", "), ("s", "\"icons/icon.icns\""), ("", ", "), ("s", "\"icons/icon.ico\""), ("", "]"), )), (2, (("", "  }"), )), (0, (("", "}"), )),))

Az #kod("identifier") a program neve a rendszer szemében. Erről kapja a nevét az adatmappa, ehhez kötődik az aláírás és a telepítő. Kiadás után ne változtasd meg, mert a felhasználó adatai a régi névnél maradnak. A #kod("com.tauri.dev") a sablon értéke, a csomagoló nem is engedi ki a kapun.

A #kod("csp") a lap szabályzata. Azt mondja: minden a saját csomagból jöjjön, és csak a híddal szabad beszélni. A tizennegyedik fejezet szól róla.

== Indítás

#kodlap([Fejlesztés közben.], [A második sor a kész csomagot készíti el.], "", true, ((0, (("k", "$ "), ("", "cargo install tauri-cli --locked"), )), (0, (("k", "$ "), ("", "cargo tauri dev"), )), (0, (("k", "$ "), ("", "cargo tauri build"), )),))

Az első fordítás lassú. A generált sablon első kiadási fordítása ezen a gépen 3 perc 4 másodpercig tartott, és a munkamappa majdnem egy gigabájtra nőtt. Utána már csak a saját kódod fordul újra, a Cédulánál ez próbamódban pár másodperc, kiadáskor 49. Ha kevés a hely, a #kod("target") mappa bármikor törölhető.

A #kod("dev") parancs figyeli a fájlokat. Ha Rust-fájl változik, újrafordít és újraindítja a programot. Ha a felület változik, és van fejlesztői kiszolgálód, a lap magától cserélődik, a mag megszakítás nélkül fut tovább.

== A generátor

#kodlap([A hivatalos sablon; kérdésekre választ, aztán letesz egy kész projektet.], none, "", true, ((0, (("k", "$ "), ("", "npm create tauri-app@latest"), )),))

Tíznél több felületi keretrendszerhez van sablonja. A 4.7.5-⁠ös változat TypeScriptes sablonját végignéztem, és három helyen átírnám, mielőtt bármi mást csinálnál vele.

#lepesek([Mit írj át a friss sablonban], ([A #kod("csp") értéke #kod("null"). Írj a helyére valódi szabályzatot, például a fentit.], [Az azonosító legyen a saját tartományod visszafelé, ékezet és aláhúzás nélkül.], [A #kod("with", "Global", "Tauri") legyen hamis, ha van csomagolód és importálni tudsz.], [A jogosítványfájlból töröld, amit nem hívsz.], [A build.rs fájlba írd be a saját parancsaid listáját. A tizenharmadik fejezet mutatja meg, miért.],))

Az első helyen nem véletlenül áll a #kod("csp"). 32 kész programot néztem át, 18-⁠ban maradt benne a #kod("null"). A lap ott bárhonnan betölthet kódot, és ezt senki nem döntötte el, csak ott maradt.

A jó hír, hogy a kiadási beállítás már benne van a sablonban. Az a pár sor a #kod("Cargo.toml") végén a program méretét kilencről négy megabájtra viszi le. A huszonkettedik fejezet megmutatja, melyik sor mennyit ér.

#place.flush()
#biz((("4.1", [A legkisebb működő Tauri-program kilenc fájl, és a felület oldalán nem kell hozzá se Node, se csomagoló.]), ("4.2", [A parancs egy függvény és a fölé írt makró.]), ("4.3", [A felület a függvény nevével és paramétereinek nevével hív.]), ("4.4", [A Rust #kod("Err") értéke a felületen elutasított ígéret.]),), (("4.5", [A generált sablon biztonsági beállításait a többség nem írja át: 32 átnézett programból 18-⁠ban maradt #kod("null") a tartalombiztonsági szabályzat.]),), (("4.6", [Mikor lesz a sablonban valódi szabályzat a #kod("null") helyén?]),))

#place.flush()
#fejezet(5, "A beállítófájl", [A tauri.conf.json több mint háromszáz kulcsot ismer. A Cédulában harmincegy van beállítva, és abból is tizenkettő a csomagolásé.], c: uveg)
A fájl öt nagy részből áll, és mindegyik másnak szól: egy a fordítónak, egy a futó programnak, egy a csomagolónak, egy a bővítményeknek, és van néhány sor az egésznek.

#tabla([A beállítófájl részei], ([rész], [kinek szól], [mi van benne],), (([felső szint], [mindenkinek], [név, változat, azonosító],), ([#kod("build")], [a parancssori eszköznek], [hol a felület, mit futtasson előtte],), ([#kod("app")], [a futó programnak], [ablakok, biztonság, tálcaikon],), ([#kod("bundle")], [a csomagolónak], [célok, ikonok, aláírás, mellékelt fájlok],), ([#kod("plugins")], [a bővítményeknek], [mindegyiknek a saját kulcsa],),), (24.07, 40.94, 60.98,), egyben: true)

#kodlap([A Cédula build szakasza.], [Fejlesztéskor a helyi kiszolgáló, kiadáskor a dist mappa a felület.], "cedula/src-tauri/tauri.conf.json", false, ((0, (("k", "\"build\""), ("", ": {"), )), (2, (("k", "  \"beforeDevCommand\""), ("", ": "), ("s", "\"npm run dev\""), ("", ","), )), (2, (("k", "  \"devUrl\""), ("", ": "), ("s", "\"http://localhost:1420\""), ("", ","), )), (2, (("k", "  \"beforeBuildCommand\""), ("", ": "), ("s", "\"npm run build\""), ("", ","), )), (2, (("k", "  \"frontendDist\""), ("", ": "), ("s", "\"../dist\""), ("", ","), )), (2, (("k", "  \"removeUnusedCommands\""), ("", ": "), ("n", "true"), )), (0, (("", "}"), )),))

A #kod("devUrl") és a #kod("frontendDist") ugyanannak a két arca. #kod("tauri dev") alatt a lap a helyi kiszolgálóról jön, ezért cserélődik azonnal. #kod("tauri build") alatt a kész fájlok bekerülnek a programba, és onnan szolgálja ki őket a mag. A két állapot között a lap címe is más, ezért ami fejlesztéskor működik, azt kiadásban is ki kell próbálni.

#doboz([Csapda], [A #kod("frontendDist") mappában minden fájl belekerül a programba. Ha a projekt gyökerére mutat, akkor a #kod("node_modules") és a #kod(".env") is. Mindig külön, üres kimeneti mappára mutasson.])

== Hogyan rakódik össze

Rendszerenként külön fájlt is írhatsz: #kod("tauri.", "macos.", "conf.", "json"), #kod("tauri.", "windows.", "conf.", "json"), és így tovább. A parancssorban a #kod("--config") kapcsolóval jöhet még egy. Ezek nem egymás mellé kerülnek, hanem egymásra, és ennek pontos szabálya van~#hiv(11).

#kep("/02_ILLUSZTRACIOK/osszefesules.svg", 126.0mm, "5.1", [Az összefésülés szabálya. Az objektum kulcsonként olvad össze, a tömb egészben cserélődik, a null töröl.])

A tömb szabálya szokott meglepetést okozni. Az #kod("app.windows") tömb. Aki a macOS-fájlba csak annyit ír, hogy ott legyen átlátszó a címsor, az a többi ablakbeállítást is elveszti, mert az egész tömböt kicserélte. Ismételd meg a teljes elemet.

#kodlap([tauri.macos.conf.json: a teljes ablakleírás kell, nem csak az eltérés.], none, "", false, ((0, (("", "{"), )), (2, (("k", "  \"app\""), ("", ": {"), )), (4, (("k", "    \"windows\""), ("", ": ["), )), (6, (("", "      {"), )), (8, (("k", "        \"title\""), ("", ": "), ("s", "\"Cédula\""), ("", ","), )), (8, (("k", "        \"width\""), ("", ": "), ("n", "920"), ("", ","), )), (8, (("k", "        \"height\""), ("", ": "), ("n", "600"), ("", ","), )), (8, (("k", "        \"minWidth\""), ("", ": "), ("n", "640"), ("", ","), )), (8, (("k", "        \"minHeight\""), ("", ": "), ("n", "420"), ("", ","), )), (8, (("k", "        \"titleBarStyle\""), ("", ": "), ("s", "\"Overlay\""), )), (6, (("", "      }"), )), (4, (("", "    ]"), )), (2, (("", "  }"), )), (0, (("", "}"), )),))

== Egy változatszám legyen

Három helyen szokott állni: a #kod("tauri.", "conf.", "json"), a #kod("Cargo.toml") és a #kod("package.json") fájlban. Kettőt el lehet hagyni. Ha a beállítófájlban nincs #kod("version"), a Tauri a #kod("Cargo.toml") számát veszi~#hiv(29). Ha pedig a #kod("version") helyén egy #kod("package.json") útvonala áll, akkor abból olvas. Válassz egyet, a többit töröld: a frissítő ebből a számból dönt.

== A séma a barátod

A fájl első sora a sémára mutat, ettől a szerkesztő kiegészít és hibát jelez. Az ismeretlen kulcsot a parancssori eszköz is visszadobja, így az elgépelés nem marad néma. A jogosítványfájlokhoz a fordítás külön sémát készít a #kod("gen/schemas") mappába, a te parancsaiddal és bővítményeiddel. Ezért ajánlja fel a szerkesztő az #kod("allow-", "cedula-", "lista") jogot is.

JSON helyett JSON5 vagy TOML is lehet, külön kapcsolóval. Megjegyzést viszont a sima JSON-ba sem kell csempészni: a jogosítványnak van #kod("description") mezője, és azt a következő olvasó meg is látja.

== Ami nem ide való

Titok. A beállítófájl tartalma belekerül a programba, és a programból kiolvasható. Kulcs, jelszó, belső cím ne legyen benne. Az aláíráshoz szükséges adatokat környezeti változóból veszi az eszköz, a huszonnegyedik fejezet sorolja fel őket.

A felhasználó beállításai sem ide valók. A #kod("tauri.", "conf.", "json") a te döntéseidet tartalmazza, fordításkor. Amit a felhasználó állít, az futás közben változik, és az adatmappában a helye.

#kodlap([A felhasználó beállításai külön fájlban.], [A sérült fájl nem ok arra, hogy a program ne induljon el.], "cedula/src-tauri/src/beallitas.rs", false, ((0, (("c", "/// Hiányzó vagy sérült fájl esetén az alapértékek érvényesek."), )), (0, (("k", "pub fn "), ("f", "olvas"), ("", "(ut: "), ("k", "&"), ("t", "Path"), ("", ") -> "), ("t", "Beallitas "), ("", "{"), )), (4, (("k", "    let "), ("t", "Ok"), ("", "(szoveg) = std::fs::read_to_string(ut) "), ("k", "else "), ("", "{"), )), (8, (("k", "        return "), ("", "Beallitas::default();"), )), (4, (("", "    };"), )), (4, (("", "    serde_json::from_str(&szoveg).unwrap_or_else(|h| {"), )), (8, (("", "        log::warn!("), ("s", "\"sérült beállítófájl: {h}\""), ("", ");"), )), (8, (("", "        Beallitas::default()"), )), (4, (("", "    })"), )), (0, (("", "}"), )), (0, ()), (0, (("c", "/// Előbb melléír, aztán átnevez: félbeszakadt írás nem rontja el a régit."), )), (0, (("k", "pub fn "), ("f", "ir"), ("", "(ut: "), ("k", "&"), ("t", "Path"), ("", ", b: "), ("k", "&"), ("t", "Beallitas"), ("", ") -> "), ("t", "Eredmeny"), ("", "<()> {"), )), (4, (("k", "    if let "), ("t", "Some"), ("", "(mappa) = ut.parent() {"), )), (8, (("", "        std::fs::create_dir_all(mappa)?;"), )), (4, (("", "    }"), )), (4, (("k", "    let "), ("", "uj: "), ("t", "PathBuf "), ("", "= ut.with_extension("), ("s", "\"uj\""), ("", ");"), )), (4, (("k", "    let "), ("", "szoveg ="), )), (8, (("", "        serde_json::to_vec_pretty(b).map_err(std::io::Error::other)?;"), )), (4, (("", "    std::fs::write(&uj, szoveg)?;"), )), (4, (("", "    std::fs::rename(&uj, ut)?;"), )), (4, (("t", "    Ok"), ("", "(())"), )), (0, (("", "}"), )),))

Két apróság van ebben, és mindkettő megér egy sort. Az olvasás sosem hibázik: ha a fájl hiányzik vagy tönkrement, az alapértékek jönnek. Az írás pedig előbb egy másik fájlba megy, és csak a végén nevezi át. Ha közben elmegy az áram, a régi beállítás épen marad.

== Hol laknak a fájlok

A mag megkérdezheti a rendszertől, hova való az adat. A #kod("path()") hívás rendszerenként más mappát ad, mindig a program azonosítójával a végén.

#tabla([A Cédula mappái a három rendszeren], ([mire], [macOS], [Windows], [Linux],), (([adat (#kod("app_data_dir"))], [#kod("~/", "Library/", "Application Support/")], [#kod("%APPDATA%")], [#kod("~/.", "local/", "share/")],), ([beállítás (#kod("app_", "config_", "dir"))], [#kod("~/", "Library/", "Application Support/")], [#kod("%APPDATA%")], [#kod("~/.config/")],), ([gyorsítótár (#kod("app_cache_dir"))], [#kod("~/", "Library/", "Caches/")], [#kod("%LOCALAPPDATA%")], [#kod("~/.cache/")],), ([napló (#kod("app_log_dir"))], [#kod("~/", "Library/", "Logs/")], [#kod("%LOCALAPPDATA%") és #kod("logs")], [#kod("~/.", "local/", "share/") és #kod("logs")],),), (32.24, 35.49, 28.58, 29.71,), egyben: true)

A gyorsítótárat a rendszer kiürítheti, tehát oda csak olyasmi kerüljön, amit újra elő tudsz állítani. macOS-en az adat és a beállítás ugyanabba a mappába esik, ezért a két fájlnak ne legyen azonos a neve.

#place.flush()
#biz((("5.1", [A rendszerenkénti beállítófájl az RFC 7396 szerint olvad az alapba, tehát a tömb egészben cserélődik.]), ("5.2", [A #kod("frontendDist") mappa teljes tartalma bekerül a programba.]), ("5.3", [Ha a beállítófájlban nincs változatszám, a #kod("Cargo.toml") száma él.]),), (("5.4", [A beállítófájl hibáinak nagy részét a séma már a szerkesztőben megmutatja, ezért az első sorát nem érdemes kitörölni.]),), (("5.5", [Áttér-⁠e a keret valaha olyan alapértékekre, amelyekhez a biztonságos beállítás kevesebb sorból áll, mint a laza?]),))

#place.flush()
#fejezet(6, "Mikor ne ezt válaszd", [Ugyanazt az üres lapot elindítottam Tauriban és Electronban is. A Tauri csomagja 63-⁠szor kisebb volt. Az indulás ideje ugyanannyi.], c: uveg)
A két keretet általában számokkal hasonlítják össze, és ezek a számok általában máséi. Megmértem ezen a gépen: ugyanaz a HTML-lap, ugyanaz az öt feladat, Tauri 2.13.1 és Electron 45.8.2 alatt.

#kep("/02_ILLUSZTRACIOK/osszevetes.svg", 126.0mm, "6.1", [Üres program a két keretben. Egy gép, macOS 27.3, Apple M2, 8 GB memória, 2026 decembere. Indulásnál 3 × 11 futás középértékei.])

#tabla([Ugyanaz a lap két keretben], ([mit], [Tauri], [Electron],), (([a program mérete], [4,2 MB], [266 MB],), ([indulás a kész lapig], [309–337 ms], [307–427 ms],), ([memória, üresen, nyugalomban], [61–64 MB], [88 MB],), ([folyamatok száma], [4], [4],), ([üres hívás a hídon, oda-vissza], [0,18 ms], [0,05 ms],), ([tíz megabájt a hídon], [3,5 ms], [5,8 ms],),), (66.08, 29.96, 29.96,), egyben: true)

A méret valódi különbség, és nagy. Az Electron az egész Chromiumot és a Node-ot viszi magával. A többi sorban viszont nincs csoda. Az indulás a mérési zajon belül egyforma. A memóriában harmadnyi az előny. Az üres hívás az Electronban a gyorsabb.

A projekt saját lapján 2022-⁠ben, az 1.0 idején más állt, Linuxról: 180 megabájt memória 462 helyett, és fele akkora indulási idő~#hiv(73). A táblázatot az 1.2-⁠es kiadásra levették. Nem biztos, hogy tévedtek: más rendszer, más évjárat. Az én számaim is erre a gépre és erre a hónapra szólnak.

#kep("/03_KEPEK_RENDEREK/fotok/merleg.jpg", 126mm, "6.2", [Tizedes mérleg. Aki két keretet hasonlít össze, annak is ugyanazt a súlyt kell mindkét serpenyőbe tennie.], vag: 81.0mm)

#doboz([Memóriát mérni nehéz], [A Tauri lapját rajzoló folyamatok nem a program gyerekei, hanem a rendszeréi. Aki csak a főfolyamatot nézi, az 31 megabájtot lát, és ezt írja a cikkébe. A teljes összeg a kétszerese. A sokat használt RSS mutató pedig a közös könyvtárakat minden folyamatnál újra beleszámolja. Itt a fizikai lábnyomot adtam össze, minden folyamatra.])

== Ami az Electron mellett szól

Egy motor. Ugyanaz a Chromium fut mindhárom rendszeren, és te döntöd el, melyik. Ha a felületed bonyolult rajzolás, hangfeldolgozás, videó vagy szövegszerkesztő, ez többet ér minden megtakarított megabájtnál. Nem kell régi WebKitre pótló kódot írni, és nem kell három rendszeren keresni ugyanazt a képhibát.

A Node. Ha a programod magja kész JavaScript-kód, npm-csomagokkal, akkor Tauriban vagy átírod Rustra, vagy mellékelt programként viszed magaddal a Node-ot. Az utóbbival elveszett a méretelőny.

A tapasztalat. Tizenhárom éve épül, óriási programok futnak rajta, és szinte minden kérdésedre van már válasz.

== Ami a Tauri mellett szól

A kapu. Az Electronban is lehet biztonságosan dolgozni, de ott neked kell felépítened. Itt a keret része: ablakonként megmondod, mit szabad, és a mag betartatja.

A mag nyelve. A Rust fordítója azokat a hibákat fogja meg, amelyek hosszú futás után szoktak előjönni.

A telefon. Ugyanabból a kódból iOS- és Android-program is készülhet, bár ez a rész még fiatalabb, a huszonhetedik fejezet szól róla.

És a méret, ott, ahol számít: lassú hálózaton, gyakori frissítésnél, sok gépre telepítve.

== A döntés

#kep("/02_ILLUSZTRACIOK/dontes.svg", 126.0mm, "6.3", [Öt kérdés, mielőtt keretet választasz.])

#tabla([Más utak, amelyekről érdemes tudni], ([megoldás], [mikor jobb],), (([weboldal, telepíthető alakban], [ha nem kell fájl, tálca, háttérmunka],), ([Electron], [ha a felület egyetlen motort kíván, vagy a mag Node],), ([natív felület (SwiftUI, WinUI, GTK)], [ha csak egy rendszer kell, és ott tökéleteset akarsz],), ([Flutter], [ha telefon az első, és nem baj, hogy nem HTML],), ([Qt], [ha nagy, régóta élő C++ kód van mögötte],), ([Rust saját felülettel (egui, Slint, Iced)], [ha eszköz készül, és nincs szükség webes felületre],),), (57.62, 68.38,), egyben: true)

A leggyakoribb rossz ok a Tauri mellett az, hogy „gyorsabb”. Az üres program itt nem indult gyorsabban, és a felületet ugyanaz a fajta böngészőmotor rajzolja. A saját programod akkor lesz gyorsabb, ha a nehéz munkát átviszed a magba. Erről a tizedik fejezetben vannak számok.

A leggyakoribb rossz ok ellene pedig az, hogy „nem tudok Rustul”. A Cédula parancsainak többsége négy-öt sor: átvesz, ellenőriz, továbbad. Ezt meg lehet tanulni menet közben.

#place.flush()
#biz((("6.1", [Ugyanaz az üres lap Tauriban 4,2, Electronban 266 megabájt.]), ("6.2", [Az indulás ideje ezen a gépen a mérési szóráson belül egyforma volt.]), ("6.3", [A memóriaigény Tauriban 61–64, Electronban 88 megabájt, minden folyamatot összeadva.]),), (("6.4", [Az Electron egységes motorja bonyolult felületnél többet ér, mint a kisebb csomag.]), ("6.5", [A Tauri mellett a legerősebb érv nem a sebesség, hanem az ablakonként szabályozott jog.]),), (("6.6", [Más gépen, más rendszeren mennyire térnek el ezek az arányok? Windowson a két motor ugyanaz a Chromium, ott a memóriaelőny kisebb is lehet.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Második rész], [A híd], 2, rozsda, ((7, [Parancsok]), (8, [Állapot és szálak]), (9, [Események és csatornák]), (10, [Mit bír a híd]), (11, [Típusok a két parton]),))

#fejezet(7, "Parancsok", [Egy kattintás és egy Rust-függvény között nyolc lépés van. Ebből kettőt írsz te, a többi elhalhat alattad.], c: rozsda)
#kep("/02_ILLUSZTRACIOK/hivas.svg", 126.0mm, "7.1", [Egy hívás útja a gombtól a függvényig és vissza. A számozott pontokon állhat meg, mindegyiknél más hibával.])

A hívás a lapon kezdődik. Az #kod("invoke") két véletlen számot sorsol: egyet a sikeres válasznak, egyet a hibának. Aztán közönséges webes kérést küld az #kod("ipc://", "localhost/", "cedula_", "letrehoz") címre, ahol a parancs neve az útvonal. Ez nem megy ki a hálózatra: a protokollt maga a program szolgálja ki.

A mag négyszer kérdez, mielőtt a függvényed szóhoz jutna. Jó-⁠e a hívókulcs, amelyet a lap indulásakor kapott? Honnan jött a hívás? Van-⁠e joga ennek az ablaknak ehhez a parancshoz? Olvashatók-⁠e az adatok a várt típussal? Ha bármelyikre nem a válasz, a függvény el sem indul.

#kep("/03_KEPEK_RENDEREK/fotok/morse.jpg", 126mm, "7.2", [Távíróbillentyű a Gotthard-vasút svájci vonalairól, 1900 tájáról. A jel itt is rövid, és a túloldalon kell belőle szót csinálni.], vag: 81.0mm)

== Egy valódi parancs

#kodlap([Új cédula.], [Négy sor munka: ellenőriz, tárol, szól, visszaad.], "cedula/src-tauri/src/parancsok.rs", false, ((0, (("a", "#[tauri::command]"), )), (0, (("k", "pub async fn "), ("f", "cedula_letrehoz"), ("", "<R: "), ("t", "Runtime"), ("", ">("), )), (4, (("", "    app: "), ("t", "AppHandle"), ("", "<R>,"), )), (4, (("", "    allapot: "), ("t", "State"), ("", "<'"), ("t", "_"), ("", ", Allapot>,"), )), (4, (("", "    vazlat: "), ("t", "Vazlat"), ("", ","), )), (0, (("", ") -> "), ("t", "Eredmeny"), ("", "<Cedula> {"), )), (4, (("k", "    let "), ("", "vazlat = vazlat.ellenoriz()?;"), )), (4, (("k", "    let "), ("", "c = zar(&allapot.tar).letrehoz(&vazlat)?;"), )), (4, (("", "    szol(&app, "), ("s", "\"letrejott\""), ("", ", "), ("t", "Some"), ("", "(c.id))?;"), )), (4, (("t", "    Ok"), ("", "(c)"), )), (0, (("", "}"), )),))

A paraméterek két forrásból jönnek. A #kod("vazlat") a laptól érkezik, JSON-ból. Az #kod("app") és az #kod("allapot") a keretrendszertől: ezeket a hívó nem látja, nem is küldheti. A típus dönti el, melyik honnan jön.

#tabla([Amit a keretrendszer magától odaad], ([paraméter], [mire való],), (([#kod("AppHandle")], [az egész program: események, ablakok, útvonalak],), ([#kod("State<'_, T>")], [amit a #kod("manage") hívással letettél],), ([#kod("WebviewWindow")], [az az ablak, ahonnan a hívás jött],), ([#kod("Channel<T>")], [visszafelé folyó üzenetek, a kilencedik fejezetben],), ([#kod("Request<'_>")], [a nyers kérés, fejlécekkel és törzzsel],), ([#kod("CommandScope"), #kod("GlobalScope")], [a jogosítványba írt hatókör],),), (47.60, 78.40,), egyben: true)

A felület oldalán a párja egyetlen sor. Az összes hívás egy fájlban van, a #kod("hid.ts")-ben, és a program többi része csak ezt ismeri. Ha átnevezel egy parancsot, egy helyen kell javítani.

#kodlap([A felület oldala.], [A kapcsos zárójelben a Rust-paraméter neve áll.], "cedula/src/hid.ts", false, ((0, (("k", "export const "), ("", "lista = (keresett: "), ("t", "string"), ("", ") =>"), )), (2, (("", "  invoke<Cedula[]>("), ("s", "\"cedula_lista\""), ("", ", { keresett });"), )), (0, ()), (0, (("k", "export const "), ("", "letrehoz = (vazlat: "), ("t", "Vazlat"), ("", ") =>"), )), (2, (("", "  invoke<Cedula>("), ("s", "\"cedula_letrehoz\""), ("", ", { vazlat });"), )), (0, ()), (0, (("k", "export const "), ("", "modosit = (id: "), ("t", "number"), ("", ", vazlat: "), ("t", "Vazlat"), ("", ") =>"), )), (2, (("", "  invoke<Cedula>("), ("s", "\"cedula_modosit\""), ("", ", { id, vazlat });"), )), (0, ()), (0, (("k", "export const "), ("", "torol = (id: "), ("t", "number"), ("", ") =>"), )), (2, (("", "  invoke<"), ("t", "boolean"), ("", ">("), ("s", "\"cedula_torol\""), ("", ", { id });"), )),))

A neveket a híd átírja: a Rust #kod("keresett_szo") paramétere a JavaScriptben #kod("keresettSzo"). Ha ezt nem szeretnéd, a parancs fölé írható, hogy #kod("rename_", "all = \"snake_", "case\""). A parancs nevét viszont nem írja át, az marad aláhúzásos.

== A hiba is adat

#kep("/03_KEPEK_RENDEREK/fotok/pragaposta.jpg", 126mm, "7.3", [A prágai főposta csarnoka. Minden ablaknak neve van, és a rossz címzés itt is visszajön.], vag: 81.0mm)

Egy #kod("Result<T, String>") elég az első napra. A másodikon már tudni akarod, hogy a cím volt-⁠e üres, vagy a lemez telt be, mert az egyiket a felhasználó javítja, a másikat nem. Ezért a Cédulának egyetlen hibatípusa van, és kétféleképpen beszél.

#kodlap([A felület rövid kódot és egy mondatot kap.], [A részlet a naplóba kerül.], "cedula/src-tauri/src/hiba.rs", false, ((0, (("k", "impl "), ("", "Hiba {"), )), (4, (("c", "    /// Rövid, állandó kód: erre építhet a felület."), )), (4, (("k", "    pub fn "), ("f", "kod"), ("", "(&"), ("t", "self"), ("", ") -> "), ("k", "&"), ("", "'"), ("t", "static str "), ("", "{"), )), (8, (("k", "        match "), ("t", "self "), ("", "{"), )), (12, (("t", "            Self"), ("", "::Ervenytelen(_) => "), ("s", "\"ervenytelen\""), ("", ","), )), (12, (("t", "            Self"), ("", "::NincsIlyen(_) => "), ("s", "\"nincs-ilyen\""), ("", ","), )), (12, (("", "            _ => "), ("s", "\"belso\""), ("", ","), )), (8, (("", "        }"), )), (4, (("", "    }"), )), (0, ()), (4, (("c", "    /// Amit a felhasználó láthat. A belső hiba részlete nem az."), )), (4, (("k", "    fn "), ("f", "uzenet"), ("", "(&"), ("t", "self"), ("", ") -> "), ("t", "String "), ("", "{"), )), (8, (("k", "        match "), ("t", "self "), ("", "{"), )), (12, (("t", "            Self"), ("", "::Ervenytelen(_) | "), ("t", "Self"), ("", "::NincsIlyen(_) => {"), )), (16, (("t", "                self"), ("", ".to_string()"), )), (12, (("", "            }"), )), (12, (("", "            _ => "), ("s", "\"Belső hiba történt, a részlet a naplóban van.\""), ("", ".into(),"), )), (8, (("", "        }"), )), (4, (("", "    }"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "impl "), ("", "Serialize "), ("k", "for "), ("", "Hiba {"), )), (4, (("k", "    fn "), ("f", "serialize"), ("", "<S: "), ("t", "Serializer"), ("", ">(&"), ("t", "self"), ("", ", s: "), ("t", "S"), ("", ") -> "), ("t", "Result"), ("", "<S::"), ("t", "Ok"), ("", ", S::Error> {"), )), (8, (("k", "        if "), ("t", "self"), ("", ".kod() == "), ("s", "\"belso\" "), ("", "{"), )), (12, (("", "            log::error!("), ("s", "\"{self}\""), ("", ");"), )), (8, (("", "        }"), )), (8, (("k", "        let mut "), ("", "ki = s.serialize_struct("), ("s", "\"Hiba\""), ("", ", "), ("n", "2"), ("", ")?;"), )), (8, (("", "        ki.serialize_field("), ("s", "\"kod\""), ("", ", "), ("t", "self"), ("", ".kod())?;"), )), (8, (("", "        ki.serialize_field("), ("s", "\"uzenet\""), ("", ", &"), ("t", "self"), ("", ".uzenet())?;"), )), (8, (("", "        ki.end()"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

A belső hiba szövegében ott lehet az adatbázis útvonala, benne a felhasználó nevével. Ezt a lapnak nem kell tudnia, ezért a felület csak annyit lát, hogy „Belső hiba történt”. Próba is őrzi: egy útvonalat rejtettem a hibába, és a kimenetben nem lehet ott.

Hogy a hiba válasszá váljon, két dolog kell a típusnak: #kod("Serialize"), és hogy a #kod("?") át tudja alakítani a mélyebb hibákat. Az utóbbit a #kod("thiserror") csomag #kod("#[from]") jelölése adja.

== Amit a hibás hívásra kapsz

Négy elrontott hívást küldtem a Cédulának. A függvény egyiknél sem indult el, a válasz viszont mindig pontosan megmondta, mi a baj.

#kodlap([Négy hibás hívás a cedula\_letrehoz parancsra, és a mag válaszai.], [Az elejét, a parancs és a paraméter nevét, levágtam.], "", true, ((0, (("", "{}                                command … missing required key vazlat"), )), (0, (("", "{ vazlat: { szoveg: \"…\" } }       missing field `cim`"), )), (0, (("", "{ vazlat: { cim: \"a\", admin: true } }"), )), (34, (("", "                                  unknown field `admin`, expected"), )), (34, (("", "                                  `cim` or `szoveg`"), )), (0, (("", "{ vazlat: { cim: 5 } }            invalid type: integer `5`, expected"), )), (34, (("", "                                  a string"), )),))

A harmadik azért hiba, mert a #kod("Vazlat") típuson ott a #kod("deny_", "unknown_", "fields"). Nélküle a felesleges mező szó nélkül eltűnne. A határon jobb a szigor: ha a lap olyat küld, amit a mag nem ért, az vagy elírás, vagy próbálkozás.

#tabla([Hibaüzenet és ami mögötte van], ([üzenet], [ok],), (([#kod("Command … not found")], [kimaradt a #kod("generate_", "handler!") listájából, vagy elírtad a nevét],), ([#kod("missing required key")], [más a paraméter neve a két oldalon],), ([#kod("… not allowed. Command not found")], [nincs a #kod("build.rs") listájában],), ([#kod("… not allowed on window")], [más ablaknak van joga hozzá],), ([#kod("state not managed")], [elmaradt a #kod("manage"), vagy más típussal hívtad],), ([nincs válasz], [a szinkron parancs még fut, vagy a főszál vár valamire],),), (48.28, 77.72,), egyben: true)

== Három fordítási hiba, amelybe könnyű belefutni

#kodlap([Valódi fordítói üzenetek, a sorszámok nélkül.], none, "", true, ((0, (("", "error[E0255]: the name `__cmd__koszon` is defined multiple times"), )), (0, (("", "error[E0277]: async commands that contain references as inputs"), )), (14, (("", "              must return a `Result`"), )), (0, (("", "error[E0277]: the trait bound `Nev: CommandArg<'_, …>` is not satisfied"), )),))

Az első: a #kod("lib.rs")-ben a parancs elé #kod("pub") került. A második: aszinkron parancs kölcsönzött paraméterrel, például #kod("&str") vagy #kod("State<'_, T>"), és a visszatérése nem #kod("Result"). A legegyszerűbb, ha minden aszinkron parancsod #kod("Result")-ot ad. A harmadik: a paraméter típusát nem lehet JSON-ból olvasni, hiányzik róla a #kod("Deserialize").

== Vékony parancs

A parancs a kapu, nem a gyár. Ami benne van: átveszi az adatot, ellenőrzi, továbbadja, és szól az eredményről. Ami nincs benne: SQL, fájlkezelés, számolás. Ezek közönséges függvények, amelyek nem tudnak a Tauriról, és ezért ablak nélkül kipróbálhatók.

#lepesek([Új parancs, sorban], ([Írd meg a függvényt a saját moduljában, Tauri nélkül, és próbáld ki.], [Írj fölé vékony parancsot, amely ellenőriz és továbbad.], [Vedd fel a #kod("generate_", "handler!") listájába.], [Vedd fel a #kod("build.rs") listájába is, és adj rá jogot a megfelelő ablaknak.], [Írd meg a párját a #kod("hid.ts") fájlban, típussal.], [Írj rá egy próbát, amely név szerint hívja, ahogyan a felület fogja.],))

Két további szabály. A parancsnév az egész programban egyedi, a modul neve nem számít bele: két modulban sem lehet két #kod("lista"). És #kod("invoke_", "handler") is csak egy lehet. Ha kétszer hívod meg, az első lista szó nélkül elvész.

#place.flush()
#biz((("7.1", [A parancs hívása előtt a mag négy dolgot ellenőriz: a hívókulcsot, az eredetet, a jogot és az adatok típusát.]), ("7.2", [A Rust #kod("snake_case") paramétere a felületen #kod("camelCase").]), ("7.3", [Több #kod("invoke_", "handler") közül csak az utolsó él.]), ("7.4", [A kölcsönzött paraméterű aszinkron parancsnak #kod("Result") a kötelező visszatérése.]),), (("7.5", [A belső hiba szövegét nem szabad a felületnek továbbadni, mert útvonalat és nevet szivárogtat.]),), (("7.6", [Lesz-⁠e a névegyezésnek fordításkor ellenőrzött változata a keretben, külső csomag nélkül?]),))

#place.flush()
#fejezet(8, "Állapot és szálak", [Egy parancs fél másodpercig aludt. Közben egy másik, üres hívás 482 ezredmásodpercet várt a válaszra, pedig semmi dolga nem volt.], c: rozsda)
Az első parancs szinkron volt, és a szinkron parancs a főszálon fut. Ugyanott, ahol az ablak rajzolása, a menü és az egér. Amíg az a függvény dolgozik, minden más áll. Ugyanaz a kísérlet aszinkron paranccsal: a várakozás 1 ezredmásodperc.

#kep("/02_ILLUSZTRACIOK/szalak.svg", 126.0mm, "8.1", [Ugyanaz a munka szinkron és aszinkron parancsban. Négy darab 200 ezredmásodperces hívás sorban 808, egyszerre 205 ezredmásodperc.])

#tabla([Hol fut a parancs], ([így írod], [itt fut], [mikor jó],), (([#kod("fn")], [a főszálon], [ha biztosan pár ezredmásodperc],), ([#kod("async fn")], [a háttérszálakon], [szinte mindig],), ([#kod("#[tauri::", "command(async)]")], [a háttérszálakon], [ha a törzs szinkron, de lassú],), ([#kod("spawn_", "blocking") egy #kod("async fn")-ben], [külön, blokkolásra szánt szálon], [fájl, párbeszédablak, nehéz számolás],),), (41.10, 40.17, 44.73,), egyben: true)

A Cédula minden parancsa #kod("async fn"), még a legrövidebb is. Az ára elhanyagolható: üres hívásnál 0,23 ezredmásodperc áll a 0,18 helyén. Cserébe nem kell minden módosításnál újra eldönteni, hogy elég gyors-⁠e.

#doboz([Csapda], [Az #kod("async") szó nem varázslat. Ha az aszinkron függvényben #kod("std::", "thread::", "sleep") vagy hosszú ciklus van, akkor az egyik háttérszálat foglalod. Ebből annyi van, ahány magos a gép. Kipróbáltam nyolc magon, 200 ezredmásodperces alvással: nyolc hívás együtt 210 ezredmásodperc volt, kilenc már 414.])

== Az állapot

A mag egyetlen példányban él, amíg a program fut. Amit közösen használ, azt a #kod("manage") hívással teszi le, és a parancsok #kod("State") paraméterként kapják meg.

#kodlap([A Cédula teljes állapota.], [A zár részenként van, nem egyben az egészen.], "cedula/src-tauri/src/parancsok.rs", false, ((0, (("c", "/// A mag állapota. A `manage` adja oda a keretrendszernek."), )), (0, (("k", "pub struct "), ("t", "Allapot "), ("", "{"), )), (4, (("k", "    pub "), ("", "tar: "), ("t", "Mutex"), ("", "<Tar>,"), )), (4, (("k", "    pub "), ("", "beallitas: "), ("t", "RwLock"), ("", "<Beallitas>,"), )), (4, (("k", "    pub "), ("", "beallitas_ut: "), ("t", "PathBuf"), ("", ","), )), (4, (("c", "    /// Hivatkozásból érkezett vázlat, amíg a felület el nem kéri."), )), (4, (("k", "    pub "), ("", "varakozo: "), ("t", "Mutex"), ("", "<"), ("t", "Option"), ("", "<Vazlat>>,"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "impl "), ("", "Allapot {"), )), (4, (("k", "    pub fn "), ("f", "uj"), ("", "(tar: "), ("t", "Tar"), ("", ", beallitas_ut: "), ("t", "PathBuf"), ("", ") -> "), ("t", "Self "), ("", "{"), )), (8, (("t", "        Self "), ("", "{"), )), (12, (("", "            tar: "), ("t", "Mutex"), ("", "::new(tar),"), )), (12, (("", "            beallitas: "), ("t", "RwLock"), ("", "::new(beallitas::olvas(&beallitas_ut)),"), )), (12, (("", "            beallitas_ut,"), )), (12, (("", "            varakozo: "), ("t", "Mutex"), ("", "::new("), ("t", "None"), ("", "),"), )), (8, (("", "        }"), )), (4, (("", "    }"), )), (0, ()), (4, (("c", "    /// A pillanatnyi beállítások másolata; a zár azonnal elenged."), )), (4, (("k", "    pub fn "), ("f", "beallitva"), ("", "(&"), ("t", "self"), ("", ") -> "), ("t", "Beallitas "), ("", "{"), )), (8, (("k", "        let "), ("", "b = "), ("t", "self"), ("", ".beallitas.read();"), )), (8, (("", "        b.unwrap_or_else(PoisonError::into_inner).clone()"), )), (4, (("", "    }"), )), (0, (("", "}"), )), (0, ()), (0, (("c", "/// Zárolás. Ha egy másik szál közben összeomlott, az adat attól még jó:"), )), (0, (("c", "/// a tár minden írása tranzakció."), )), (0, (("k", "pub fn "), ("f", "zar"), ("", "<T>(m: "), ("k", "&"), ("t", "Mutex"), ("", "<T>) -> "), ("t", "MutexGuard"), ("", "<'"), ("t", "_"), ("", ", T> {"), )), (4, (("", "    m.lock().unwrap_or_else(PoisonError::into_inner)"), )), (0, (("", "}"), )),))

Az állapotot több szál látja egyszerre, ezért zár kell köré. Melyik zár? Az adatbázisnál #kod("Mutex"), mert egy kapcsolat egyszerre egy dolgot csinál. A beállításnál #kod("RwLock"), mert mindenki olvassa, és szinte senki nem írja. Ami sosem változik, annak nem kell semmi: a #kod("beallitas_ut") szabadon olvasható.

A #kod("zar") függvény egy ritka esetről szól. Ha egy szál zárolás közben összeomlik, a Rust mérgezettnek jelöli a zárat, és a következő #kod("lock().", "unwrap()") is összeomlik. Itt ezt felülbíráltam, és a megjegyzés megmondja, miért szabad: a tár minden írása tranzakció, félkész állapot nem maradhat. Ha nálad maradhat, ne másold le.

== Ne vidd át a zárat az await-en

A szabványos zár őre nem mehet át #kod("await") ponton, és ezt a fordító be is tartatja. Érdemes megérteni, mert a hibaüzenet hosszú és ijesztő. A függvény az #kod("await") helyén megáll, és talán másik szálon folytatódik. Közben a zárat fogná, és mindenki rá várna.

A megoldás általában nem az aszinkron zár, hanem a rövidebb zárolás. A Cédulában a törlés előbb kiolvassa a beállítást, elengedi, aztán kérdez, és csak utána nyúl a tárhoz.

#kodlap([A kérdés alatt nincs zár.], [A párbeszédablak külön szálon vár a válaszra.], "cedula/src-tauri/src/parancsok.rs", false, ((0, (("c", "/// Igaz, ha a cédula tényleg eltűnt; hamis, ha a kérdésre nem volt a válasz."), )), (0, (("a", "#[tauri::command]"), )), (0, (("k", "pub async fn "), ("f", "cedula_torol"), ("", "<R: "), ("t", "Runtime"), ("", ">("), )), (4, (("", "    app: "), ("t", "AppHandle"), ("", "<R>,"), )), (4, (("", "    allapot: "), ("t", "State"), ("", "<'"), ("t", "_"), ("", ", Allapot>,"), )), (4, (("", "    id: "), ("t", "i64"), ("", ","), )), (0, (("", ") -> "), ("t", "Eredmeny"), ("", "<"), ("t", "bool"), ("", "> {"), )), (4, (("k", "    let "), ("", "kerdez = allapot.beallitva().torles_elott_kerdez;"), )), (4, (("k", "    if "), ("", "kerdez && !biztos(app.clone())."), ("k", "await"), ("", "? {"), )), (8, (("k", "        return "), ("t", "Ok"), ("", "("), ("n", "false"), ("", ");"), )), (4, (("", "    }"), )), (4, (("", "    zar(&allapot.tar).torol(id)?;"), )), (4, (("", "    szol(&app, "), ("s", "\"torolt\""), ("", ", "), ("t", "Some"), ("", "(id))?;"), )), (4, (("t", "    Ok"), ("", "("), ("n", "true"), ("", ")"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "async fn "), ("f", "biztos"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("t", "AppHandle"), ("", "<R>) -> "), ("t", "Eredmeny"), ("", "<"), ("t", "bool"), ("", "> {"), )), (4, (("k", "    let "), ("", "gombok = MessageDialogButtons::OkCancelCustom("), )), (8, (("s", "        \"Törlés\""), ("", ".into(),"), )), (8, (("s", "        \"Mégse\""), ("", ".into(),"), )), (4, (("", "    );"), )), (4, (("k", "    let "), ("", "kerdes = app"), )), (8, (("", "        .dialog()"), )), (8, (("", "        .message("), ("s", "\"A cédula végleg eltűnik.\""), ("", ")"), )), (8, (("", "        .title("), ("s", "\"Törlöd?\""), ("", ")"), )), (8, (("", "        .buttons(gombok);"), )), (4, (("k", "    let "), ("", "varakozas = tauri::async_runtime::spawn_blocking("), ("k", "move "), ("", "|| {"), )), (8, (("", "        kerdes.blocking_show()"), )), (4, (("", "    });"), )), (4, (("t", "    Ok"), ("", "(varakozas."), ("k", "await"), ("", "?)"), )), (0, (("", "}"), )),))

A #kod("blocking_show") addig áll, amíg a felhasználó nem kattint. Ha ezt a főszálon hívnád, a párbeszédablak sosem rajzolódna ki, mert a rajzoláshoz is a főszál kellene. Két fél vár egymásra, a program lefagyott. Ezért van #kod("spawn_", "blocking") körülötte.

== A nem bejegyzett állapot

Ezt a fordító nem veszi észre. A #kod("State<'_, Mutex<u32>>") és a #kod("State<'_, u32>") neki két ép típus, és nem tudja, melyiket adtad oda a #kod("manage") hívásnak. Kipróbáltam: a program elindul, és az első hívás ezzel tér vissza.

#kodlap([Más típust tettem le, mint amit a parancs kért.], none, "", true, ((0, (("", "state not managed for field `szam` on command `allapotos`."), )), (0, (("", "You must call `.manage()` before using this command"), )),))

A program ettől még fut tovább, csak ez a hívás hibázik. Ha viszont a magban te magad hívod a #kod("state()") függvényt rossz típussal, az összeomlás~#hiv(42). Ahol nem vagy biztos benne, ott a #kod("try_state()") a jó. Még egy apróság: a második #kod("manage") ugyanazzal a típussal nem írja felül az elsőt, csak hamissal tér vissza.

Védekezni típusnévvel lehet. Ha saját #kod("Allapot") szerkezeted van, abból csak egy létezik, és nem fogod összekeverni egy másik #kod("Mutex<u32>")-vel.

== Mikor kész az állapot

#kodlap([Az előkészítés: tár, beállítás, menü, tálcaikon, figyelők.], none, "cedula/src-tauri/src/lib.rs", false, ((0, (("c", "/// A főszálon fut, amikor az ablak már áll. A felület hívásai csak"), )), (0, (("c", "/// ezután kerülnek sorra, tehát az állapotnak itt kell elkészülnie."), )), (0, (("k", "fn "), ("f", "elokeszit"), ("", "<R: "), ("t", "Runtime"), ("", ">("), )), (4, (("", "    app: "), ("k", "&"), ("t", "mut "), ("", "App<R>,"), )), (0, (("", ") -> "), ("t", "Result"), ("", "<(), "), ("t", "Box"), ("", "<"), ("k", "dyn "), ("", "std::error::Error>> {"), )), (4, (("k", "    let "), ("", "adat = app.path().app_data_dir()?;"), )), (4, (("k", "    let "), ("", "beall = app.path().app_config_dir()?.join("), ("s", "\"beallitas.json\""), ("", ");"), )), (4, (("k", "    let "), ("", "tar = tar::Tar::megnyit(&adat.join("), ("s", "\"cedula.db\""), ("", "))?;"), )), (4, (("k", "    let "), ("", "allapot = Allapot::uj(tar, beall);"), )), (4, (("", "    app.handle().set_theme(allapot.beallitva().tema.ablaknak());"), )), (4, (("", "    app.manage(allapot);"), )), (0, ()), (4, (("", "    app.set_menu(menu::fo(app.handle())?)?;"), )), (4, (("", "    menu::talca(app.handle())?;"), )), (4, (("", "    app.on_menu_event(|app, esemeny| {"), )), (8, (("", "        menu::kezel(app, esemeny.id().as_ref());"), )), (4, (("", "    });"), )), (4, (("", "    figyel(app);"), )), (4, (("t", "    Ok"), ("", "(())"), )), (0, (("", "}"), )),))

Itt van egy kérdés, amelyre a leírásban nem találtam választ. A beállítófájlban felsorolt ablak már a #kod("setup") előtt létrejön~#hiv(22). Mi történik, ha a lap gyorsabb, és olyan parancsot hív, amelynek még nincs meg az állapota?

Megmértem. A #kod("setup") elejére másfél másodperc alvást tettem, a lap pedig a legelső sorában hívott. A hívás a #kod("setup") vége után 103 ezredmásodperccel futott le. Az ok ugyanaz a főszál: a hívást is ő veszi át, és amíg az előkészítés tart, nem ér rá. A sorrend tehát biztos, de az ára az, hogy addig az ablak üres.

#lepesek([Ha hosszú az előkészítés], ([Nyisd meg a tárat, és tedd le az állapotot. Ennek gyorsnak kell lennie.], [A lassú részt indítsd külön szálon a #kod("setup") végén.], [Az ablak rejtve induljon, és a lap szóljon, amikor kirajzolta magát.], [Ha egy másodpercnél tovább tart, mutass indítóképet, ne üres ablakot.],))

#place.flush()
#biz((("8.1", [A szinkron parancs a főszálon fut, és feltartja az ablakot és a többi hívást.]), ("8.2", [A nem bejegyzett állapot futás közbeni hiba, nem fordítási.]), ("8.3", [A beállítófájl ablakai a #kod("setup") előtt létrejönnek, a lap hívásai mégis csak utána futnak le.]),), (("8.4", [Az aszinkron parancs többletköltsége a gyakorlatban nem számít, ezért alapesetnek ez a jobb.]), ("8.5", [Állapotból egyetlen saját szerkezetet érdemes letenni.]),), (("8.6", [Kap-⁠e a keret olyan ellenőrzést, amely már fordításkor észreveszi a hiányzó állapotot?]),))

#place.flush()
#fejezet(9, "Események és csatornák", [Egy eseményt az „a” ablaknak címeztem. A „b” ablak is meghallotta, és a leírás szerint ennek nem így kellett volna lennie.], c: rozsda)
A parancsnál a felület kérdez, és a mag válaszol. Van, amikor fordítva kell: megváltozott egy adat, halad egy behozás, a menüben rákattintottak valamire. Erre két eszköz van, és nem ugyanarra valók.

#tabla([Esemény vagy csatorna], ([kérdés], [esemény], [csatorna],), (([ki kapja], [aki figyel, akárhány ablak], [aki a parancsot hívta],), ([sorrend], [a küldés sorrendje], [sorszámozott, biztosan sorban],), ([típus], [amit megbeszéltetek], [a Rust-típus adja],), ([nyers bájt], [nem], [igen],), ([ezer üzenet], [20 ms], [9 ms],), ([mire jó], [„valami történt”], [folyó munka állása, adatfolyam],),), (25.63, 47.60, 52.77,), egyben: true)

== Az esemény: valami történt

#kodlap([A mag minden változásról szól, és csak annyit mond, melyik cédulával mi történt.], none, "cedula/src-tauri/src/parancsok.rs", false, ((0, (("k", "pub const "), ("", "VALTOZOTT: "), ("k", "&"), ("t", "str "), ("", "= "), ("s", "\"cedula-valtozott\""), ("", ";"), )), (0, ()), (0, (("c", "/// Az esemény rakománya: mi történt, és melyik cédulával."), )), (0, (("a", "#[derive(Clone, Serialize)]"), )), (0, (("k", "pub struct "), ("t", "Valtozas "), ("", "{"), )), (4, (("k", "    pub "), ("", "mi: "), ("k", "&"), ("", "'"), ("t", "static str"), ("", ","), )), (4, (("k", "    pub "), ("", "id: "), ("t", "Option"), ("", "<"), ("t", "i64"), ("", ">,"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "fn "), ("f", "szol"), ("", "<R: "), ("t", "Runtime"), ("", ">("), )), (4, (("", "    app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>,"), )), (4, (("", "    mi: "), ("k", "&"), ("", "'"), ("t", "static str"), ("", ","), )), (4, (("", "    id: "), ("t", "Option"), ("", "<"), ("t", "i64"), ("", ">,"), )), (0, (("", ") -> "), ("t", "Eredmeny"), ("", "<()> {"), )), (4, (("t", "    Ok"), ("", "(app.emit(VALTOZOTT, Valtozas { mi, id })?)"), )), (0, (("", "}"), )),))

A felület figyel rá, és újra lekéri a listát. Az esemény nem viszi magával a cédulát, csak a számát. Ez szándékos: egy igazság van, az adatbázis, az esemény csak csengő. Ha maga az adat utazna benne, két ablak könnyen kétféle állapotot mutatna.

#kep("/03_KEPEK_RENDEREK/fotok/posta.jpg", 121.7mm, "9.1", [A londoni posta válogatóterme Rowlandson és Pugin metszetén, a 19. század elejéről. A levélen cím van, de aki a teremben áll, minden borítékot lát.])

#kodlap([Előbb a figyelők, aztán az első lekérés.], [Fordítva a kettő közé eső változás elveszne.], "cedula/src/fo.ts", false, ((0, (("c", "/** Előbb a figyelők, aztán az első lekérés: így semmi nem vész el. */"), )), (0, (("k", "async function "), ("", "indul(): "), ("t", "Promise"), ("", "<"), ("k", "void"), ("", "> {"), )), (2, (("k", "  await "), ("", "listen("), ("s", "\"cedula-valtozott\""), ("", ", () => "), ("k", "void "), ("", "frissit());"), )), (2, (("k", "  await "), ("", "listen<hid.Beallitas>("), ("s", "\"beallitas-valtozott\""), ("", ", (e) => {"), )), (4, (("", "    szinez(e.payload);"), )), (2, (("", "  });"), )), (2, (("k", "  await "), ("", "listen<"), ("t", "string"), ("", ">("), ("s", "\"menu\""), ("", ", (e) => {"), )), (4, (("k", "    if "), ("", "(e.payload === "), ("s", "\"uj\""), ("", ") uj();"), )), (4, (("k", "    if "), ("", "(e.payload === "), ("s", "\"behoz\""), ("", ") "), ("k", "void "), ("", "behoz();"), )), (4, (("k", "    if "), ("", "(e.payload === "), ("s", "\"varakozo\""), ("", ") "), ("k", "void "), ("", "atvesz();"), )), (2, (("", "  });"), )), (2, (("", "  szinez("), ("k", "await "), ("", "hid.beallitasOlvas());"), )), (2, (("k", "  await "), ("", "frissit();"), )), (2, (("k", "  await "), ("", "atvesz();"), )), (0, (("", "}"), )),))

== Az elveszett csengőszó

Az esemény nem vár. Ha a küldés pillanatában senki sem figyel, nyoma sem marad. Ez a leggyakoribb hiba vele, és alattomos, mert fejlesztéskor a lap gyorsan betölt, és minden jónak látszik.

A Cédulában a saját hivatkozásnál jött elő. A felhasználó rákattint egy #kod("cedula://") címre, a program elindul, a mag megkapja a címet, és szólna a felületnek. A felület viszont még be sem töltött.

#kodlap([A vázlat előbb az állapotba kerül, az esemény csak utána szól.], none, "cedula/src-tauri/src/lib.rs", false, ((0, (("k", "fn "), ("f", "figyel"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("k", "&"), ("t", "App"), ("", "<R>) {"), )), (4, (("c", "    // Windowson és Linuxon az indító hivatkozás ekkorra már megjött"), )), (4, (("k", "    if let "), ("t", "Ok"), ("", "("), ("t", "Some"), ("", "(cimek)) = app.deep_link().get_current() {"), )), (8, (("", "        atvesz(app.handle(), &cimek);"), )), (4, (("", "    }"), )), (4, (("k", "    let "), ("", "kezelo = app.handle().clone();"), )), (4, (("", "    app.deep_link().on_open_url("), ("k", "move "), ("", "|esemeny| {"), )), (8, (("", "        atvesz(&kezelo, &esemeny.urls());"), )), (4, (("", "    });"), )), (0, (("", "}"), )), (0, ()), (0, (("c", "/// A vázlat előbb az állapotba kerül, aztán szól az esemény. Ha a"), )), (0, (("c", "/// felület még nem él, az esemény elvész, a vázlat nem."), )), (0, (("k", "fn "), ("f", "atvesz"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>, cimek: "), ("k", "&"), ("", "[Url]) {"), )), (4, (("k", "    let "), ("t", "Some"), ("", "(v) = cimek.iter().find_map(hivatkozas::ertelmez) "), ("k", "else "), ("", "{"), )), (8, (("", "        log::warn!("), ("s", "\"ismeretlen hivatkozás\""), ("", ");"), )), (8, (("k", "        return"), ("", ";"), )), (4, (("", "    };"), )), (4, (("", "    *zar(&app.state::<Allapot>().varakozo) = "), ("t", "Some"), ("", "(v);"), )), (4, (("k", "    let "), ("", "_ = ablakok::elohiv(app);"), )), (4, (("k", "    let "), ("", "_ = app.emit_to(ablakok::FO, "), ("s", "\"menu\""), ("", ", "), ("s", "\"varakozo\""), ("", ");"), )), (0, (("", "}"), )),))

A minta egyszerű, és máshol is jó: #emph[ami fontos, azt tedd az állapotba, az esemény csak szóljon, hogy van mit elvinni]. A felület induláskor magától is megkérdezi, van-⁠e várakozó vázlat, tehát akkor is megtalálja, ha a csengőt nem hallotta.

== Kinek szól a címzett esemény

#kep("/03_KEPEK_RENDEREK/fotok/kapcsolo.jpg", 126mm, "9.2", [Telefonközpont egy amerikai légibázison. A hívó egy embert kér, de a zsinórok közt ülő mindenkit hallhat.], vag: 85.9mm)

Az eseményt lehet címezni: #kod("emit_", "to(\"main\", …)"). A fejlesztői útmutató szerint az ilyet a közönséges, globális figyelő nem kapja meg~#hiv(26). Az átállási útmutató szerint megkapja~#hiv(46). A két lap ellentmond egymásnak, ezért kipróbáltam. Két ablak, hétféle címzés, négyféle figyelő.

#kep("/02_ILLUSZTRACIOK/celzas.svg", 126.0mm, "9.3", [Ki mit hallott. Sorokban a címzés, oszlopokban a figyelők. A teli kör azt jelenti, hogy az esemény megérkezett.])

Az eredmény egyértelmű. A JavaScript #kod("listen()") függvénye mindent hall, a másik ablaknak szólót is, mert alapból a „bármelyik” célra iratkozik fel. Csak az ablakhoz kötött figyelő szűr, vagyis a #kod("get", "Current", "Webview", "Window().", "listen()"). A jogrendszerben sincs neve az eseményeknek: aki figyelhet, az mindenre figyelhet.

#doboz([Szabály], [A címzés udvariasság, nem titoktartás. Jelszót, kulcsot, másik ablakra tartozó adatot eseményben ne küldj. Ami csak egy hívóra tartozik, azt adja vissza a parancs.])

== A csatorna: folyó munka

A behozás kétezer cédulánál eltart egy ideig, és közben illik mutatni, hol tart. A csatornát a felület hozza létre, és paraméterként adja át. A mag azon beszél vissza.

#kodlap([Az üzenetek típusa.], [A fajta mezőből tudja a felület, melyik jött.], "cedula/src-tauri/src/parancsok.rs", false, ((0, (("c", "/// A behozás üzenetei. A `fajta` mező mondja meg, melyik érkezett."), )), (0, (("a", "#[derive(Clone, Debug, PartialEq, Eq, Serialize)]"), )), (0, (("a", "#[serde(tag = "), ("s", "\"fajta\""), ("a", ", rename_all = "), ("s", "\"camelCase\""), ("a", ")]"), )), (0, (("k", "pub enum "), ("t", "Haladas "), ("", "{"), )), (4, (("", "    Indul { osszes: "), ("t", "usize "), ("", "},"), )), (4, (("", "    Halad { kesz: "), ("t", "usize "), ("", "},"), )), (4, (("", "    Vege { bekerult: "), ("t", "usize"), ("", ", kimaradt: "), ("t", "usize "), ("", "},"), )), (0, (("", "}"), )),))

#kodlap([A felület oldala: létrehoz egy csatornát, és odaadja a parancsnak.], none, "cedula/src/hid.ts", false, ((0, (("k", "export function "), ("", "behoz(jelez: (h: "), ("t", "Haladas"), ("", ") => "), ("k", "void"), ("", "): "), ("t", "Promise"), ("", "<"), ("n", "null"), ("", "> {"), )), (2, (("k", "  const "), ("", "haladas = "), ("k", "new "), ("", "Channel<Haladas>(jelez);"), )), (2, (("k", "  return "), ("", "invoke<"), ("n", "null"), ("", ">("), ("s", "\"cedula_behoz\""), ("", ", { haladas });"), )), (0, (("", "}"), )),))

A munkát végző függvény nem is tud a csatornáról. Egy #kod("jelez") nevű függvényt kap, és azt hívja. Élesben ez a csatornába ír, a próbában egy listába. Így lehetett ablak nélkül ellenőrizni, hogy 451 cédulánál pontosan öt üzenet jön, a megfelelő számokkal.

#kodlap([Kétszáz cédulánként egy tranzakció és egy jelzés.], [A zár a kötegek között elenged.], "cedula/src-tauri/src/parancsok.rs", false, ((0, (("k", "const "), ("", "KOTEG: "), ("t", "usize "), ("", "= "), ("n", "200"), ("", ";"), )), (0, ()), (0, (("c", "/// A darabolt szöveg betöltése kötegenként; minden köteg után jelez."), )), (0, (("k", "pub fn "), ("f", "betolt"), ("", "("), )), (4, (("", "    tar: "), ("k", "&"), ("t", "Mutex"), ("", "<Tar>,"), )), (4, (("", "    szoveg: "), ("k", "&"), ("t", "str"), ("", ","), )), (4, (("", "    jelez: "), ("t", "impl Fn"), ("", "(Haladas),"), )), (0, (("", ") -> "), ("t", "Eredmeny"), ("", "<()> {"), )), (4, (("k", "    let "), ("", "mind = darabol(szoveg);"), )), (4, (("k", "    let "), ("", "osszes = mind.len();"), )), (4, (("", "    jelez(Haladas::Indul { osszes });"), )), (4, (("k", "    let "), ("", "jok: "), ("t", "Vec"), ("", "<Vazlat> ="), )), (8, (("", "        mind.into_iter().filter_map(|v| v.ellenoriz().ok()).collect();"), )), (4, (("k", "    let mut "), ("", "kesz = "), ("n", "0"), ("", ";"), )), (4, (("k", "    for "), ("", "koteg "), ("k", "in "), ("", "jok.chunks(KOTEG) {"), )), (8, (("c", "        // a zár csak egy kötegig él: közben a lista is szóhoz jut"), )), (8, (("", "        kesz += zar(tar).sokat(koteg)?;"), )), (8, (("", "        jelez(Haladas::Halad { kesz });"), )), (4, (("", "    }"), )), (4, (("", "    jelez(Haladas::Vege { bekerult: "), ("t", "kesz"), ("", ", kimaradt: "), ("t", "osszes "), ("", "- kesz });"), )), (4, (("t", "    Ok"), ("", "(())"), )), (0, (("", "}"), )),))

A köteg mérete alku. Cédulánként jelezni kétezer üzenet lenne, és a felület azzal foglalkozna. Egyetlen nagy tranzakció pedig végig fogná a zárat, és addig keresni sem lehetne.

== Takarítás

A #kod("listen") ígéretet ad vissza, abban pedig egy függvényt, amellyel le lehet iratkozni. Egylapos felületen, ahol az összetevők jönnek-mennek, ez kötelező: ami feliratkozik, az a végén iratkozzon le. Különben minden megnyitással eggyel több figyelő szól ugyanarra az eseményre.

A leiratkozáshoz jog is kell, a #kod("core:", "event:", "allow-", "unlisten"). A Cédula főablaka a keret és a bővítmények jogai közül összesen hármat kap, és ebből kettő ez a páros.

#place.flush()
#biz((("9.1", [Az esemény elvész, ha a küldéskor nincs figyelője.]), ("9.2", [A JavaScript általános #kod("listen()") függvénye a más ablaknak címzett eseményt is megkapja.]), ("9.3", [A csatorna üzenetei sorszámozottak, és az ezer üzenet fele annyi idő, mint ezer esemény.]),), (("9.4", [Az eseményben ne utazzon adat, csak az, hogy mi változott.]), ("9.5", [A fontos dolgot előbb az állapotba kell tenni, és csak utána szólni.]),), (("9.6", [Kap-⁠e az esemény valaha név szerinti jogot, úgy, ahogyan a parancs?]),))

#place.flush()
#fejezet(10, "Mit bír a híd", [Tíz megabájt a magból a lapra 3,5 ezredmásodperc. Ugyanez a tíz megabájt, ha nem figyelsz, 140.], c: rozsda)
A híd sebességéről két hiedelem él. Az egyik szerint minden hívás drága, ezért össze kell vonni őket. A másik szerint nem számít, mert helyben van. Egyik sem igaz, és a különbséget nem a hívások száma adja, hanem az, hogy #emph[mivé alakul közben az adat].

#kep("/02_ILLUSZTRACIOK/hidsebesseg.svg", 126.0mm, "10.1", [Ugyanaz az adat háromféle alakban, a magból a lapra. Három futás középértéke, kiadási fordítás, macOS 27.3, Apple M2. A tengely tízszereződik.])

#tabla([Tíz megabájt útja, ezredmásodpercben], ([merre], [milyen alakban], [idő],), (([le, a lapra], [nyers bájt (#kod("Response"))], [3,5],), ([le, a lapra], [szöveg (#kod("String"))], [18,5],), ([le, a lapra], [számtömb (#kod("Vec<u8>"))], [140],), ([fel, a magba], [nyers bájt (#kod("Uint8Array"))], [3],), ([fel, a magba], [számtömb], [618],), ([fájl a lemezről], [asset protokoll], [5],),), (44.75, 60.87, 20.38,), egyben: true)

A #kod("Vec<u8>") a legkézenfekvőbb típus egy fájl tartalmához, és ez a legrosszabb. JSON-ban ugyanis minden bájtból tízes számrendszerű szám lesz, vesszővel. A 7 bájtból így „7,” lesz, a 255-⁠ből „255,”. Tíz megabájtból harminc körüli, és azt még értelmezni is kell.

#kodlap([Kétféle letöltés és a nyers feltöltés.], [A különbség egyetlen típus.], "meres/hid/src-tauri/src/main.rs", false, ((0, (("c", "/// Nyers válasz: a bájtok átalakítás nélkül érkeznek."), )), (0, (("a", "#[tauri::command]"), )), (0, (("k", "fn "), ("f", "bajtok"), ("", "(n: "), ("t", "usize"), ("", ") -> "), ("t", "Response "), ("", "{"), )), (4, (("", "    Response::new("), ("f", "vec!"), ("", "["), ("n", "7_"), ("k", "u8"), ("", "; n])"), )), (0, (("", "}"), )), (0, ()), (0, (("c", "/// Ugyanaz JSON-ként: minden bájtból tízes számrendszerű szám lesz."), )), (0, (("a", "#[tauri::command]"), )), (0, (("k", "fn "), ("f", "szamok"), ("", "(n: "), ("t", "usize"), ("", ") -> "), ("t", "Vec"), ("", "<"), ("t", "u8"), ("", "> {"), )), (4, (("f", "    vec!"), ("", "["), ("n", "7_"), ("k", "u8"), ("", "; n]"), )), (0, (("", "}"), )), (0, ()), (0, (("c", "/// Feltöltés nyersen: a hívás törzse maga az adat."), )), (0, (("a", "#[tauri::command]"), )), (0, (("k", "fn "), ("f", "kap"), ("", "(keres: "), ("t", "Request"), ("", "<'"), ("t", "_"), ("", ">) -> "), ("t", "usize "), ("", "{"), )), (4, (("k", "    match "), ("", "keres.body() {"), )), (8, (("", "        InvokeBody::Raw(b) => b.len(),"), )), (8, (("", "        InvokeBody::Json(_) => "), ("n", "0"), ("", ","), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

#kep("/03_KEPEK_RENDEREK/fotok/valentre.jpg", 126mm, "10.2", [A cahors-i Valentré híd. Három torony áll rajta, és mindegyik kapu volt.], vag: 67.5mm)

== Az üres hívás ára

Egy hívás, amely semmit sem csinál, oda-vissza 0,18 ezredmásodperc. Egy képkocka hatvan hertzen 16,7 ezredmásodperc, tehát egymás után kilencven ilyen hívás fér bele. Ezer hívás egyszerre indítva 75 ezredmásodperc alatt futott le.

Ebből két gyakorlati szabály következik. Gépelés közben nyugodtan kérdezz a magtól minden leütésre, a Cédula keresője is ezt teszi. Viszont ezer sor adatait ne ezer hívással kérd le, hanem eggyel, amely listát ad vissza.

#kep("/03_KEPEK_RENDEREK/fotok/terheles.jpg", 126mm, "10.3", [Terhelési próba négy mozdonnyal egy natali hídon, 1883-⁠ban. A számot nem hitték el, hanem kipróbálták.], vag: 59.8mm)

A gyakori kérdezésnek van egy mellékhatása: a válaszok nem feltétlenül a kérdések sorrendjében érnek vissza. A lassabb, korábbi keresés felülírhatja a frisset. Ezért számozza a Cédula a saját kérdéseit, és csak az utolsó válaszát veszi figyelembe.

#kodlap([Három sor védekezés a megelőzött válasz ellen.], none, "cedula/src/fo.ts", false, ((0, (("k", "let "), ("", "sorszam = "), ("n", "0"), ("", ";"), )), (0, ()), (0, (("c", "/** Gépelés közben több kérés is úton lehet: csak az utolsó számít. */"), )), (0, (("k", "async function "), ("", "frissit(): "), ("t", "Promise"), ("", "<"), ("k", "void"), ("", "> {"), )), (2, (("k", "  const "), ("", "enyem = ++sorszam;"), )), (2, (("k", "  const "), ("", "L = "), ("k", "await "), ("", "hid.lista(keres.value);"), )), (2, (("k", "  if "), ("", "(enyem !== sorszam) "), ("k", "return"), ("", ";"), )), (2, (("", "  lista.replaceChildren("), )), (4, (("", "    ...L.map((c) => kartya(c, c.id === nyitott, mutat)),"), )), (2, (("", "  );"), )), (0, (("", "}"), )),))

== Amikor a híd csendben átvált

A hívás webes kérés, tehát a lap tartalombiztonsági szabályzata vonatkozik rá. Ha a #kod("connect-src") sorból hiányzik az #kod("ipc:") és a #kod("http://", "ipc.", "localhost"), akkor a kérés elbukik. A Tauri ilyenkor nem adja fel: figyelmeztetést ír a konzolra, és átvált egy régebbi csatornára. Minden működik tovább. Csak nagyon lassan.

#kep("/02_ILLUSZTRACIOK/hidvaltozatok.svg", 126.0mm, "10.4", [Ugyanaz a mérés három beállítással. Balra a rendes híd, középen a csendes tartalékút, jobbra az elkülönítéssel titkosított híd.])

#tabla([A híd három állapota, ezredmásodpercben], ([művelet], [rendes], [tartalék], [elkülönítés],), (([üres hívás], [0,18], [0,07], [0,26],), ([1000 hívás egyszerre], [75], [22], [82],), ([1 MB feltöltés nyersen], [0,5], [70], [298],), ([10 MB feltöltés nyersen], [3], [771], [4257],), ([10 MB letöltés nyersen], [3,5], [249], [3,5],), ([1000 csatornaüzenet, 64 KB], [110], [924], [133],),), (54.45, 18.94, 23.30, 29.31,), egyben: true)

A kis hívások a tartalékúton még gyorsabbak is, ezért nem tűnik fel senkinek. A nagyok viszont hetvenszer, sőt kétszázötvenszer lassabbak. Van egy rosszabb mellékhatása is: a nyers feltöltés ilyenkor JSON-ként érkezik meg. Az a parancs, amely csak nyers törzset fogad, ezen a gépen működik, egy elrontott szabályzatú kiadásban nem.

#lepesek([Ellenőrizd a saját hidadat], ([Nyisd meg a fejlesztői eszközöket a kész programban is, ne csak fejlesztéskor.], [Keresd a konzolon ezt a kezdetet: „IPC custom protocol failed”.], [Ha ott van, a #kod("connect-src") sorból hiányzik az #kod("ipc:") vagy a #kod("http://", "ipc.", "localhost").], [Töltsd újra a lapot, és nézd meg, eltűnt-e.],))

== Mit mivel küldj

#tabla([Az adat fajtája dönt], ([adat], [út],), (([pár mező, lista ötszáz sorig], [parancs, JSON],), ([bináris tömb, egyszerre], [parancs, #kod("Response"), a lapon #kod("ArrayBuffer")],), ([bináris feltöltés], [#kod("Uint8Array") a teljes törzs, a többi adat fejlécben],), ([folyamatos adat, haladás], [csatorna],), ([kép, hang, videó a lemezről], [asset protokoll, szűk hatókörrel],), ([nagy lista], [lapozva: a képernyőn úgyis egyszerre ötven sor látszik],),), (48.38, 77.62,), egyben: true)

A nyers feltöltésnél a törzs maga az adat, ezért más paraméter nem fér mellé. Ami kell még, például a fájl neve, az a kérés fejlécébe megy. Kicsit kényelmetlen, de tíz megabájtnál kétszázszoros a különbség.

== Összevetés

Ugyanezt Electronban is lefuttattam. Ott az üres hívás 0,05, ezer egyszerre 5 ezredmásodperc, tíz megabájt 5,8. A kis hívásokban az Electron a gyorsabb, a nagy adatnál a Tauri. A gyakorlatban egyik sem szűk keresztmetszet, amíg az adat nem alakul át közben számokká.

#kepalvo("/03_KEPEK_RENDEREK/fotok/stopper.jpg", 52.3mm, "10.5", [Louis Moinet számlálója az 1810-⁠es évekből, az első ismert kronográf. Méréshez olyan óra kell, amelyet nullára lehet állítani.])

#doboz([Hogyan mértem], [Kiadási fordítás, hétköznapi gépen, amelyen közben más programok is futottak. Minden érték öt kör középértéke, az egész háromszor, és a három közül a középső van a táblázatban. A mérőprogram a könyv példamappájában van. Más gépen más számot kapsz, az arányoknak kell hasonlítaniuk.])

#place.flush()
#biz((("10.1", [A nyers bájtként küldött tíz megabájt 3,5, a számtömbként küldött 140 ezredmásodperc volt ugyanazon a gépen.]), ("10.2", [A hiányos #kod("connect-src") nem hibát ad, hanem lassú tartalékutat, amelyen a nyers törzs JSON-ként érkezik.]), ("10.3", [Az elkülönítés a feltöltést drágítja, a letöltést nem.]),), (("10.4", [A hívások száma ritkán számít, az adat alakja szinte mindig.]), ("10.5", [Ha egy program lassú a hídon, először a #kod("Vec<u8>") típusokat érdemes megkeresni benne.]),), (("10.6", [Windowson, a másik motorral, mekkorák ugyanezek az arányok?]),))

#place.flush()
#fejezet(11, "Típusok a két parton", [A TypeScript fordítója szerint a hívás Cédulát ad vissza. A Rust fordítója szerint is. Egyikük sem kérdezte meg a másikat.], c: rozsda)
#kep("/03_KEPEK_RENDEREK/fotok/tolmacs.jpg", 126mm, "11.1", [Alan Gordon-Finlay, a szinkrontolmácsolás egyik úttörője, a Hushaphone nevű eszközzel, 1927 körül. Két nyelv között mindig van valaki, akinek hinni kell.], vag: 81.0mm)

#kodlap([A felület típusai.], [Kézzel írt másolata annak, ami a magban van.], "cedula/src/hid.ts", false, ((0, (("k", "export interface "), ("", "Cedula {"), )), (2, (("", "  id: "), ("t", "number"), ("", ";"), )), (2, (("", "  cim: "), ("t", "string"), ("", ";"), )), (2, (("", "  szoveg: "), ("t", "string"), ("", ";"), )), (2, (("", "  cimkek: "), ("t", "string"), ("", "[];"), )), (2, (("", "  modositva: "), ("t", "number"), ("", ";"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "export interface "), ("", "Vazlat {"), )), (2, (("", "  cim: "), ("t", "string"), ("", ";"), )), (2, (("", "  szoveg: "), ("t", "string"), ("", ";"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "export interface "), ("", "Hiba {"), )), (2, (("", "  kod: "), ("s", "\"ervenytelen\" "), ("", "| "), ("s", "\"nincs-ilyen\" "), ("", "| "), ("s", "\"belso\""), ("", ";"), )), (2, (("", "  uzenet: "), ("t", "string"), ("", ";"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "export type "), ("", "Haladas ="), )), (2, (("", "  | { fajta: "), ("s", "\"indul\""), ("", "; osszes: "), ("t", "number "), ("", "}"), )), (2, (("", "  | { fajta: "), ("s", "\"halad\""), ("", "; kesz: "), ("t", "number "), ("", "}"), )), (2, (("", "  | { fajta: "), ("s", "\"vege\""), ("", "; bekerult: "), ("t", "number"), ("", "; kimaradt: "), ("t", "number "), ("", "};"), )),))

Az #kod("invoke<Cedula[]>") nem ellenőrzés, hanem ígéret, és te teszed, nem a mag. Ha a Rust-oldalon átnevezel egy mezőt, a TypeScript boldogan lefordul, és futáskor #kod("undefined") lesz belőle. A két fordító között nincs híd, csak a te figyelmed.

Három módja van annak, hogy ez ne csak figyelmen múljon.

== Egy fájl, amely a maggal beszél

A legolcsóbb. A Cédulában egyetlen helyen áll parancsnév: a #kod("hid.ts") fájlban. A felület többi része függvényeket hív, amelyeknek rendes típusa van. Ha a mag változik, tudod, hol kell keresni, és tíz sor az egész.

== Próba a két oldalon

A magban a próba úgy hív, ahogyan a felület fog: névvel és JSON-nal, nem a függvényt közvetlenül. Ha a mező neve megváltozik, ez elbukik.

#kodlap([A teljes kör ablak nélkül.], [A JSON-t kézzel írom le, mert a felület is azt küldi.], "cedula/src-tauri/src/proba.rs", false, ((0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "letrehoz_keres_torol"), ("", "() {"), )), (4, (("k", "    let "), ("", "app = app();"), )), (4, (("k", "    let "), ("", "fo = ablak(&app, "), ("s", "\"main\""), ("", ");"), )), (4, (("k", "    let "), ("", "vazlat = json!({ "), ("s", "\"cim\""), ("", ": "), ("s", "\" Tűzőgép \""), ("", ", "), ("s", "\"szoveg\""), ("", ": "), ("s", "\"#iroda\" "), ("", "});"), )), (4, (("k", "    let "), ("", "c = hiv(&fo, "), ("s", "\"cedula_letrehoz\""), ("", ", json!({ "), ("s", "\"vazlat\""), ("", ": "), ("t", "vazlat "), ("", "}))"), )), (8, (("", "        .expect("), ("s", "\"létrejön\""), ("", ");"), )), (4, (("f", "    assert_eq!"), ("", "(c["), ("s", "\"cim\""), ("", "], "), ("s", "\"Tűzőgép\""), ("", ");"), )), (4, (("f", "    assert_eq!"), ("", "(c["), ("s", "\"cimkek\""), ("", "], json!(["), ("s", "\"iroda\""), ("", "]));"), )), (0, ()), (4, (("k", "    let "), ("", "mind = hiv(&fo, "), ("s", "\"cedula_lista\""), ("", ", json!({ "), ("s", "\"keresett\""), ("", ": "), ("s", "\"tuzo\" "), ("", "}));"), )), (4, (("f", "    assert_eq!"), ("", "(mind.expect("), ("s", "\"lista\""), ("", ").as_array().map("), ("t", "Vec"), ("", "::len), "), ("t", "Some"), ("", "("), ("n", "1"), ("", "));"), )), (0, ()), (4, (("k", "    let "), ("", "id = json!({ "), ("s", "\"id\""), ("", ": "), ("t", "c"), ("", "["), ("s", "\"id\""), ("", "] });"), )), (4, (("f", "    assert_eq!"), ("", "(hiv(&fo, "), ("s", "\"cedula_torol\""), ("", ", id.clone()), "), ("t", "Ok"), ("", "(json!("), ("n", "true"), ("", ")));"), )), (4, (("k", "    let "), ("", "h = hiv(&fo, "), ("s", "\"cedula_torol\""), ("", ", id).expect_err("), ("s", "\"már nincs\""), ("", ");"), )), (4, (("f", "    assert_eq!"), ("", "(h["), ("s", "\"kod\""), ("", "], "), ("s", "\"nincs-ilyen\""), ("", ");"), )), (0, (("", "}"), )),))

A felület oldalán ugyanez fordítva: a híd helyére bábu kerül, és azt nézzük, mit küldött volna.

#kodlap([A felület próbája.], [A mockIPC elkapja a hívást, és megőrzi, mi volt benne.], "cedula/src/hid.test.ts", false, ((0, (("", "test("), ("s", "\"a lista a várt néven és alakban hív\""), ("", ", "), ("k", "async "), ("", "() => {"), )), (2, (("k", "  const "), ("", "hivasok: "), ("t", "unknown"), ("", "[] = [];"), )), (2, (("", "  mockIPC((parancs, adat) => {"), )), (4, (("", "    hivasok.push([parancs, adat]);"), )), (4, (("k", "    return "), ("", "[];"), )), (2, (("", "  });"), )), (2, (("", "  expect("), ("k", "await "), ("", "hid.lista("), ("s", "\"tűző\""), ("", ")).toEqual([]);"), )), (2, (("", "  expect(hivasok).toEqual([["), ("s", "\"cedula_lista\""), ("", ", { keresett: "), ("s", "\"tűző\" "), ("", "}]]);"), )), (0, (("", "});"), )),))

A két próba ugyanazt a mondatot írja le, két nyelven. Aki az egyiket átírja, annak a másikat is át kell.

== Generált típusok

Nagyobb programnál, ahol több tucat parancs van, érdemes a típusokat a Rustból előállítani. Erre külső csomagok vannak, a keret része egyik sem.

#tabla([Típusgenerálás, a crates.io 2026. december végi állapota szerint], ([csomag], [mit tud], [állapot],), (([#kod("ts-rs")], [Rust-típusból TypeScript-típus], [stabil, 12.0],), ([#kod("typeshare")], [ugyanez, Swiftre és Kotlinra is], [stabil, 1.0],), ([#kod("tauri-specta")], [a parancsokból teljes, típusos hívófájl], [a kettes Taurihoz még jelölt változat (2.0.0-⁠rc.30)],), ([#kod("taurpc")], [saját hívóréteg, végig típusosan], [kis közösség, 0.9],),), (20.42, 47.71, 57.87,), egyben: true)

A #kod("tauri-specta") tud a legtöbbet: a parancsok nevét is ő írja, így elgépelni sem lehet. Három éve jelölt állapotú, közben havonta több százezer letöltése van. Én a Cédulában kilenc parancshoz nem hoztam be, harmincnál már behoznám.

== Ahogyan a típusok átmennek

#tabla([Ami a Rustban ez, az a lapon az], ([Rust], [JavaScript], [mire figyelj],), (([#kod("String"), #kod("bool"), #kod("f64")], [szöveg, logikai, szám], [semmi],), ([#kod("i32"), #kod("u32")], [szám], [semmi],), ([#kod("i64"), #kod("u64")], [szám], [2⁵³ fölött csendben pontatlan],), ([#kod("Option<T>")], [érték vagy #kod("null")], [nem #kod("undefined")],), ([#kod("Vec<T>")], [tömb], [#kod("Vec<u8>") helyett nyers válasz],), ([#kod("Hash", "Map<String, T>")], [objektum], [a sorrend nem marad meg],), ([#kod("()")], [#kod("null")], [a típusa #kod("null"), nem #kod("void")],), ([#kod("enum"), mező nélkül], [szöveg], [a neve úgy, ahogyan írtad, hacsak nem kéred másképp],), ([#kod("enum"), adattal], [objektum], [#kod("tag") nélkül nehéz szétválasztani],), ([#kod("PathBuf")], [szöveg], [nem UTF-8 útvonalnál hiba],),), (30.65, 32.94, 62.40,), egyben: true)

A nagy egész számok a legveszélyesebbek. A JavaScript száma lebegőpontos, és 9 007 199 254 740 992 fölött már nem tud minden egészet ábrázolni. Ha véletlen, 64 bites azonosítóid vannak, küldd őket szövegként. A Cédula azonosítója egyesével nő, ott ez nem fenyeget.

#tabla([Négy serde-jelölés, amely megéri], ([jelölés], [mit ér],), (([#kod("rename_", "all = \"camel", "Case\"")], [a lapon természetes nevek],), ([#kod("tag = \"fajta\"")], [az #kod("enum") a lapon szétválasztható unió lesz],), ([#kod("deny_", "unknown_", "fields")], [a felesleges mező hiba, nem hallgatás],), ([#kod("default")], [a hiányzó mező nem hiba, régi fájlhoz jó],),), (52.76, 73.24,), egyben: true)

Az utolsó kettő egymás ellentéte, és mindkettőnek megvan a helye. A laptól érkező adatnál szigor kell, mert a kettőt együtt adod ki, nincs miért eltérniük. A lemezen talált beállítófájlnál engedékenység, mert azt egy régebbi változatod írta.

== A hiba típusa

Az #kod("invoke") bármivel elutasíthat. Ha a te parancsod hibázik, a saját hibatípusod jön. Ha a kapu állítja meg, egyszerű szöveg. Ezért a #kod("catch") ágban a hiba típusa #kod("unknown"), és valakinek meg kell néznie, mi az.

#kodlap([A kétféle hiba egy helyen válik mondattá.], none, "cedula/src/hid.ts", false, ((0, (("c", "/** Az `invoke` bármivel elutasíthat: a mag hibájával vagy szöveggel. */"), )), (0, (("k", "export function "), ("", "hibaUzenet(h: "), ("t", "unknown"), ("", "): "), ("t", "string "), ("", "{"), )), (2, (("k", "  if "), ("", "("), ("k", "typeof "), ("", "h === "), ("s", "\"object\" "), ("", "&& h !== "), ("n", "null "), ("", "&& "), ("s", "\"uzenet\" "), ("k", "in "), ("", "h) {"), )), (4, (("k", "    return "), ("t", "String"), ("", "(h.uzenet);"), )), (2, (("", "  }"), )), (2, (("k", "  return typeof "), ("", "h === "), ("s", "\"string\" "), ("", "? h : "), ("s", "\"Ismeretlen hiba.\""), ("", ";"), )), (0, (("", "}"), )),))

#kodlap([Minden gomb ezen át hív, ezért egyetlen hiba sem vész el.], none, "cedula/src/fo.ts", false, ((0, (("c", "/** Minden gomb ezen át hív: a hiba mindig a felhasználó elé kerül. */"), )), (0, (("k", "async function "), ("", "probal(munka: () => "), ("t", "Promise"), ("", "<"), ("t", "string"), ("", ">): "), ("t", "Promise"), ("", "<"), ("k", "void"), ("", "> {"), )), (2, (("k", "  try "), ("", "{"), )), (4, (("", "    allapot.textContent = "), ("k", "await "), ("", "munka();"), )), (2, (("", "  } "), ("k", "catch "), ("", "(h) {"), )), (4, (("", "    allapot.textContent = hid.hibaUzenet(h);"), )), (2, (("", "  }"), )), (0, (("", "}"), )),))

A szigorú TypeScript-beállítás itt megtérül. A #kod("strict") mellett a #kod("use", "Unknown", "In", "Catch", "Variables") is él, és az eslint típusos szabályai szólnak, ha egy ígéretet elfelejtettél kivárni. A kivárás nélküli #kod("invoke") hibája ugyanis sehol nem jelenik meg, csak a konzolon.

#place.flush()
#biz((("11.1", [Az #kod("invoke") típusparamétere állítás, nem ellenőrzés: a két nyelv típusai között semmi nem őrzi az egyezést.]), ("11.2", [A 2⁵³ fölötti egész számok a lapon pontatlanná válnak.]), ("11.3", [A #kod("Option") hiányzó értéke #kod("null"), nem #kod("undefined").]),), (("11.4", [Húsz-harminc parancs alatt elég egy kézzel írt hídfájl és két próba.]), ("11.5", [Fölötte megéri a generált hívófájl.]),), (("11.6", [Mikor lesz a #kod("tauri-specta") kettes változatából stabil kiadás?]),))

#place.flush()
#pagebreak(weak: true)
#resz([Harmadik rész], [A kapu], 3, rez, ((12, [A bizalmi határ]), (13, [Engedélyek]), (14, [A lap szabályzata]), (15, [Amit a hibák tanítanak]),))

#fejezet(12, "A bizalmi határ", [A felületed úgy viselkedik, mintha a tiéd lenne. Tervezd úgy, mintha már nem lenne az.], c: rez)
#kep("/03_KEPEK_RENDEREK/fotok/kapushid.jpg", 126mm, "12.1", [A monmouthi Monnow híd, a 13. század végéről. Az átkelő és a kapu ugyanaz az épület.], vag: 81.0mm)

A felület weblap, és a weblapokat fel szokták törni. Nem azért, mert rosszul írták őket, hanem mert idegen adatot jelenítenek meg: levelet, beillesztett szöveget, képet, egy másik program fájlját. Elég egyetlen hely, ahol az idegen szöveg HTML-ként kerül a lapra, és onnantól más kódja fut a te ablakodban.

Böngészőben az ilyen kód egy oldalt lát. Itt azt látja, amit a híd megenged neki. Ha a híd mindent megenged, akkor a gépet.

#kep("/02_ILLUSZTRACIOK/hatarok.svg", 126.0mm, "12.2", [A négy gyűrű. Egy áttört gyűrű mögött mindig ott van a következő, de mindegyik csak azt fogja meg, amire való.])

== Kinek mennyit hiszünk

A Tauri két részre osztja a világot. A magban, vagyis a Rust-kódban megbízunk: ő mindent megtehet, amit a felhasználó. A webnézetben nem bízunk~#hiv(41). A híd a kettő között van, ezért ott áll a kapu, és nem a lapon.

#tabla([Ami a felületen van, az nem védelem], ([ezt írod a lapra], [ezt teszi a bejutott kód],), (([letiltott gomb], [meghívja a parancsot közvetlenül],), ([ellenőrzés beküldés előtt], [kihagyja],), ([rejtett menüpont], [nem érdekli],), ([„csak a beállításlap hívja”], [bárhonnan hívja, ha az ablaknak van joga],), ([jelszó a JavaScript-változóban], [kiolvassa],),), (56.50, 69.50,), egyben: true)

Ettől ezek még hasznosak, a felhasználót segítik. De mindegyiknek meg kell lennie a túlsó parton is.

#kodlap([A határ a magban.], [A lap is számolja a betűket, de ez a hely dönt.], "cedula/src-tauri/src/adat.rs", false, ((0, (("k", "impl "), ("", "Vazlat {"), )), (4, (("c", "    /// Itt a határ: ami ezen átjut, abban már megbízunk."), )), (4, (("k", "    pub fn "), ("f", "ellenoriz"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "Eredmeny"), ("", "<"), ("t", "Self"), ("", "> {"), )), (8, (("k", "        let "), ("", "cim = "), ("t", "self"), ("", ".cim.trim().to_owned();"), )), (8, (("k", "        if "), ("", "cim.is_empty() {"), )), (12, (("k", "            return "), ("t", "Err"), ("", "(Hiba::Ervenytelen("), )), (16, (("s", "                \"A cím nem lehet üres.\""), ("", ".into(),"), )), (12, (("", "            ));"), )), (8, (("", "        }"), )), (8, (("k", "        if "), ("", "cim.chars().count() > CIM_MAX {"), )), (12, (("k", "            let "), ("", "szoveg = "), ("f", "format!"), ("", "("), ("s", "\"A cím legfeljebb {CIM_MAX} jel.\""), ("", ");"), )), (12, (("k", "            return "), ("t", "Err"), ("", "(Hiba::Ervenytelen(szoveg));"), )), (8, (("", "        }"), )), (8, (("k", "        if "), ("t", "self"), ("", ".szoveg.chars().count() > SZOVEG_MAX {"), )), (12, (("k", "            return "), ("t", "Err"), ("", "(Hiba::Ervenytelen("), ("s", "\"Túl hosszú szöveg.\""), ("", ".into()));"), )), (8, (("", "        }"), )), (8, (("t", "        Ok"), ("", "("), ("t", "Self "), ("", "{ cim, szoveg: "), ("t", "self"), ("", ".szoveg })"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

== Honnan jöhet a baj

Négy irányból, és mindegyikre más a válasz.

#emph[Az adatból.] Egy cédula szövege is lehet kód. A Cédula minden szöveget #kod("textContent") útján tesz a lapra, HTML-ként sosem, és ezt próba őrzi. Ez az első gyűrű, és a legolcsóbb.

#emph[A függőségből.] Az npm-csomag, amelyet a felület behúz, ugyanazzal a joggal fut, mint a te kódod. Kutatók 174 rosszindulatú csomagot gyűjtöttek össze, amelyet valódi támadásban használtak~#hiv(18). A Rust-csomagoknál nagyobb a tét: azok a magban futnak, minden joggal, sőt már fordítás közben is.

#emph[Idegen lapból.] Ha a program külső webhelyet is megnyit az ablakában, az a webhely onnantól az ablakodban fut.

#emph[A felhasználó nevében.] Saját hivatkozás, megnyitott fájl, vágólap. Ezeket kívülről is küldheti valaki.

#kep("/03_KEPEK_RENDEREK/fotok/trezor.jpg", 126mm, "12.3", [Egy minnesotai bank páncéltermének ajtaja. A vastagsága nem segít, ha valaki nyitva hagyta.], vag: 78.7mm)

== Mit fog meg a kapu, és mit nem

A leírás ezt becsületesen felsorolja, és érdemes fejből tudni~#hiv(27). A kapu csökkenti a kárt, ha a felületet feltörték. Megakadályozza, hogy véletlenül kiadj egy veszélyes parancsot. Nem véd viszont a rossz Rust-kód ellen, a túl tág hatókör ellen, a webnézet saját hibái ellen és a beépített csomagok ellen.

#doboz([Miért nem elég a híd megfigyelése], [Egy régi elv szerint minden hozzáférést ellenőrizni kell, minden alkalommal, és alapból tiltani kell. Saltzer és Schroeder 1975-⁠ben írta le, a legkisebb jogosultság elvével együtt~#hiv(20). A Tauri kapuja ennek az elvnek a mai alakja, ablakonként.])

A legkisebb jogosultság itt nagyon gyakorlatias dolog. Aki feltöri a beállításablakot, az a témát tudja átállítani. A cédulákat nem látja, mert annak az ablaknak nincs rá joga. Ezért éri meg a szétválasztás: nem a feltörés lesz nehezebb, hanem a zsákmány kisebb.

== Egy régi támadás, lépésről lépésre

A Bishop Fox kutatói nyílt forrású Tauri-programokat vizsgáltak, még az egyes változaton~#hiv(4). Az egyikben ez volt a lánc: a program Markdown-szöveget jelenített meg, tisztítás nélkül, tehát a szövegbe írt szkript lefutott. A program engedélyezett minden hívást. A szkript ezért fájlt írt a program mappájába, aztán megnyitotta. Kész, idegen kód fut a gépen.

Egyetlen lépés sem a Tauri hibája volt. Az első a felületé, a többi a beállításé. Ők így foglalták össze: nem az a kérdés, lehet-⁠e kihasználni, hanem hogy hogyan, és a beállítások átnézése lett a legfontosabb.

#lepesek([A saját programod fenyegetései, fél óra alatt], ([Írd fel, honnan jön be idegen adat: fájl, vágólap, hálózat, hivatkozás.], [Mindegyikhez írd oda, hol jelenik meg a lapon, és hogyan kerül oda.], [Írd fel az összes parancsot, amelyet a felület hívhat.], [Mindegyikhez írd oda: mi a legrosszabb, amit ezzel meg lehet tenni.], [Ahol a válasz súlyos, ott kérdezzen a mag, ne a lap.], [Amit senki nem hív, azt vedd ki.],))

A Cédulánál ez a lista rövid volt, és így is kiderült belőle valami: a törlés visszavonhatatlan. A bejutott kód minden cédulát letörölhetne. Ezért van a beállítások közt a „Törlés előtt kérdezzen”, és ezért #emph[a mag] kérdez, rendszerablakkal, amelyet a lap nem tud lenyomni a felhasználó helyett.

#place.flush()
#biz((("12.1", [A mag minden jogot megkap, amit a felhasználó, a webnézet csak azt, amit a híd megenged.]), ("12.2", [A felületen végzett ellenőrzés nem biztonsági határ.]), ("12.3", [A kapu nem véd a hibás Rust-kód, a tág hatókör, a webnézet hibája és a beépített csomag ellen.]),), (("12.4", [A legtöbb feltört Tauri-program nem a keret hibája miatt lesz sebezhető, hanem a felület tisztítatlan tartalma és a laza beállítás miatt.]),), (("12.5", [Mennyire jellemzők ma, a kettes változatban, a túl tág jogosítványok? Széles körű felmérést nem találtam róla.]),))

#place.flush()
#fejezet(13, "Engedélyek", [Letiltottam egy parancsot az egyik ablakban, és a másikban sem működött többé. Nem hiba volt: a tiltás nem ablakra szól.], c: rez)
#kep("/03_KEPEK_RENDEREK/fotok/papirusz.jpg", 126.0mm, "13.1", [Kiutazási engedély Egyiptomból, 722. január 24-⁠ről. Rajta van, ki, hová és meddig mehet. A jogosítvány ma is ugyanezt a három kérdést kérdezi.])

#kep("/02_ILLUSZTRACIOK/engedelymodell.svg", 126.0mm, "13.2", [A négy szint. A parancs a legkisebb egység, a jogosítvány köti ablakhoz.])

#tabla([Négy szó, amelyet nem szabad összekeverni], ([név], [angolul], [mit mond meg],), (([engedély], [permission], [melyik parancs hívható],), ([hatókör], [scope], [milyen adattal],), ([engedélykészlet], [set], [több engedély egy néven],), ([jogosítvány], [capability], [melyik ablak kapja meg mindezt],),), (37.12, 27.73, 61.15,), egyben: true)

== A saját parancsod alapból nyitva áll

Ez a rendszer legfontosabb meglepetése. A bővítmények parancsai zárva indulnak, a te saját parancsaid viszont nem: minden ablakból hívhatók, jogosítvány nélkül~#hiv(27). A kapu csak akkor kezd el velük foglalkozni, ha a #kod("build.rs") fájlban felsorolod őket.

#kodlap([Kilenc név.], [Ettől a sortól kezdve minden saját parancshoz jog kell.], "cedula/src-tauri/build.rs", false, ((0, (("c", "/// Amit a felület hívhat. Ha itt van a neve, csak joggal hívható."), )), (0, (("k", "const "), ("", "PARANCSOK: "), ("k", "&"), ("", "[&"), ("t", "str"), ("", "] = &["), )), (4, (("s", "    \"cedula_lista\""), ("", ","), )), (4, (("s", "    \"cedula_letrehoz\""), ("", ","), )), (4, (("s", "    \"cedula_modosit\""), ("", ","), )), (4, (("s", "    \"cedula_torol\""), ("", ","), )), (4, (("s", "    \"cedula_behoz\""), ("", ","), )), (4, (("s", "    \"cedula_szoszam\""), ("", ","), )), (4, (("s", "    \"cedula_varakozo\""), ("", ","), )), (4, (("s", "    \"beallitas_olvas\""), ("", ","), )), (4, (("s", "    \"beallitas_ir\""), ("", ","), )), (0, (("", "];"), )), (0, ()), (0, (("k", "fn "), ("f", "main"), ("", "() {"), )), (4, (("k", "    let "), ("", "kapu = tauri_build::AppManifest::new().commands(PARANCSOK);"), )), (4, (("k", "    let "), ("", "jellemzok = tauri_build::Attributes::new().app_manifest(kapu);"), )), (4, (("", "    tauri_build::try_build(jellemzok)"), )), (8, (("", "        .expect("), ("s", "\"hibás beállítás vagy jogosultság\""), ("", ");"), )), (0, (("", "}"), )),))

A fordítás mindegyikhez készít egy #kod("allow-") és egy #kod("deny-") kezdetű engedélyt, kötőjeles névvel. A csoportokat te írod.

#kodlap([Két készlet: olvasás és írás.], [A nevük a jogosítványban is ez.], "cedula/src-tauri/permissions/cedula.toml", false, ((0, (("c", "# A saját parancsok jogai, csoportokban. Az allow-… jogokat a"), )), (0, (("c", "# build.rs listájából a fordítás írja meg."), )), (0, ()), (0, (("k", "[[set]]"), )), (0, (("", "identifier = "), ("s", "\"olvasas\""), )), (0, (("", "description = "), ("s", "\"Cédulák listázása és keresése, szövegszámlálás.\""), )), (0, (("", "permissions = ["), )), (2, (("s", "  \"allow-cedula-lista\""), ("", ","), )), (2, (("s", "  \"allow-cedula-szoszam\""), ("", ","), )), (2, (("s", "  \"allow-cedula-varakozo\""), ("", ","), )), (0, (("", "]"), )), (0, ()), (0, (("k", "[[set]]"), )), (0, (("", "identifier = "), ("s", "\"iras\""), )), (0, (("", "description = "), ("s", "\"Cédulák létrehozása, átírása, törlése, behozása.\""), )), (0, (("", "permissions = ["), )), (2, (("s", "  \"allow-cedula-letrehoz\""), ("", ","), )), (2, (("s", "  \"allow-cedula-modosit\""), ("", ","), )), (2, (("s", "  \"allow-cedula-torol\""), ("", ","), )), (2, (("s", "  \"allow-cedula-behoz\""), ("", ","), )), (0, (("", "]"), )),))

#kodlap([A főablak teljes jogosítványa.], [Nincs benne default egyetlen bővítménytől sem.], "cedula/src-tauri/capabilities/fo.json", false, ((0, (("", "{"), )), (2, (("k", "  \"$schema\""), ("", ": "), ("s", "\"../gen/schemas/desktop-schema.json\""), ("", ","), )), (2, (("k", "  \"identifier\""), ("", ": "), ("s", "\"fo\""), ("", ","), )), (2, (("k", "  \"description\""), ("", ": "), ("s", "\"A főablak: cédulák, és böngészőben nyíló hivatkozás.\""), ("", ","), )), (2, (("k", "  \"windows\""), ("", ": ["), ("s", "\"main\""), ("", "],"), )), (2, (("k", "  \"permissions\""), ("", ": ["), )), (4, (("s", "    \"olvasas\""), ("", ","), )), (4, (("s", "    \"iras\""), ("", ","), )), (4, (("s", "    \"allow-beallitas-olvas\""), ("", ","), )), (4, (("s", "    \"core:event:allow-listen\""), ("", ","), )), (4, (("s", "    \"core:event:allow-unlisten\""), ("", ","), )), (4, (("", "    {"), )), (6, (("k", "      \"identifier\""), ("", ": "), ("s", "\"opener:allow-open-url\""), ("", ","), )), (6, (("k", "      \"allow\""), ("", ": [{ "), ("k", "\"url\""), ("", ": "), ("s", "\"https://*\" "), ("", "}]"), )), (4, (("", "    }"), )), (2, (("", "  ]"), )), (0, (("", "}"), )),))

#kep("/03_KEPEK_RENDEREK/fotok/utlevel.jpg", 116.6mm, "13.3", [Az első japán útlevelek egyike, 1866-⁠ból. Név, úti cél, pecsét.])

Ezt a sort kevesen írják meg: 32 kettes változatú programot néztem át, és kettőben volt meg. A többiben a saját parancsok szabadon hívhatók minden ablakból. Aki idegen lapot nem tölt be, annál ez ma talán nem baj. Az első külső ablaknál az lesz.

== Hogyan dönt a kapu

#kep("/02_ILLUSZTRACIOK/kapudontes.svg", 126.0mm, "13.4", [A kapu kérdései sorrendben. Lefelé megy tovább a hívás, oldalt eldől a sorsa.])

Előbb a tiltást nézi, aztán az engedélyt. És itt jön a nyitó mondat magyarázata. Az engedélynél az ablak címkéje is számít, a tiltásnál csak az, hogy a hívás helyi lapról jött-⁠e. Egyetlen #kod("deny") bárhol, és a parancs mindenhol tiltott.

#kodlap([A próba, amely megmutatja.], [Az egyik ablak engedélyt kap, a másik tiltást.], "probak/tests/kapu.rs", false, ((0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "a_tiltas_viszont_mindenkire"), ("", "() {"), )), (4, (("k", "    let "), ("", "app = app();"), )), (4, (("k", "    for "), ("", "jog "), ("k", "in "), ("", "["), )), (8, (("s", "        r#\"{ \"identifier\": \"a\", \"windows\": [\"egy\"],"), )), (13, (("s", "             \"permissions\": [\"allow-alfa\"] }\"#"), ("", ","), )), (8, (("s", "        r#\"{ \"identifier\": \"b\", \"windows\": [\"ketto\"],"), )), (13, (("s", "             \"permissions\": [\"deny-alfa\"] }\"#"), ("", ","), )), (4, (("", "    ] {"), )), (8, (("", "        app.add_capability(jog).expect("), ("s", "\"jog\""), ("", ");"), )), (4, (("", "    }"), )), (4, (("k", "    let "), ("", "egy = ablak(&app, "), ("s", "\"egy\""), ("", ");"), )), (4, (("k", "    let "), ("", "h = hiv(&egy, "), ("s", "\"alfa\""), ("", ").expect_err("), ("s", "\"a másik ablak tiltása miatt\""), ("", ");"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"{h}\""), ("", ");"), )), (0, (("", "}"), )),))

#kodlap([A válasz az engedélyt kapott ablaknak.], none, "", true, ((0, (("", "alfa explicitly denied on origin local"), )), (0, (("", "referenced by: capability: b, permission: deny-alfa"), )),))

Következmény: a tiltás ritkán jó eszköz. Ne adj sokat, hogy aztán elvegyél belőle. Adj keveset. A #kod("deny") arra való, hogy egy kész, túl bő készletből az egész programra nézve kivegyél valamit.

== A hibaüzenet elárulja a megoldást

Fejlesztői fordításban a kapu részletesen beszél. A Cédula beállításablakából cédulákat kértem:

#kodlap([Fejlesztői fordítás: melyik ablak, mi hiányzik, és kinek van meg.], none, "", true, ((0, (("", "cedula_lista not allowed on window \"beallitasok\","), )), (2, (("", "  webview \"beallitasok\", URL: local"), )), (0, (("", "allowed on: [windows: \"main\", URL: local]"), )), (0, (("", "referenced by: capability: fo, permission: allow-cedula-lista"), )),))

A kiadott programban ugyanez egyetlen mondat: „Command cedula\_lista not allowed by ACL”. Ez szándékos, a támadó ne kapjon térképet. A hibakeresést ezért fejlesztői fordításban végezd.

== A hatókör

Az engedély azt mondja meg, hívható-⁠e a parancs. A hatókör azt, hogy milyen adattal. A Cédula a szövegben álló hivatkozást megnyitja a böngészőben, de csak a #kod("https") címet: ez a hatókör.

#kodlap([Négy cím, amelynek nem szabad átjutnia.], [A lap maga is csak #kod("https") címből csinál gombot, de a bejutott kódot ez nem érdekli.], "cedula/src-tauri/src/proba.rs", false, ((0, (("c", "/// Csak a tiltást próbáljuk ki: a jó cím tényleg megnyitná a böngészőt."), )), (0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "a_lap_csak_https_cimet_nyithat"), ("", "() {"), )), (4, (("k", "    let "), ("", "app = app();"), )), (4, (("k", "    let "), ("", "fo = ablak(&app, "), ("s", "\"main\""), ("", ");"), )), (4, (("k", "    for "), ("", "cim "), ("k", "in "), ("", "["), )), (8, (("s", "        \"http://pelda.hu\""), ("", ","), )), (8, (("s", "        \"file:///etc/passwd\""), ("", ","), )), (8, (("s", "        \"javascript:alert(1)\""), ("", ","), )), (8, (("s", "        \"smb://pelda.hu/mappa\""), ("", ","), )), (4, (("", "    ] {"), )), (8, (("k", "        let "), ("", "h = hiv(&fo, "), ("s", "\"plugin:opener|open_url\""), ("", ", json!({ "), ("s", "\"url\""), ("", ": "), ("t", "cim "), ("", "}))"), )), (12, (("", "            .expect_err(cim);"), )), (8, (("f", "        assert_eq!"), ("", "(h, "), ("f", "format!"), ("", "("), ("s", "\"Not allowed to open url {cim}\""), ("", "));"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

#doboz([Fontos], [A hatókört nem a kapu tartatja be, hanem maga a parancs. A keret csak odaadja neki a listát~#hiv(28). A hivatalos bővítmények megnézik. A te parancsod csak akkor nézi meg, ha megírtad.])

A fájlrendszer hatóköre tele van apró szabállyal. Kipróbáltam egyet, a #kod("$TEMP/", "hidmeres/", "*") mintát:

#tabla([Mit enged a csillag], ([kért fájl], [válasz],), (([#kod("tiz.bin") a mappában], [200, megjött],), ([#kod("al/mely.txt"), egy almappában], [403],), ([#kod(".rejtett"), ponttal kezdődő], [403],), ([#kod("al/../tiz.bin"), kerülő úton], [403],), ([a mappán kívüli fájl], [403],),), (80.89, 45.11,), egyben: true)

Az egy csillag tehát egy mappára szól, a rejtett fájl nem fér bele. A két csillag, a #kod("**"), az almappákat is viszi. A ponttal kezdődő fájlokhoz külön minta kell, ez Unixon meglepheti az embert.

Webcímeknél is van egy csapda. A #kod("https://", "*.", "pelda.", "hu") illeszkedik az #kod("app.pelda.hu") címre, de magára a #kod("pelda.hu") címre nem. Ha mindkettő kell, mindkettőt írd le.

== Ami a default mögött van

Minden bővítménynek van egy #kod("default") készlete, és a legtöbb leírás ezt javasolja. Nézd meg, mielőtt beírod: a #kod("core:default") például kilenc másik alapkészletet húz be, benne a menü és a tálca összes parancsával. A Cédula nem kéri. Ami neki kellett, két név: #kod("core:", "event:", "allow-", "listen") és #kod("core:", "event:", "allow-", "unlisten").

#lepesek([Így szűkíts egy kész programot], ([Sorold fel a saját parancsaidat a #kod("build.rs") fájlban. Ettől minden elromlik, ez jó jel.], [Futtasd fejlesztői módban, és olvasd a konzolt.], [Minden „not allowed” üzenetnél add hozzá pontosan azt az egy engedélyt, amelyet kér.], [Járd végig az összes ablakot és menüpontot.], [Ablakonként külön jogosítványfájlt írj, egyik se legyen csillagra kiadva.], [A végén vedd ki a #kod("default") készleteket, és nézd meg, mi hiányzik.], [Írj rá próbát, hogy a szűkebb ablak a bővebb jogait ne érje el.],))

Az utolsó pontot a Cédulában is érdemes megnézni. Húsz sor, és onnantól nem lehet észrevétlenül elrontani.

#kodlap([Ablak nélkül, de a valódi jogosítványfájlokkal fut.], none, "cedula/src-tauri/src/proba.rs", false, ((0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "a_beallitasablak_nem_fer_a_cedulakhoz"), ("", "() {"), )), (4, (("k", "    let "), ("", "app = app();"), )), (4, (("k", "    let "), ("", "fo = ablak(&app, "), ("s", "\"main\""), ("", ");"), )), (4, (("k", "    let "), ("", "b = ablak(&app, "), ("s", "\"beallitasok\""), ("", ");"), )), (4, (("k", "    let "), ("", "ures = || json!({ "), ("s", "\"keresett\""), ("", ": "), ("s", "\"\" "), ("", "});"), )), (0, ()), (4, (("f", "    assert!"), ("", "(hiv(&fo, "), ("s", "\"cedula_lista\""), ("", ", ures()).is_ok());"), )), (4, (("f", "    assert!"), ("", "(hiv(&b, "), ("s", "\"beallitas_olvas\""), ("", ", json!({})).is_ok());"), )), (0, ()), (4, (("k", "    let "), ("", "h = hiv(&b, "), ("s", "\"cedula_lista\""), ("", ", ures()).expect_err("), ("s", "\"tiltott\""), ("", ");"), )), (4, (("k", "    let "), ("", "h = h.as_str().expect("), ("s", "\"szöveg\""), ("", ").to_owned();"), )), (4, (("f", "    assert!"), ("", "(h.contains("), ("s", "\"not allowed\""), ("", "), "), ("s", "\"{h}\""), ("", ");"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"{h}\""), ("", ");"), )), (0, ()), (4, (("k", "    let "), ("", "ir = json!({ "), ("s", "\"uj\""), ("", ": { "), ("s", "\"tema\""), ("", ": "), ("s", "\"sotet\" "), ("", "} });"), )), (4, (("f", "    assert!"), ("", "(hiv(&fo, "), ("s", "\"beallitas_ir\""), ("", ", ir).is_err());"), )), (4, (("k", "    let "), ("", "idegen = ablak(&app, "), ("s", "\"idegen\""), ("", ");"), )), (4, (("f", "    assert!"), ("", "(hiv(&idegen, "), ("s", "\"cedula_lista\""), ("", ", ures()).is_err());"), )), (0, (("", "}"), )),))

== A címke a határ

A jogosítvány ablakcímkére szól, nem az ablak címére. A #kod("lap-*") minta a #kod("lap-1") és a #kod("lap-1-2") ablakra is illik, a #kod("lap") nevűre nem. Ha futás közben nyitsz ablakot, a címkével a jogait is kiosztod, ezért azt ne a felület adja meg.

Több jogosítvány ugyanarra az ablakra összeadódik, tehát a teljes képhez mindet látni kell. A Cédula teljes jogosultsági lapja az E függelékben van.

#place.flush()
#biz((("13.1", [A saját parancsok jogosítvány nélkül minden ablakból hívhatók, amíg a #kod("build.rs") fel nem sorolja őket.]), ("13.2", [A tiltás minden ablakra érvényes, bármelyik jogosítványban áll.]), ("13.3", [A hatókört nem a kapu, hanem maga a parancs tartatja be.]), ("13.4", [Kiadott programban a hibaüzenet nem részletes.]),), (("13.5", [Engedélyekből felépíteni a jogosítványt biztonságosabb, mint egy bő készletből tiltásokkal faragni.]),), (("13.6", [Miért nyitott alapból a saját parancs? A 3.0 alfájában is az, bár ott már egyetlen engedély is lefedheti az összeset. Ez a végleges kiadásig még változhat.]),))

#place.flush()
#fejezet(14, "A lap szabályzata", [Bejuttattam egy idegen kódot a saját programomba, és nyolc úton próbáltam kivinni vele egy szót. Hetet megfogott a szabályzat. A nyolcadik egy közönséges hivatkozás volt.], c: rez)
A tartalombiztonsági szabályzat, röviden CSP, egy lista arról, honnan tölthet be a lap bármit, és kivel beszélhet. A böngésző tartatja be. Ha a felületre mégis bejut idegen kód, ez a második gyűrű.

== A szabályzat ára egy sor

#kodlap([A Cédula szabályzata.], [Mindent a saját csomagjából tölt, és csak a híddal beszél.], "cedula/src-tauri/tauri.conf.json", false, ((0, (("k", "\"csp\""), ("", ": {"), )), (2, (("k", "  \"default-src\""), ("", ": "), ("s", "\"'self'\""), ("", ","), )), (2, (("k", "  \"connect-src\""), ("", ": "), ("s", "\"ipc: http://ipc.localhost\""), ("", ","), )), (2, (("k", "  \"object-src\""), ("", ": "), ("s", "\"'none'\""), ("", ","), )), (2, (("k", "  \"base-uri\""), ("", ": "), ("s", "\"'none'\""), ("", ","), )), (2, (("k", "  \"form-action\""), ("", ": "), ("s", "\"'none'\""), )), (0, (("", "}"), )),))

#tabla([Sorról sorra], ([sor], [mit jelent],), (([#kod("default-", "src 'self'")], [ami nincs külön említve, csak a saját csomagból jöhet],), ([#kod("connect-", "src ipc: …")], [hálózat nincs, csak a híd. Két alakja van, a három rendszer miatt mindkettő kell],), ([#kod("object-", "src 'none'")], [beágyazott régi tartalom nincs],), ([#kod("base-", "uri 'none'")], [a relatív hivatkozások alapját senki nem írhatja át],), ([#kod("form-", "action 'none'")], [űrlapot sehová nem küld],),), (33.03, 92.97,), egyben: true)

A Tauri fordításkor kiegészíti: a saját szkriptjeidhez ujjlenyomatot, a stílusokhoz egyszeri azonosítót tesz~#hiv(31). Ennek van egy mellékhatása. Ha a szabályzatban ujjlenyomat is szerepel, a böngésző figyelmen kívül hagyja az #kod("'unsafe-", "inline'") szót. Az a könyvtár, amely futás közben tesz stílust a lapra, fejlesztéskor működik, a kész programban nem. Ezért kell a kész programot is megnézni.

== A kísérlet

A kész Cédula lapjába beírtam egy szkriptet, mintha egy hiba miatt jutott volna be. Mellette futott egy figyelő a saját gépemen, amely feljegyezte, mi jut el hozzá.

#tabla([Nyolc út kifelé, a kész programban, macOS-en], ([próbálkozás], [eredmény],), (([#kod("onerror") a képen, benne kód], [nem futott le],), ([új #kod("<script>") a lapra, beírt kóddal], [nem futott le],), ([új #kod("<script>"), idegen címről], [nem töltődött be],), ([#kod("fetch") idegen címre], [elutasítva],), ([kép idegen címről, a szó a címben], [nem indult el],), ([beágyazott idegen lap], [nem töltődött be],), ([űrlap elküldése], [nem ment el],), ([#kod("location.", "href = \"http://…/?adat=", "titok\"")], [#emph[átment]],),), (83.06, 42.94,), egyben: true)

#kep("/03_KEPEK_RENDEREK/fotok/forgokereszt.jpg", 126mm, "14.1", [Régi forgókeresztek a New York-i metró múzeumában. Mindegyik jól zár, csak a mellette lévő ajtót kell észben tartani.], vag: 83.4mm)

A szabályzat azt mondja meg, mit tölthet be a lap. Azt nem, hogy hová mehet. Ha a lap egyszerűen átlép egy másik címre, és a cím végére odaírja, amit elvinne, az nem betöltés, hanem utazás. A figyelőm egy pillanat alatt megkapta a szót.

Az idegen lap ráadásul a te ablakodban nyílt meg, és a hidat is ott találta. Megpróbálta használni.

#kodlap([Amit az idegen lap visszajelentett.], [A kapu itt megfogta.], "", true, ((0, (("", "van híd; elutasítva: Command cedula_lista not allowed by ACL"), )),))

Ez a két gyűrű közti munkamegosztás. A szabályzat nem vette észre az utazást, a kapu viszont tudta, hogy a hívás már nem a saját lapról jön. A szó viszont addigra kint volt.

== A nyolcadik út lezárása

#kodlap([Húsz sor, saját bővítmény.], [A lap csak a saját címén maradhat.], "cedula/src-tauri/src/lib.rs", false, ((0, (("c", "/// A tartalomszabályzat az elnavigálást nem fogja meg: a lap egy idegen"), )), (0, (("c", "/// cím végén kivihetné az adatot. Ezért a saját címén marad."), )), (0, (("k", "fn "), ("f", "orseg"), ("", "<R: "), ("t", "Runtime"), ("", ">() -> "), ("t", "tauri"), ("", "::plugin::TauriPlugin<R> {"), )), (4, (("", "    tauri::plugin::Builder::new("), ("s", "\"orseg\""), ("", ")"), )), (8, (("", "        .on_navigation(|_, cim| {"), )), (12, (("k", "            let "), ("", "marad = sajat_lap(cim);"), )), (12, (("k", "            if "), ("", "!marad {"), )), (16, (("", "                log::warn!("), ("s", "\"tiltott navigáció: {:?}\""), ("", ", cim.host_str());"), )), (12, (("", "            }"), )), (12, (("", "            marad"), )), (8, (("", "        })"), )), (8, (("", "        .build()"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "fn "), ("f", "sajat_lap"), ("", "(cim: "), ("k", "&"), ("t", "Url"), ("", ") -> "), ("t", "bool "), ("", "{"), )), (4, (("k", "    match "), ("", "(cim.scheme(), cim.host_str()) {"), )), (8, (("", "        ("), ("s", "\"tauri\""), ("", ", "), ("t", "Some"), ("", "("), ("s", "\"localhost\""), ("", ")) => "), ("n", "true"), ("", ","), )), (8, (("", "        ("), ("s", "\"http\" "), ("", "| "), ("s", "\"https\""), ("", ", "), ("t", "Some"), ("", "("), ("s", "\"tauri.localhost\""), ("", ")) => "), ("n", "true"), ("", ","), )), (8, (("c", "        // `tauri dev` alatt a lap a helyi kiszolgálóról jön"), )), (8, (("", "        ("), ("s", "\"http\""), ("", ", "), ("t", "Some"), ("", "("), ("s", "\"localhost\""), ("", ")) => "), ("f", "cfg!"), ("", "(dev),"), )), (8, (("", "        _ => "), ("n", "false"), ("", ","), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

A keret minden navigáció előtt megkérdezi a bővítményeket, és egyetlen nem elég, hogy ne történjen meg~#hiv(38). Újrafordítottam a programot, és megismételtem a kísérletet. A figyelőhöz semmi nem érkezett, a naplóban pedig ott volt: „tiltott navigáció”.

#doboz([Tedd be te is], [Ezt a leírás a szabályzatnál nem említi, a sablonban sincs benne. Ha a programodnak nem kell külső lapot megnyitnia, húsz sor az egész. Ha kell, sorold fel, melyiket.])

== Amit a szabályzat nem old meg

#kep("/03_KEPEK_RENDEREK/fotok/zsilip.jpg", 126mm, "14.2", [C. Michael Foale csukja a légzsilipet az STS–103 repülésen. Egyszerre csak az egyik ajtó lehet nyitva.], vag: 83.4mm)

Egy 2016-⁠os vizsgálat több mint másfél millió gépnévnél nézte meg a webhelyek szabályzatait, és azt találta, hogy a szkripteket korlátozó szabályzatok 94,68 százaléka hatástalan volt~#hiv(80). A leggyakoribb ok a túl bő lista volt: egy megengedett külső kiszolgáló, amelyen bárki elhelyezhet kódot. A tanulság itt is érvényes. Ne engedélyezz külső szkriptforrást, tedd be a csomagba, amit használsz.

#tabla([Amit a szabályzatba ne írj], ([kísértés], [miért ne],), (([#kod("'unsafe-eval'")], [szövegből kódot csinál, a bejutott szövegből is],), ([#kod("https:") egymagában], [az egész internet],), ([#kod("data:") vagy #kod("blob:") a szkripteknél], [a támadó maga írja meg a „fájlt”],), ([külső betű- vagy szkriptkiszolgáló], [más dönti el, mi fut nálad],),), (55.69, 70.31,), egyben: true)

WebAssembly használatakor kell egy szó, a #kod("'wasm-", "unsafe-", "eval'"). Ez szűkebb, mint a #kod("'unsafe-eval'"), és a neve ellenére rendben van.

== Az elkülönítés

A Tauri ad még egy gyűrűt, amelyet kevesen kapcsolnak be. Az elkülönítés egy láthatatlan, homokozóba zárt lapot tesz a felület és a híd közé. Minden hívás átmegy rajta, és ő titkosítva adja tovább. Egy pici szkript ott megnézheti, vissza is dobhatja a hívást.

#kep("/02_ILLUSZTRACIOK/elkulonites.svg", 126.0mm, "14.3", [A hívás útja elkülönítéssel. A középső lap kódját te írod, és rövid.])

Mire jó? Arra, ha a felület függőségeiben nem bízol. A bejutott kód a hívást el tudja indítani, de az őrszkripten nem jut át, ha az figyeli, mikor mit szabad. Az ára: a feltöltés drágább, mert minden bájtot titkosít. Az üres hívás 0,18 helyett 0,26, egy tíz megabájtos feltöltés viszont 3 helyett 4257 ezredmásodperc.

#tabla([Kell-⁠e elkülönítés], ([helyzet], [válasz],), (([kevés függőség, szűk jogosítvány], [nem, a kapu elég],), ([sok npm-csomag, tág fájlhozzáférés], [igen],), ([nagy feltöltések a magba], [csak ha mást nem találsz],), ([külső lap az ablakban], [előbb azt szüntesd meg],),), (70.86, 55.14,), egyben: true)

A vizsgálók ezt a gyűrűt is megbontották: Androidon és Windowson ki tudták venni belőle a kulcsot, a hibát azóta javították~#hiv(19). Az elkülönítés tehát segít, de az első három gyűrű helyett nem jó.

#doboz([Bosszantó apróság], [Az elkülönítéshez a parancssori eszköz beleír egy kapcsolót a #kod("Cargo.toml") fájlba, és ott is hagyja. Ha később kikapcsolod a beállítást, a sima #kod("cargo clippy") érthetetlen hibával megáll. Töröld ki a kapcsolót kézzel.])

== Két további zár

A #kod("freeze", "Prototype") befagyasztja az objektumok közös ősét. Egy egész támadásfajta arra épül, hogy ezt az őst írja át, és így csempész értéket olyan helyre, ahová nem férne. A Cédulában be van kapcsolva, semmi nem romlott el tőle.

A fejlesztői eszközök kiadásban alapból nem nyithatók meg. Külön kapcsolóval lehet, de macOS-en ez nem nyilvános rendszerhívásokat használ, és az App Store visszadobja miatta.

#place.flush()
#biz((("14.1", [A tartalombiztonsági szabályzat az elnavigálást nem akadályozza meg, ezt külön kell tiltani az #kod("on_navigation") figyelővel.]), ("14.2", [Az idegen címre jutott lap a hidat megkapja, de jogosítvány nélkül a kapu elutasítja.]), ("14.3", [Az elkülönítés a feltöltést nagyságrendekkel lassítja.]),), (("14.4", [A szigorú szabályzat, a navigáció tiltása és az ablakonkénti jogosítvány együtt a legtöbb programnak elég, elkülönítés nélkül is.]),), (("14.5", [Bekerül-⁠e a navigáció tiltása a sablonba vagy a szabályzat leírásába?]),))

#place.flush()
#fejezet(15, "Amit a hibák tanítanak", [Tizenegy nyilvános közlemény négy év alatt. Sorban olvasva kiderül, hogy valójában négyféle hiba van, és kettő közülük többször is visszajött.], c: rez)
#kep("/03_KEPEK_RENDEREK/fotok/fiat.jpg", 126mm, "15.1", [Összetört Fiat 500 a torinói autómúzeumban. Öt csillagot kapott, és ezt csak így lehetett megtudni.], vag: 81.0mm)

A biztonsági közlemény nem szégyen. Szégyen az lenne, ha nem volnának. A Tauri mindet nyilvánosan leírja, a hiba okával együtt, és ettől ez a tizenegy szöveg ingyenes tankönyv.

#kep("/02_ILLUSZTRACIOK/kozlemenyek.svg", 126.0mm, "15.2", [A tizenegy közlemény időrendben, súlyosság szerint. Az azonos betű azonos hibafajta.])

== Első fajta: a minta többet enged, mint gondoltad

2022 és 2023 között négy közlemény szólt a fájlrendszer hatóköréről. A csillag átment a mappahatáron. A #kod("$HOME/*.key") minta engedte a #kod("$HOME/.", "ssh/", "secret.", "key") fájlt is, pedig az más mappában van, és rejtett~#hiv(62). Kijavították, aztán fél év múlva a ponttal kezdődő fájloknál visszajött~#hiv(61).

2025-⁠ben ugyanez egy bővítményben jelent meg. A #kod("shell") bővítmény #kod("open") parancsa a leírás szerint alapból csak #kod("http"), #kod("https") és #kod("mailto") címet nyitott meg. Valójában mindent. A #kod("file://") és az #kod("smb://") címmel idegen programot lehetett indítani~#hiv(57). 2026 augusztusában pedig kiderült, hogy a #kod("fs") bővítmény alapértelmezett tiltása az egyik adatmappában nem élt~#hiv(56).

A tanulság: #emph[a mintát ne olvasd, hanem próbáld ki]. Ha a hatókörödben csillag van, írj rá próbát olyan fájllal, amelynek nem szabad átmennie.

== Második fajta: kié ez a lap?

2023-⁠ban egy átirányítás elég volt ahhoz, hogy idegen webhely megkapja a hidat~#hiv(59). 2024-⁠ben a beágyazott lapról derült ki ugyanez: az iframe hívhatta azt, amit a gazdája~#hiv(55). Ekkor lett a hívókulcs, amelyet csak az a lap ismer, amelyet a mag maga készített elő.

A legszebb 2026 májusában jött. Windowson és Androidon a program #kod("app") nevű saját protokolljának a címe #kod("http://", "app.", "localhost"). Az ellenőrzés viszont csak az első pontig nézte a nevet, ezért a #kod("http://", "app.", "evil.", "com") is helyinek látszott~#hiv(60).

#kodlap([A hibás rész, a közlemény alapján, rövidítve.], [Az első pont utáni rész elveszett.], "", false, ((0, (("k", "let "), ("", "nev = cim"), )), (4, (("", "    .domain()"), )), (4, (("", "    .and_then(|d| d.split_once("), ("s", "'.'"), ("", "))"), )), (4, (("", "    .unwrap_or_default()"), )), (4, (("", "    ."), ("n", "0"), ("", ";"), )), (0, (("", "protokollok.contains_key(nev)"), )),))

A tanulság: #emph[címet egészben hasonlíts]. Ne az elejét, ne a végét, ne azt, hogy benne van-⁠e. A Cédula navigációs őre ezért a teljes gépnevet nézi, és próba is van rá, a #kod("tauri.", "localhost.", "pelda.", "hu") névvel.

== Harmadik fajta: megjósolható szám

#kepalvo("/03_KEPEK_RENDEREK/fotok/valto.jpg", 78.0mm, "15.3", [Kettős keresztezési kitérő a müncheni főpályaudvaron. Egy rossz állás elég, és a szerelvény máshová érkezik.])

Ez a legérdekesebb, mert kétszer történt meg, és közte volt egy vizsgálat.

A 2024-⁠es vizsgálat két lelete is arról szólt, hogy a bővítmények a megnyitott fájlokat és a hálózati válaszokat közös listában tartják, egyesével növekvő számmal. Aki a 7-⁠est kapta, az kipróbálhatta a 6-⁠ost, és egy másik ablak fájlját olvasta~#hiv(19). Kijavították.

2026 szeptemberében kiderült, hogy a mag csatornája ugyanígy működött. A nagy üzenetek közös sorban várakoztak, egyesével számozva, és aki elkérte a számot, az megkapta. Ráadásul ezt a belső parancsot a kapu kivételként átengedte~#hiv(58). A közlemény 7,6 pontot kapott a tízből.

A tanulság: #emph[a sorszám nem titok]. Ha egy azonosító birtoklása jogot ad, legyen véletlen, és legyen hozzákötve ahhoz, aki kapta.

== Negyedik fajta: a titok, ami kiment a csomaggal

2023 októberében nem a kód volt hibás, hanem a leírás. A példa azt javasolta a Vite-nak, hogy a #kod("TAURI_") kezdetű környezeti változókat adja át a felületnek. Ezek közé tartozott az aláírókulcs is. Aki követte a leírást, és kiadás közben beállította a kulcsot, annál a titkos kulcs bekerült a JavaScriptbe~#hiv(63).

A tanulság: #emph[a kész csomagot is át kell nézni]. Csomagold ki, és keress benne: jelszót, belső címet, útvonalat, kulcsot.

#kodlap([Tíz másodperc minden kiadás előtt.], none, "", true, ((0, (("k", "$ "), ("", "strings Cédula.app/Contents/MacOS/cedula | grep -iE 'secret|token|/Users/'"), )),))

== Mit találtak a vizsgálók

A második vizsgálat 2023 novemberétől 2024 augusztusáig tartott. Huszonhárom lelete van: 11 magas, 2 emelt, 3 közepes, 5 alacsony és 2 tájékoztató. A jelentés szerint mindet megoldották~#hiv(19).

#tabla([Öt lelet, amely a te programodban is ott lehet], ([lelet], [amit magadnál nézz meg],), (([a hatókörök minden ablakra összeolvadtak], [két ablak, két hatókör: írj rá próbát],), ([a fájlhatókör követte a szimbolikus hivatkozást], [felhasználó mappájába írsz-⁠e],), ([a fejlesztői kiszolgáló bárhonnan elérhető volt], [#kod("tauri dev") idegen hálózaton],), ([a hatókörben reguláris kifejezés volt, ezt senki nem sejtette], [pont és csillag a mintáidban],), ([a bejutott kód kivehette az elkülönítés kulcsát], [ne az legyen az egyetlen gyűrűd],),), (74.22, 51.78,), egyben: true)

Van a jelentésben egy ajánlás, amely nem hiba, hanem hiányérzet: kellene egy eszköz, amely megmutatja a fölösleges engedélyeket. A #kod("remove", "Unused", "Commands") beállítás ennek a fele. Azt hagyja ki a programból, amit a jogosítvány nem említ. Azt viszont, hogy a jogosítványban mi a fölösleges, továbbra is neked kell észrevenned.

== Hogyan értesülsz róla

#lepesek([Közlemények, mielőtt a hírekből tudnád meg], ([A GitHubon a tauri tárnál a „Watch” gombnál a „Security alerts” elég, nem kell minden értesítés.], [Futtasd hetente a #kod("cargo audit") és az #kod("npm audit") parancsot, gépi kiadásnál magától.], [Ha közlemény jön, előbb azt döntsd el, érint-⁠e: használod-⁠e azt a részt, és hogyan.], [Frissíts, fordíts, próbálj, adj ki. A frissítő ezért van a programban.], [Írd le a kiadási jegyzékbe, hogy biztonsági javítás.],))

A frissítés a mag oldalán nem elég. A Tauri a rendszer motorját használja, tehát a WebKit vagy a Chromium hibája nálad is hiba, és azt a rendszer javítja. Ha a felhasználó nem frissít rendszert, ezen te nem tudsz segíteni. Ez a könnyű csomag ára.

#place.flush()
#biz((("15.1", [2022 szeptembere és 2026 szeptembere között tizenegy nyilvános közlemény jelent meg a Taurihoz és bővítményeihez, ezek közül kettő magas súlyosságú.]), ("15.2", [A 2026-⁠os csatornahiba ugyanazt a mintát követi, mint a 2024-⁠es vizsgálat két lelete: közös sor, sorszámozott azonosító.]), ("15.3", [Az egyik közlemény nem kódhibáról, hanem hibás útmutatóról szól.]),), (("15.4", [A hibák négy fajtába sorolhatók: tág minta, eltévesztett eredet, megjósolható azonosító és kiszivárgó titok.]), ("15.5", [A saját programodban is ezeket érdemes keresni.]),), (("15.6", [Lesz-⁠e a keretben olyan eszköz, amely a fölösleges engedélyt magától megmutatja?]),))

#place.flush()
#pagebreak(weak: true)
#resz([Negyedik rész], [Az asztal], 4, tenger, ((16, [Ablakok]), (17, [Menü és tálca]), (18, [Fájlok és párbeszédek]), (19, [Adatbázis]), (20, [Külső programok]), (21, [Hálózat, hivatkozás, egy példány]),))

#fejezet(16, "Ablakok", [Becsuktam a program utolsó ablakát, és a program kilépett. macOS-en ezt senki nem várja, mégis ez az alap.], c: tenger)
Az ablaknak három neve van, és jó, ha nem keverednek. A #emph[címke] a kódban azonosítja, erre szól a jogosítvány is. A #emph[cím] az, amit a felhasználó a címsorban lát. A #emph[lap] pedig a HTML-fájl, amely benne fut. A Cédula főablakának címkéje #kod("main"), címe „Cédula”, lapja az #kod("index.html").

#kep("/03_KEPEK_RENDEREK/ablak_fo_vilagos_all.jpg", 125.9mm, "16.1", [A Cédula főablaka világos színekkel. Balra a kereső és a lista, jobbra a nyitott cédula.])

== Kétféleképpen születik

Ami mindig kell, az a beállítófájlba való, mert előbb elkészül, mint a program többi része. Ami néha kell, azt kódból nyitod meg, amikor kérik.

#kodlap([A beállításablak.], [Ha már nyitva van, csak előjön, nem lesz belőle kettő.], "cedula/src-tauri/src/ablakok.rs", false, ((0, (("c", "/// A címke alapján kapja meg a maga szűkebb jogait."), )), (0, (("k", "pub fn "), ("f", "beallitasok"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>) -> "), ("t", "tauri"), ("", "::"), ("t", "Result"), ("", "<()> {"), )), (4, (("k", "    if let "), ("t", "Some"), ("", "(van) = app.get_webview_window(BEALLITASOK) {"), )), (8, (("k", "        return "), ("", "van.set_focus();"), )), (4, (("", "    }"), )), (4, (("k", "    let "), ("", "lap = WebviewUrl::App("), ("s", "\"beallitasok.html\""), ("", ".into());"), )), (4, (("", "    WebviewWindowBuilder::new(app, BEALLITASOK, lap)"), )), (8, (("", "        .title("), ("s", "\"Beállítások\""), ("", ")"), )), (8, (("", "        .inner_size("), ("n", "440.0"), ("", ", "), ("n", "290.0"), ("", ")"), )), (8, (("", "        .resizable("), ("n", "false"), ("", ")"), )), (8, (("", "        .build()?;"), )), (4, (("t", "    Ok"), ("", "(())"), )), (0, (("", "}"), )),))

#doboz([Csapda], [Windowson az ablaknyitás lefagy, ha szinkron parancsból vagy eseménykezelőből hívod. A függvény leírása is figyelmeztet rá~#hiv(23). Aszinkron parancsból vagy külön szálról biztonságos. macOS-en ebből semmit nem veszel észre, tehát a hiba a felhasználóidnál derül ki.])

#kep("/03_KEPEK_RENDEREK/ablak_beallitasok_vilagos_all.jpg", 63.3mm, "16.2", [A beállításablak. Kicsi, nem méretezhető, és a cédulákhoz nincs joga.])

== Az ablak élete

A sorrendet megnéztem egy valódi programban, macOS-en. Az első bezárást szándékosan visszatartottam.

#kep("/02_ILLUSZTRACIOK/ablakelet.svg", 126.0mm, "16.3", [Az események sorrendje a program indulásától a kilépésig. A visszatartott bezárás után az ablak él tovább.])

#kodlap([Ahogyan a program kiírta.], [A második kérésnél már engedtem.], "", true, ((0, (("", "Ready"), )), (0, (("", "WindowEvent { label: \"a\", event: Focused(true) }"), )), (0, (("", "WindowEvent { label: \"a\", event: CloseRequested }"), )), (2, (("", "  -> prevent_close"), )), (0, (("", "WindowEvent { label: \"a\", event: CloseRequested }"), )), (0, (("", "WindowEvent { label: \"a\", event: Destroyed }"), )), (0, (("", "ExitRequested { code: None }"), )), (0, (("", "Exit"), )),))

Három hely van, ahol közbeléphetsz. A #kod("Close", "Requested") eseménynél megkérdezheted, mentsen-⁠e. Az #kod("ExitRequested") eseménynél megtarthatod a programot ablak nélkül is. Az #kod("Exit") már csak takarításra jó, ott semmit nem lehet visszacsinálni.

#kodlap([A bezárás elrejtés lesz, ha a felhasználó így kérte.], [Alapból nem kérte.], "cedula/src-tauri/src/ablakok.rs", false, ((0, (("c", "/// Ha a felhasználó így kérte, a bezárás csak elrejti a főablakot."), )), (0, (("k", "pub fn "), ("f", "bezaras"), ("", "<R: "), ("t", "Runtime"), ("", ">(ablak: "), ("k", "&"), ("t", "Window"), ("", "<R>, esemeny: "), ("k", "&"), ("t", "WindowEvent"), ("", ") {"), )), (4, (("k", "    let "), ("", "WindowEvent::CloseRequested { api, .. } = esemeny "), ("k", "else "), ("", "{ "), ("k", "return "), ("", "};"), )), (4, (("k", "    let "), ("", "marad = ablak.state::<Allapot>().beallitva().talcan_marad;"), )), (4, (("k", "    if "), ("", "marad && ablak.label() == FO {"), )), (8, (("", "        api.prevent_close();"), )), (8, (("k", "        let "), ("", "_ = ablak.hide();"), )), (4, (("", "    }"), )), (0, (("", "}"), )), (0, ()), (0, (("c", "/// macOS-en a Dock-ikonra kattintva a rejtett ablaknak elő kell jönnie."), )), (0, (("k", "pub fn "), ("f", "futas"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>, esemeny: "), ("k", "&"), ("t", "RunEvent"), ("", ") {"), )), (4, (("a", "    #[cfg(target_os = "), ("s", "\"macos\""), ("a", ")]"), )), (4, (("k", "    if let "), ("", "RunEvent::Reopen { has_visible_windows: "), ("t", "false"), ("", ", .. } = esemeny {"), )), (8, (("k", "        let "), ("", "_ = elohiv(app);"), )), (4, (("", "    }"), )), (4, (("a", "    #[cfg(not(target_os = "), ("s", "\"macos\""), ("a", "))]"), )), (4, (("k", "    let "), ("", "_ = (app, esemeny);"), )), (0, (("", "}"), )),))

Ezt sok program magától megteszi, és a felhasználók sokszor nem örülnek neki. A Cédulában ezért beállítás, és alapból ki van kapcsolva. macOS-en van még egy tartozéka: a Dock-ikonra kattintva a rejtett ablaknak elő kell jönnie. Enélkül a program látszólag él, de nem lehet elővenni.

== Hol volt tegnap

A felhasználó arrébb húzza az ablakot, és másnap ugyanott várja. Ezt a #kod("window-state") bővítmény adja, egyetlen sorral. Megjegyzi a helyet, a méretet és a nagyítást, és figyel arra is, ha az a képernyő, amelyen az ablak volt, már nincs csatlakoztatva.

== Fizikai és logikai képpont

#tabla([Kétféle méret], ([név], [mire való],), (([logikai], [amit te beírsz: 920 × 600],), ([fizikai], [amit a képernyő kirajzol: retinás gépen 1840 × 1200],),), (24.33, 101.67,), egyben: true)

A beállítófájl és a CSS logikai képponttal számol, a legtöbb esemény fizikaival. Aki a kettőt összekeveri, annak az ablaka a régi monitoron jó, az újon kétszer akkora. Átváltáshoz az ablak #kod("scale_factor") értéke kell. Ez változhat futás közben is, ha az ablakot áthúzzák egy másik képernyőre.

== A fehér villanás

Induláskor az ablak előbb jelenik meg, mint a lap. Sötét témánál ez egy fehér felvillanás. Két gyógyszere van. Az egyszerűbb: háttérszín a beállítófájlban, #kod("background", "Color"). A jobb: az ablak #kod("\"visible\": false") beállítással indul, és a lap szól, amikor kirajzolta magát.

A háttérszínnel óvatosan. A Cédulában először volt, aztán a sötét témában világos maradt a címsora, mert a rendszer ebből következtetett a színére. Kivettem, és a témát adtam meg helyette: #kod("app.set_theme"). Azóta a címsor és a lap együtt vált.

#kep("/03_KEPEK_RENDEREK/ablak_fo_sotet_all.jpg", 125.9mm, "16.4", [Ugyanaz az ablak sötéten. A címsor színét a téma adja, nem a lap.])

== Saját címsor

#tabla([Mit veszítesz, ha kikapcsolod a rendszer címsorát], ([rendszer], [elveszik, vagy neked kell pótolnod],), (([macOS], [a három gomb viselkedése, az ablak rendezése a zöld gombbal],), ([Windows], [az elrendezési menü a nagyítás gombon, a rendszer menüje],), ([Linux], [a felhasználó saját ablakkezelőjének kinézete és szokásai],), ([mind], [húzás, kettős kattintás, a szélek megfogása],),), (24.16, 101.84,), egyben: true)

Aki mégis ezt választja, a #kod("data-", "tauri-", "drag-", "region") jelöléssel mondhatja meg, hol lehet megfogni az ablakot. Ez csak arra az egy elemre hat, a gyerekeire nem~#hiv(50). macOS-en van egy köztes megoldás: a #kod("titleBarStyle") értéke #kod("Overlay"). A gombok maradnak, a lap pedig felcsúszhat a címsor alá.

#lepesek([Ablakpróba kiadás előtt], ([Húzd át egy másik, eltérő felbontású képernyőre.], [Zárd be úgy, hogy a külső képernyőn volt, húzd ki a kábelt, és indítsd újra.], [Kicsinyítsd a legkisebb méretre: minden gomb elérhető maradt?], [Válts sötét és világos téma között, amíg nyitva van.], [Járd végig csak billentyűzettel.], [Nyisd meg kétszer a programot.],))

#place.flush()
#biz((("16.1", [Az utolsó ablak bezárása macOS-en is kilépteti a programot, ha nem akadályozod meg.]), ("16.2", [A #kod("Close", "Requested") eseménynél a bezárás visszatartható.]), ("16.3", [Windowson az ablak szinkron parancsból vagy eseménykezelőből nyitva megakasztja a programot.]),), (("16.4", [A saját címsor többe kerül, mint amennyit hoz.]), ("16.5", [A legtöbb programnak elég az #kod("Overlay") vagy a rendszeré.]),), (("16.6", [Mikor lehet rejtve induló ablakkal minden rendszeren villanásmentes a nyitás? Windowson és Linuxon ezt nem tudtam kipróbálni.]),))

#place.flush()
#fejezet(17, "Menü és tálca", [Adj a programnak saját menüt, és hagyd ki belőle a Szerkesztést. macOS-en ezzel a másolás és a beillesztés is megszűnik.], c: tenger)
A macOS-en a menü nem dísz. A #kod("Cmd+C") nem a beviteli mezőé, hanem a menüé: a rendszer a menüsorban keresi, ki felel érte. Ha nem adsz menüt, a Tauri ad egy alapot, benne a másolással. Ha adsz, az övé eltűnik, és vele a billentyűk is~#hiv(51).

#kodlap([A Cédula teljes menüje, magyarul.], [A gépies részekhez kész elemek vannak, csak a felirat a miénk.], "cedula/src-tauri/src/menu.rs", false, ((0, (("k", "pub fn "), ("f", "fo"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>) -> "), ("t", "tauri"), ("", "::"), ("t", "Result"), ("", "<Menu<R>> {"), )), (4, (("k", "    let "), ("", "beallitasok ="), )), (8, (("", "        MenuItemBuilder::with_id("), ("s", "\"beallitasok\""), ("", ", "), ("s", "\"Beállítások…\""), ("", ")"), )), (12, (("", "            .accelerator("), ("s", "\"CmdOrCtrl+,\""), ("", ")"), )), (12, (("", "            .build(app)?;"), )), (4, (("k", "    let "), ("", "uj = MenuItemBuilder::with_id("), ("s", "\"uj\""), ("", ", "), ("s", "\"Új cédula\""), ("", ")"), )), (8, (("", "        .accelerator("), ("s", "\"CmdOrCtrl+N\""), ("", ")"), )), (8, (("", "        .build(app)?;"), )), (4, (("k", "    let "), ("", "nevjegy = AboutMetadata {"), )), (8, (("", "        copyright: "), ("t", "app"), ("", ".config().bundle.copyright.clone(),"), )), (8, (("", "        .."), ("t", "Default"), ("", "::default()"), )), (4, (("", "    };"), )), (0, ()), (4, (("k", "    let "), ("", "program = SubmenuBuilder::new(app, "), ("s", "\"Cédula\""), ("", ")"), )), (8, (("", "        .about_with_text("), ("s", "\"A Cédula névjegye\""), ("", ", "), ("t", "Some"), ("", "(nevjegy))"), )), (8, (("", "        .separator()"), )), (8, (("", "        .item(&beallitasok)"), )), (8, (("", "        .separator()"), )), (8, (("", "        .hide_with_text("), ("s", "\"Elrejtés\""), ("", ")"), )), (8, (("", "        .hide_others_with_text("), ("s", "\"A többi elrejtése\""), ("", ")"), )), (8, (("", "        .show_all_with_text("), ("s", "\"Mind látszik\""), ("", ")"), )), (8, (("", "        .separator()"), )), (8, (("", "        .quit_with_text("), ("s", "\"Kilépés\""), ("", ")"), )), (8, (("", "        .build()?;"), )), (4, (("k", "    let "), ("", "cedula = SubmenuBuilder::new(app, "), ("s", "\"Kártya\""), ("", ")"), )), (8, (("", "        .item(&uj)"), )), (8, (("", "        .text("), ("s", "\"behoz\""), ("", ", "), ("s", "\"Behozás fájlból…\""), ("", ")"), )), (8, (("", "        .build()?;"), )), (4, (("k", "    let "), ("", "szerkeszt = SubmenuBuilder::new(app, "), ("s", "\"Szerkesztés\""), ("", ")"), )), (8, (("", "        .undo_with_text("), ("s", "\"Visszavonás\""), ("", ")"), )), (8, (("", "        .redo_with_text("), ("s", "\"Mégis\""), ("", ")"), )), (8, (("", "        .separator()"), )), (8, (("", "        .cut_with_text("), ("s", "\"Kivágás\""), ("", ")"), )), (8, (("", "        .copy_with_text("), ("s", "\"Másolás\""), ("", ")"), )), (8, (("", "        .paste_with_text("), ("s", "\"Beillesztés\""), ("", ")"), )), (8, (("", "        .select_all_with_text("), ("s", "\"Mindent kijelöl\""), ("", ")"), )), (8, (("", "        .build()?;"), )), (4, (("c", "    // e két azonosítót a macOS a maga Ablak és Súgó menüjéhez keresi"), )), (4, (("k", "    let "), ("", "ablak = SubmenuBuilder::with_id(app, WINDOW_SUBMENU_ID, "), ("s", "\"Ablak\""), ("", ")"), )), (8, (("", "        .minimize_with_text("), ("s", "\"Kicsinyítés\""), ("", ")"), )), (8, (("", "        .close_window_with_text("), ("s", "\"Bezárás\""), ("", ")"), )), (8, (("", "        .build()?;"), )), (4, (("k", "    let "), ("", "sugo ="), )), (8, (("", "        SubmenuBuilder::with_id(app, HELP_SUBMENU_ID, "), ("s", "\"Súgó\""), ("", ").build()?;"), )), (0, ()), (4, (("", "    MenuBuilder::new(app)"), )), (8, (("", "        .items(&[&program, &cedula, &szerkeszt, &ablak, &sugo])"), )), (8, (("", "        .build()"), )), (0, (("", "}"), )),))

== Két macOS-szabály

Az első menü mindig a program neve alatt áll, bármit írsz a címébe. Ide való a névjegy, a beállítások és a kilépés. A legfelső szinten pedig csak almenü lehet: ami magában áll, azt a rendszer eldobja.

A kész elemek, mint a #kod("copy") vagy a #kod("quit"), a rendszer nyelvétől függetlenül angolul jelennek meg, ha nem adsz nekik feliratot. Ezért van mindenhol #kod("_with_text"). Az „Ablak” és a „Súgó” menünek külön azonosítója van, ebből tudja a macOS, hogy ide kell tennie a saját sorait: a nyitott ablakokat, illetve a keresőt.

#tabla([Ugyanaz a menü három rendszeren], ([rendszer], [hol van], [mire figyelj],), (([macOS], [a képernyő tetején, egy az egész programnak], [#kod("Cmd") a gyorsbillentyű, a kilépés az első menüben],), ([Windows], [az ablak tetején, ablakonként], [sok program el is hagyja],), ([Linux], [az ablak tetején vagy a panelen], [asztali környezetenként más],),), (18.26, 52.15, 55.60,), egyben: true)

A gyorsbillentyűt #kod("CmdOrCtrl+N") alakban írd, így mindhárom helyen a megszokottat kapod.

== Egy kezelő az egésznek

#kodlap([A menü és a tálcaikon ugyanazokat az azonosítókat küldi, ezért egy függvény elég.], none, "cedula/src-tauri/src/menu.rs", false, ((0, (("c", "/// A menü és a tálcaikon közös kezelője, azonosító szerint."), )), (0, (("k", "pub fn "), ("f", "kezel"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>, mi: "), ("k", "&"), ("t", "str"), ("", ") {"), )), (4, (("k", "    let "), ("", "kesz = "), ("k", "match "), ("", "mi {"), )), (8, (("s", "        \"uj\" "), ("", "| "), ("s", "\"behoz\" "), ("", "=> ablakok::elohiv(app)"), )), (12, (("", "            .and_then(|()| app.emit_to(ablakok::FO, "), ("s", "\"menu\""), ("", ", mi)),"), )), (8, (("s", "        \"elo\" "), ("", "=> ablakok::elohiv(app),"), )), (8, (("s", "        \"beallitasok\" "), ("", "=> {"), )), (12, (("c", "            // külön szálon: Windowson az eseménykezelőből nyitott"), )), (12, (("c", "            // ablak megakasztaná a programot"), )), (12, (("k", "            let "), ("", "app = app.clone();"), )), (12, (("", "            std::thread::spawn("), ("k", "move "), ("", "|| {"), )), (16, (("k", "                if let "), ("t", "Err"), ("", "(h) = ablakok::beallitasok(&app) {"), )), (20, (("", "                    log::error!("), ("s", "\"beállításablak: {h}\""), ("", ");"), )), (16, (("", "                }"), )), (12, (("", "            });"), )), (12, (("t", "            Ok"), ("", "(())"), )), (8, (("", "        }"), )), (8, (("s", "        \"kilep\" "), ("", "=> {"), )), (12, (("", "            app.exit("), ("n", "0"), ("", ");"), )), (12, (("t", "            Ok"), ("", "(())"), )), (8, (("", "        }"), )), (8, (("", "        _ => "), ("t", "Ok"), ("", "(()),"), )), (4, (("", "    };"), )), (4, (("k", "    if let "), ("t", "Err"), ("", "(h) = kesz {"), )), (8, (("", "        log::error!("), ("s", "\"menüpont ({mi}): {h}\""), ("", ");"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

A menüpont nem hív felületi függvényt, csak szól: esemény megy a főablaknak, hogy „uj” vagy „behoz”. A felület dönti el, mi történik. Így a gomb és a menüpont ugyanoda fut be, és nem kell két helyen javítani.

A beállítások menüpontja külön szálon nyit ablakot. Az előző fejezetből tudod, miért: Windowson az eseménykezelőből nyitott ablak megállítaná a programot.

== A tálcaikon

#kodlap([A tálcaikon menüje.], [A sablonkép macOS-en magától vált feketéről fehérre.], "cedula/src-tauri/src/menu.rs", false, ((0, (("k", "pub fn "), ("f", "talca"), ("", "<R: "), ("t", "Runtime"), ("", ">(app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>) -> "), ("t", "tauri"), ("", "::"), ("t", "Result"), ("", "<()> {"), )), (4, (("k", "    let "), ("", "menu = MenuBuilder::new(app)"), )), (8, (("", "        .text("), ("s", "\"uj\""), ("", ", "), ("s", "\"Új cédula\""), ("", ")"), )), (8, (("", "        .text("), ("s", "\"elo\""), ("", ", "), ("s", "\"Megnyitás\""), ("", ")"), )), (8, (("", "        .separator()"), )), (8, (("", "        .text("), ("s", "\"kilep\""), ("", ", "), ("s", "\"Kilépés\""), ("", ")"), )), (8, (("", "        .build()?;"), )), (4, (("", "    TrayIconBuilder::with_id("), ("s", "\"fo\""), ("", ")"), )), (8, (("", "        .icon_templated(tauri::include_image!("), ("s", "\"icons/talca.png\""), ("", "))"), )), (8, (("", "        .tooltip("), ("s", "\"Cédula\""), ("", ")"), )), (8, (("", "        .menu(&menu)"), )), (8, (("", "        .build(app)?;"), )), (4, (("t", "    Ok"), ("", "(())"), )), (0, (("", "}"), )),))

macOS-en a menüsor ikonja egyszínű, és a rendszer festi át a háttérhez. Ehhez olyan kép kell, amelyen csak fekete és átlátszó rész van. A másik két rendszeren ugyanez az ikon a sötét tálcán eltűnhet, oda színes változat való.

#tabla([Amit a tálcától várhatsz], ([képesség], [macOS], [Windows], [Linux],), (([menü], [van], [van], [van],), ([kattintás eseménye], [van], [van], [nincs],), ([buborékszöveg], [van], [van], [nincs],), ([felirat az ikon mellett], [van], [nincs], [van],),), (60.17, 20.14, 25.55, 20.14,), egyben: true)

Linuxon van egy nagyobb gond is: több asztali környezet alapból nem is mutat tálcaikont, csak bővítménnyel. Ezért a tálca ott sosem lehet az egyetlen út vissza a programhoz. A Cédulában van tartalék. Aki újra elindítja, annak nem egy második példány nyílik, hanem az első jön elő.

== Mikor ne tegyél ki ikont

A tálca mások helye is. Ha a programod nem csinál semmit a háttérben, és nincs olyan művelete, amelyet ablak nélkül is érdemes elindítani, akkor az ikon csak foglalja a helyet. A Cédula ikonja egyetlen dolog miatt van ott: új cédulát egy kattintással.

#lepesek([Menüpróba], ([Nézd meg, működik-⁠e a másolás, a beillesztés és a visszavonás a beviteli mezőkben.], [Nyisd meg a menüt, és keress benne angol szót.], [Zárd be az ablakot, és próbáld a menüpontokat ablak nélkül.], [Nézd meg a tálcaikont sötét és világos háttéren.], [Linuxon nézd meg úgy is, hogy az ikon meg sem jelenik.],))

#place.flush()
#biz((("17.1", [A saját menü a Tauri alapmenüjét teljesen lecseréli, macOS-en a szerkesztő billentyűkkel együtt.]), ("17.2", [macOS-en a legfelső szinten csak almenü lehet.]), ("17.3", [A tálcaikon kattintása Linuxon nem ad eseményt.]),), (("17.4", [A tálcaikon ne legyen az egyetlen út a programhoz, mert Linuxon nem biztos, hogy látszik.]),), (("17.5", [Meddig marad a tálcaikon a linuxos asztalok alapértelmezett részén kívül?]),))

#place.flush()
#fejezet(18, "Fájlok és párbeszédek", [A Cédula felületének egyetlen fájlhoz sincs joga. Mégis tud fájlt behozni, és ez nem trükk, hanem a jó sorrend.], c: tenger)
Két út vezet a lemezhez. Az egyiken a felület nyúl hozzá, a #kod("fs") bővítménnyel, és a jogosítvány mondja meg, meddig. A másikon a felület csak kér, és a mag dolgozik. Kényelmesebbnek az első látszik. Biztonságosabb a második.

#tabla([Ki nyúljon a fájlhoz], ([kérdés], [#kod("fs") bővítmény a lapról], [saját parancs a magban],), (([mit lát a bejutott kód], [mindent, ami a hatókörben van], [amit a parancs visszaad],), ([hol a hatókör], [a jogosítványban, mintákkal], [a kódban, feltétellel],), ([nagy fájl], [át kell vinni a hídon], [a magban marad],), ([mikor jó], [jegyzetszerű program, saját mappa], [minden más],),), (37.37, 50.04, 38.59,), egyben: true)

#kodlap([A behozás.], [Az útvonal meg sem fordul a felületen.], "cedula/src-tauri/src/parancsok.rs", false, ((0, (("k", "const "), ("", "FAJL_MAX: "), ("t", "u64 "), ("", "= "), ("n", "20 "), ("", "* "), ("n", "1024 "), ("", "* "), ("n", "1024"), ("", ";"), )), (0, ()), (0, (("a", "#[tauri::command]"), )), (0, (("k", "pub async fn "), ("f", "cedula_behoz"), ("", "<R: "), ("t", "Runtime"), ("", ">("), )), (4, (("", "    app: "), ("t", "AppHandle"), ("", "<R>,"), )), (4, (("", "    haladas: "), ("t", "Channel"), ("", "<Haladas>,"), )), (0, (("", ") -> "), ("t", "Eredmeny"), ("", "<()> {"), )), (4, (("k", "    let "), ("", "munka = tauri::async_runtime::spawn_blocking("), ("k", "move "), ("", "|| {"), )), (8, (("k", "        let "), ("", "ablak = app.dialog().file().set_title("), ("s", "\"Cédulák behozása\""), ("", ");"), )), (8, (("k", "        let "), ("", "valasztott = ablak"), )), (12, (("", "            .add_filter("), ("s", "\"Szöveg\""), ("", ", &["), ("s", "\"txt\""), ("", ", "), ("s", "\"md\""), ("", "])"), )), (12, (("", "            .blocking_pick_file();"), )), (8, (("k", "        let "), ("t", "Some"), ("", "(fajl) = valasztott "), ("k", "else "), ("", "{ "), ("k", "return "), ("t", "Ok"), ("", "(()) };"), )), (8, (("k", "        let "), ("", "ut = fajl"), )), (12, (("", "            .into_path()"), )), (12, (("", "            .map_err(|_| Hiba::Ervenytelen("), ("s", "\"Ez nem fájl.\""), ("", ".into()))?;"), )), (8, (("k", "        if "), ("", "std::fs::metadata(&ut)?.len() > FAJL_MAX {"), )), (12, (("k", "            return "), ("t", "Err"), ("", "(Hiba::Ervenytelen("), ("s", "\"Túl nagy fájl.\""), ("", ".into()));"), )), (8, (("", "        }"), )), (8, (("k", "        let "), ("", "szoveg = std::fs::read_to_string(ut)?;"), )), (8, (("", "        betolt(&app.state::<Allapot>().tar, &szoveg, |h| {"), )), (12, (("c", "            // a csatorna zárva, ha az ablak közben becsukódott"), )), (12, (("k", "            let "), ("", "_ = haladas.send(h);"), )), (8, (("", "        })?;"), )), (8, (("", "        szol(&app, "), ("s", "\"behozott\""), ("", ", "), ("t", "None"), ("", ")"), )), (4, (("", "    });"), )), (4, (("", "    munka."), ("k", "await"), ("", "?"), )), (0, (("", "}"), )),))

#kep("/03_KEPEK_RENDEREK/fotok/kardex.jpg", 126mm, "18.1", [Régi Kardex-szekrény, benne egy manchesteri fürdő kazánjainak alkatrészlapjai. Mindennek helye van, és kézzel is meg lehet találni.], vag: 81.0mm)

A párbeszédablakot a mag nyitja meg, a felhasználó választ, a mag olvas. A felület csak ennyit tud: elindult, halad, kész. A bejutott kód el tudja indítani a behozást, de a kiválasztás a felhasználóé, ezen nem jut át.

#doboz([Csapda], [A #kod("blocking_") kezdetű párbeszédek addig állnak, amíg a felhasználó nem válaszol. A főszálon hívva az ablak sosem jelenik meg. A Cédulában ezért fut mindegyik #kod("spawn_", "blocking") alatt.])

== A párbeszédablak jogot is ad

Ha a felületről nyitsz fájlválasztót, és a #kod("fs") bővítmény is ott van, akkor a kiválasztott fájl bekerül a hatókörbe, a program végéig. Ez jó szándékú, hiszen a felhasználó épp most engedte meg. De tudni kell róla: aki mappát választ, az a mappát engedte meg.

Ha azt szeretnéd, hogy az engedély a következő indításkor is éljen, arra való a #kod("persisted-", "scope"). Ezt az #kod("fs") után kell bejegyezni. Mielőtt használod, gondold végig: a felhasználó fél éve kiválasztott egy mappát, és azóta elfelejtette.

== Az útvonal nem szöveg

#tabla([Ami egy fájlnévben meglephet], ([eset], [példa],), (([kerülő út], [#kod("jegyzet/../../", "titok")],), ([szimbolikus hivatkozás], [a mappában áll, máshová mutat],), ([nagybetű], [Windowson és macOS-en #kod("a.txt") és #kod("A.txt") ugyanaz],), ([ékezet], [az „ő” egy jel vagy kettő: „o” és rátett ékezet],), ([tiltott név], [Windowson #kod("con"), #kod("aux"), #kod("nul")],), ([hossz], [Windowson 260 jel, hacsak nem kérted másképp],),), (46.20, 79.80,), egyben: true)

Ha a felülettől kapsz fájlnevet, ne tisztogasd. Fogadj el egy szűk készletet, és a többit dobd vissza. A Cédula ezt a kérdést is megkerüli: a felület sosem ad nevet, csak számot, az adatbázis kulcsát.

== Írás úgy, hogy áramszünet is jöhet

Aki egyenesen a régi fájlra ír, az a félbeszakadt írásnál mindkettőt elveszti. A recept egyszerű: írd meg új néven, aztán nevezd át a régire. Az átnevezés egy lépés, vagy megtörtént, vagy nem. Az ötödik fejezetben a beállítófájl így készül.

Két feltétele van. Az új fájl ugyanazon a köteten legyen, különben az átnevezés másolássá válik, vagy hibát ad. És ahol ez élet-halál kérdés, ott az átnevezés előtt kell egy #kod("sync_all") hívás is, mert a rendszer az írást még tartogathatja.

== Képet, hangot, videót

Ezeket nem érdemes a hídon átvinni. Az asset protokoll úgy adja oda őket a lapnak, mintha közönséges webcímek volnának, és a böngésző maga olvassa, ahogy kell neki. Tíz megabájt így 5 ezredmásodperc volt.

#kodlap([A lapon.], [A cím rendszerenként más, ezért kell hozzá a függvény.], "", false, ((0, (("k", "import "), ("", "{ convertFileSrc } "), ("k", "from "), ("s", "\"@tauri-apps/api/core\""), ("", ";"), )), (0, ()), (0, (("", "kep.src = convertFileSrc("), ("s", "\"/Users/…/Képek/hid.jpg\""), ("", ");"), )),))

Három helyen kell engedélyezni: a beállítófájlban az #kod("assetProtocol") bekapcsolásával, ugyanott szűk hatókörrel, és a szabályzat #kod("img-src") sorában. A hatókör itt ne legyen #kod("**"), mert akkor a lap a gép összes képét kérheti.

== Húzd ide

A ráejtett fájl eseményként érkezik, a teljes útvonallal. Ez az asztali program egyik nagy előnye: a weblap ilyenkor csak a tartalmat kapja meg, az útvonalat soha. Az ára, hogy a Tauri magához veszi a húzást, és a lapon belüli, HTML-es húzogatás Windowson nem működik mellette. Ha arra van szükséged, kapcsold ki az ablak #kod("drag", "Drop", "Enabled") beállítását.

#lepesek([Fájlkezelés, ellenőrző kérdések], ([Mi történik, ha a fájl tíz gigabájtos?], [Mi történik, ha nem UTF-8, hanem régi, 1250-es kódolású?], [Mi történik, ha közben törlik, vagy kihúzzák a meghajtót?], [Mi történik, ha csak olvasható mappába írnál?], [Mi történik, ha a felhasználó a „Mégse” gombot nyomja?],))

A Cédula az elsőre húsz megabájtnál megáll, a másodikra hibát ad, a Mégsére pedig csendben nem csinál semmit. Egyik sem nagy dolog, de mindháromhoz döntés kellett, és ezt senki nem hozza meg helyetted.

#place.flush()
#biz((("18.1", [A felületről nyitott párbeszédablak a kiválasztott fájlt vagy mappát a futás végéig a hatókörbe teszi.]), ("18.2", [A ráejtett fájl eseménye teljes útvonalat ad.]), ("18.3", [A #kod("blocking_") párbeszéd a főszálon hívva lefagyasztja a programot.]),), (("18.4", [Ha a mag végzi a fájlkezelést, és a felület csak kér, a bejutott kód zsákmánya jóval kisebb.]),), (("18.5", [A mobil rendszereken az útvonal helyett tartalomcím jön.]), ("18.6", [Mennyire marad közös a fájlkezelő kód a telefonra is szánt programokban?]),))

#place.flush()
#fejezet(19, "Adatbázis", [Százezer cédulánál a leggyakoribb képernyő, az üres kereső volt a leglassabb: 97 ezredmásodperc. Egy sor SQL után 0,8.], c: tenger)
#kep("/03_KEPEK_RENDEREK/fotok/placcius.jpg", 126.0mm, "19.1", [Vincent Placcius jegyzetszekrénye 1689-⁠ből. Kampókon lógó cédulák, témák szerint, bármikor átrendezhetők.])

Asztali programnál az adatbázis többnyire SQLite: egyetlen fájl, kiszolgáló nélkül. A kérdés csak az, ki beszél vele.

#tabla([Ki írja az SQL-t], ([út], [a felület ezt látja], [ezt veszti a bejutott kód elől],), (([#kod("sql") bővítmény], [az adatbázist, SQL-szöveggel], [olvasást alapból, írást, ha engedted],), ([saját parancsok a magban], [függvényeket: lista, létrehoz, töröl], [annyit, amennyit a parancsok tudnak],),), (34.26, 45.87, 45.87,), egyben: true)

A bővítménnyel gyorsabban elindulsz, és kis programnál rendben van. Az alapkészlete csak olvasni enged, az íráshoz külön jog kell. De a jog SQL-re szól, nem műveletre: aki egy sort beszúrhat, az a táblát is törölheti. A Cédula ezért a másik utat járja, és a felület sosem lát SQL-t.

#kep("/02_ILLUSZTRACIOK/adatbazis.svg", 126.0mm, "19.2", [A Cédula adatbázisa. A kereső tábla nem másolat, csak mutató: három trigger tartja karban.])

== Lépcsők, nem séma

Az első kiadás után a felhasználónál már van adatbázis, és azt nem írhatod felül. Ezért a tábla nem egyetlen leírásból készül, hanem lépcsőkből. A program megnézi, hányadikon áll, és onnan megy tovább.

#kodlap([Három lépcső.], [A harmadik később jött, mérés után, és a régi adatbázisokon is lefut.], "cedula/src-tauri/src/tar.rs", false, ((0, (("c", "/// Az adatbázis lépcsői. Kiadott lépcsőt nem írunk át, csak újat adunk."), )), (0, (("k", "const "), ("", "LEPCSOK: "), ("k", "&"), ("", "[&"), ("t", "str"), ("", "] = &["), )), (4, (("s", "    \"CREATE TABLE cedula ("), )), (8, (("s", "        id        INTEGER PRIMARY KEY,"), )), (8, (("s", "        cim       TEXT    NOT NULL CHECK (length(cim) BETWEEN 1 AND 120),"), )), (8, (("s", "        szoveg    TEXT    NOT NULL DEFAULT '',"), )), (8, (("s", "        modositva INTEGER NOT NULL"), )), (4, (("s", "    ) STRICT;\""), ("", ","), )), (4, (("s", "    \"CREATE VIRTUAL TABLE kereso USING fts5("), )), (8, (("s", "        cim, szoveg, content = 'cedula', content_rowid = 'id',"), )), (8, (("s", "        tokenize = 'unicode61 remove_diacritics 2'"), )), (4, (("s", "    );"), )), (4, (("s", "    CREATE TRIGGER cedula_be AFTER INSERT ON cedula BEGIN"), )), (8, (("s", "        INSERT INTO kereso(rowid, cim, szoveg)"), )), (8, (("s", "        VALUES (new.id, new.cim, new.szoveg);"), )), (4, (("s", "    END;"), )), (4, (("s", "    CREATE TRIGGER cedula_ki AFTER DELETE ON cedula BEGIN"), )), (8, (("s", "        INSERT INTO kereso(kereso, rowid, cim, szoveg)"), )), (8, (("s", "        VALUES ('delete', old.id, old.cim, old.szoveg);"), )), (4, (("s", "    END;"), )), (4, (("s", "    CREATE TRIGGER cedula_at AFTER UPDATE ON cedula BEGIN"), )), (8, (("s", "        INSERT INTO kereso(kereso, rowid, cim, szoveg)"), )), (8, (("s", "        VALUES ('delete', old.id, old.cim, old.szoveg);"), )), (8, (("s", "        INSERT INTO kereso(rowid, cim, szoveg)"), )), (8, (("s", "        VALUES (new.id, new.cim, new.szoveg);"), )), (4, (("s", "    END;\""), ("", ","), )), (4, (("c", "    // mérés után: százezer cédulánál a lista 97 ms-ról 1 alá ment"), )), (4, (("s", "    \"CREATE INDEX cedula_ido ON cedula (modositva DESC, id DESC);\""), ("", ","), )), (0, (("", "];"), )),))

#kodlap([A lépcső száma magában a fájlban áll.], [Minden lépcső egy tranzakció: vagy egészen megtörténik, vagy semennyire.], "cedula/src-tauri/src/tar.rs", false, ((0, (("k", "pub fn "), ("f", "megnyit"), ("", "(ut: "), ("k", "&"), ("t", "Path"), ("", ") -> "), ("t", "Eredmeny"), ("", "<"), ("t", "Self"), ("", "> {"), )), (4, (("k", "    if let "), ("t", "Some"), ("", "(mappa) = ut.parent() {"), )), (8, (("", "        std::fs::create_dir_all(mappa)?;"), )), (4, (("", "    }"), )), (4, (("k", "    let "), ("", "db = Connection::open(ut)?;"), )), (4, (("", "    db.pragma_update("), ("t", "None"), ("", ", "), ("s", "\"journal_mode\""), ("", ", "), ("s", "\"wal\""), ("", ")?;"), )), (4, (("t", "    Self"), ("", "::elokeszit(db)"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "fn "), ("f", "elokeszit"), ("", "("), ("k", "mut "), ("", "db: "), ("t", "Connection"), ("", ") -> "), ("t", "Eredmeny"), ("", "<"), ("t", "Self"), ("", "> {"), )), (4, (("k", "    let "), ("", "hol: "), ("t", "u32 "), ("", "="), )), (8, (("", "        db.pragma_query_value("), ("t", "None"), ("", ", "), ("s", "\"user_version\""), ("", ", |s| s.get("), ("n", "0"), ("", "))?;"), )), (4, (("k", "    for "), ("", "(szam, lepcso) "), ("k", "in "), ("", "("), ("n", "1"), ("", "..).zip(LEPCSOK) {"), )), (8, (("k", "        if "), ("", "szam > hol {"), )), (12, (("k", "            let "), ("", "csomag = db.transaction()?;"), )), (12, (("", "            csomag.execute_batch(lepcso)?;"), )), (12, (("", "            csomag.pragma_update("), ("t", "None"), ("", ", "), ("s", "\"user_version\""), ("", ", szam)?;"), )), (12, (("", "            csomag.commit()?;"), )), (8, (("", "        }"), )), (4, (("", "    }"), )), (4, (("t", "    Ok"), ("", "("), ("t", "Self "), ("", "{ db })"), )), (0, (("", "}"), )),))

Kiadott lépcsőt sosem írunk át. Ha rossz volt, a következő javítja. Aki az elsőt utólag kijavítja, annál az új gépek és a régi gépek két különböző adatbázissal élnek tovább, és ezt senki nem veszi észre, amíg egy frissítés el nem törik.

== A keresés

#kep("/03_KEPEK_RENDEREK/fotok/kartyaosztaly.jpg", 126mm, "19.3", [A Kongresszusi Könyvtár kártyaosztálya. Itt a keresés emberi munka volt.], vag: 81.0mm)

Az SQLite-ban van teljes szövegű kereső, FTS5 a neve. A Cédula #kod("unicode61") beállítása leveszi az ékezeteket, tehát a „tuzo” megtalálja a „Tűzőgép” szót, és fordítva is. Magyar szövegnél ez az egy kapcsoló többet ér, mint bármi más.

Egy dolgot nem tud: a ragozást. A „tó” keresésére a „tavak” nem jön elő. Minden szó végére csillag kerül, így legalább az azonos elejű alakok megvannak: a „ház” a „házak” szót is megtalálja.

#kodlap([A keresőmező nem lekérdezés.], [Az idézőjelek nélkül az OR és a zárójel is parancs lenne.], "cedula/src-tauri/src/tar.rs", false, ((0, (("c", "/// A beírt szavakból keresőkifejezés: minden szó idézőjelben, a végén"), )), (0, (("c", "/// csillaggal. Így a beírt írásjel nem válik lekérdezéssé."), )), (0, (("k", "fn "), ("f", "kifejezes"), ("", "(keresett: "), ("k", "&"), ("t", "str"), ("", ") -> "), ("t", "String "), ("", "{"), )), (4, (("k", "    let "), ("", "szavak = keresett.split_whitespace();"), )), (4, (("k", "    let "), ("", "reszek: "), ("t", "Vec"), ("", "<"), ("t", "String"), ("", "> = szavak"), )), (8, (("", "        .map(|sz| "), ("f", "format!"), ("", "("), ("s", "\""), ("n", "\\\""), ("s", "{}"), ("n", "\\\""), ("s", "*\""), ("", ", sz.replace("), ("s", "'\"'"), ("", ", "), ("s", "\""), ("n", "\\\"\\\""), ("s", "\""), ("", ")))"), )), (8, (("", "        .collect();"), )), (4, (("", "    reszek.join("), ("s", "\" \""), ("", ")"), )), (0, (("", "}"), )),))

== Megmértem

#tabla([Idők százezer cédulán, kiadási fordításban], ([művelet], [idő],), (([1000 cédula, egyenként írva], [95 ms],), ([1000 cédula, egy tranzakcióban], [12 ms],), ([98 000 cédula, kétszázasával], [1,7 s],), ([keresés, ritka szó], [0,1 ms],), ([keresés, nincs találat], [0,4 ms],), ([keresés, minden cédulában szereplő szó], [52 ms],), ([üres kereső, a lista eleje], [97 ms, a harmadik lépcső után 0,8],),), (66.20, 59.80,), egyben: true)

Az utolsó sort nem vártam. Az üres keresőnél a program a legfrissebb ötszáz cédulát mutatja, és ehhez mind a százezret sorba kellett rendezni, minden egyes megnyitáskor. Hatszáz cédulánál ezt senki nem veszi észre. A harmadik lépcső egy index a módosítás idejére, és ezzel a sorrend eleve kész.

A tanulság nem az index, hanem a sorrend: előbb mértem, aztán javítottam. Ha találomra gyorsítok, a keresővel kezdem, pedig ott nem volt baj.

== Mentés

Az SQLite #kod("wal") módban a friss írásokat külön fájlba teszi, és csak később vezeti át. Ezért gyors, és ezért lehet közben olvasni is. Csakhogy ettől az adatbázis nem egy fájl, hanem három.

Kipróbáltam, mi lesz, ha valaki lemásolja a futó program adatbázisát. Ötszáz cédulát írtam bele, és átmásoltam a #kod(".db") fájlt.

#kodlap([Hány sor van a másolatban?], [A harmadik a VACUUM INTO paranccsal készült.], "", true, ((0, (("", "eredeti   500"), )), (0, (("", "másolat     0"), )), (0, (("", "mentés    500"), )),))

#doboz([Szabály], [Nyitott SQLite-adatbázist ne másolj fájlként. A #kod("VACUUM INTO") parancs futás közben is ép, egyetlen fájlból álló mentést ír. Ugyanez igaz a felhőbe szinkronizált mappára is: ne tedd oda az élő adatbázist.])

== Mit ne tegyél bele

#kep("/03_KEPEK_RENDEREK/fotok/mundaneum.jpg", 96.7mm, "19.4", [Paul Otlet kártyafiókjai Monsban. 1934-⁠re több mint tizenötmillió cédula gyűlt össze, számítógép nélkül.])

Nagy képet, videót ne. Az a lemezen a jó, az adatbázisban az útvonala. Jelszót sem. Arra a rendszernek van kulcstára, macOS-en Kulcskarika, Windowson hitelesítőadat-kezelő, és a #kod("keyring") csomag mindet eléri. Ha az egész adatbázis titkos, titkosított változat is van, de akkor előbb azt döntsd el, honnan jön a kulcs.

#lepesek([Új lépcső felvétele], ([Írd a lista végére, az előzőkhöz ne nyúlj.], [Futtasd üres adatbázison.], [Futtasd az előző kiadás valódi adatbázisának másolatán is.], [Írj mentést, mielőtt a felhasználónál lefut, ha oszlopot törölsz vagy átalakítasz.], [Gondold végig, mi lesz, ha a felhasználó visszalép az előző változatra.],))

Az utolsó pontra a Cédula nem ad választ. Ha a lépcsőszám nagyobb annál, amit a program ismer, akkor most egyszerűen megnyitja, és reméli a legjobbat. Rendes programban itt meg kellene állni egy mondattal. Feladatnak hagytam, a harminckettedik fejezetben.

#place.flush()
#biz((("19.1", [Az #kod("sql") bővítmény alapkészlete csak olvasni enged, de az írási jog bármilyen SQL-re szól.]), ("19.2", [A nyitott, #kod("wal") módú SQLite-fájl egyszerű másolatából hiányozhatnak a friss sorok.]), ("19.3", [Az FTS5 #kod("remove_", "diacritics") beállítása ékezet nélkül is megtalálja a magyar szavakat.]),), (("19.4", [Ha a felület nem ír SQL-t, a bejutott kód csak azt teheti az adattal, amit a parancsok.]), ("19.5", [Ez a legtöbb programnál megéri a pár óra többletmunkát.]),), (("19.6", [Hogyan lehetne magyar ragozást kezelni a beépített keresőben, külső szótár nélkül?]),))

#place.flush()
#fejezet(20, "Külső programok", [A mellékelt program egy hívása 11 ezredmásodperc. Ugyanez a magban egy alatt van. Mégis van, amikor megéri.], c: tenger)
#kep("/03_KEPEK_RENDEREK/fotok/oldalkocsi.jpg", 126mm, "20.1", [NSU 601 oldalkocsival. Az angol szó, a sidecar, innen jön: külön jármű, de együtt mennek.], vag: 81.0mm)

Sokszor van már egy jó eszköz, amely megcsinálja, amit szeretnél: videót vág, képet alakít, kódot ellenőriz. Átírni Rustra hónapok. Mellé tenni a programnak egy óra. A Tauri ezt oldalkocsinak hívja, magyarul maradjunk a mellékelt programnál.

#tabla([Három helyzet], ([helyzet], [megoldás],), (([a program a te csomagodban utazik], [mellékelt program, #kod("externalBin")],), ([a felhasználó gépén van], [#kod("shell") bővítmény, névvel felsorolva],), ([csak meg kell nyitni valamit], [#kod("opener") bővítmény: fájl, mappa, webcím],),), (60.41, 65.59,), egyben: true)

== A neve a lényeg

A csomagoló nem azt a fájlt keresi, amelyet a beállításba írtál. Mögé teszi a célgép nevét. Ha a beállításban #kod("binaries/", "szamlalo") áll, akkor Apple-gépen a #kod("szamlalo-", "aarch64-", "apple-", "darwin") nevű fájlnak kell ott lennie. Nálam egy hétsoros szkript készíti el.

#kodlap([A segédprogram fordítása.], [A nevet a fordító maga mondja meg.], "cedula/segedek.sh", false, ((0, (("c", "#!/bin/sh"), )), (0, (("c", "# A segédprogram fordítása, és a célgép nevével ellátott másolat."), )), (0, (("c", "# A Tauri csomagolója ezt a nevet keresi: szamlalo-<cél>[.exe]"), )), (0, (("t", "set "), ("", "-eu"), )), (0, (("t", "cd "), ("s", "\""), ("k", "$("), ("", "dirname "), ("s", "\""), ("", "$0"), ("s", "\""), ("k", ")"), ("s", "\""), )), (0, (("", "cel="), ("s", "\"${"), ("", "1"), ("k", ":-$("), ("", "rustc --print host-tuple"), ("k", ")"), ("s", "}\""), )), (0, (("", "veg="), ("s", "\"\""), )), (0, (("k", "case "), ("s", "\""), ("", "$cel"), ("s", "\" "), ("k", "in "), ("", "*windows*) veg="), ("s", "\".exe\" "), ("", ";; "), ("k", "esac"), )), (0, (("", "cargo build --release --manifest-path szamlalo/Cargo.toml --target "), ("s", "\""), ("", "$cel"), ("s", "\""), )), (0, (("", "hova="), ("s", "\"src-tauri/binaries/szamlalo-"), ("", "$cel$veg"), ("s", "\""), )), (0, (("", "mkdir -p src-tauri/binaries"), )), (0, (("", "cp "), ("s", "\"${"), ("", "CARGO_TARGET_DIR"), ("k", ":-"), ("", "szamlalo/target"), ("s", "}/"), ("", "$cel"), ("s", "/release/szamlalo"), ("", "$veg"), ("s", "\" \""), ("", "$hova"), ("s", "\""), )), (0, (("t", "echo "), ("s", "\""), ("", "$hova"), ("s", "\""), )),))

#kep("/02_ILLUSZTRACIOK/oldalkocsi_rajz.svg", 126.0mm, "20.2", [A Cédula és a segédprogramja. Egy sor kérdés, egy sor válasz, aztán vége.])

== Hogyan beszéljenek

#kodlap([Indít, beír egy sort, megvárja az első választ, és bezárja.], none, "cedula/src-tauri/src/seged.rs", false, ((0, (("k", "pub async fn "), ("f", "szamol"), ("", "<R: "), ("t", "Runtime"), ("", ">("), )), (4, (("", "    app: "), ("k", "&"), ("t", "AppHandle"), ("", "<R>,"), )), (4, (("", "    szoveg: "), ("k", "&"), ("t", "str"), ("", ","), )), (0, (("", ") -> "), ("t", "Eredmeny"), ("", "<Szamlalas> {"), )), (4, (("k", "    let "), ("", "hiba = |h: "), ("t", "tauri_plugin_shell"), ("", "::Error| Hiba::Seged(h.to_string());"), )), (4, (("k", "    let "), ("", "seged = app.shell().sidecar("), ("s", "\"szamlalo\""), ("", ").map_err(hiba)?;"), )), (4, (("k", "    let "), ("", "("), ("k", "mut "), ("", "jon, "), ("k", "mut "), ("", "gyerek) = seged.spawn().map_err(hiba)?;"), )), (0, ()), (4, (("k", "    let "), ("", "kerdes = serde_json::json!({ "), ("s", "\"szoveg\""), ("", ": "), ("t", "szoveg "), ("", "});"), )), (4, (("", "    gyerek.write("), ("f", "format!"), ("", "("), ("s", "\"{kerdes}"), ("n", "\\n"), ("s", "\""), ("", ").as_bytes()).map_err(hiba)?;"), )), (0, ()), (4, (("k", "    while let "), ("t", "Some"), ("", "(esemeny) = jon.recv()."), ("k", "await "), ("", "{"), )), (8, (("k", "        match "), ("", "esemeny {"), )), (12, (("", "            CommandEvent::Stdout(sor) => {"), )), (16, (("", "                gyerek.kill().map_err(hiba)?;"), )), (16, (("k", "                return "), ("", "serde_json::from_slice(&sor)"), )), (20, (("", "                    .map_err(|h| Hiba::Seged(h.to_string()));"), )), (12, (("", "            }"), )), (12, (("", "            CommandEvent::Stderr(sor) => {"), )), (16, (("", "                log::warn!("), ("s", "\"{}\""), ("", ", "), ("t", "String"), ("", "::from_utf8_lossy(&sor));"), )), (12, (("", "            }"), )), (12, (("", "            CommandEvent::Error(h) => "), ("k", "return "), ("t", "Err"), ("", "(Hiba::Seged(h)),"), )), (12, (("", "            _ => "), ("k", "break"), ("", ","), )), (8, (("", "        }"), )), (4, (("", "    }"), )), (4, (("t", "    Err"), ("", "(Hiba::Seged("), ("s", "\"válasz nélkül kilépett\""), ("", ".into()))"), )), (0, (("", "}"), )),))

Soronként egy JSON: ennél egyszerűbb szabály nincs, és minden nyelven megírható. A hibaüzenetnek ott a külön csatorna, a #kod("stderr"), azt a mag a naplóba teszi. Ha a segéd válasz nélkül kilép, az is hiba, és ki kell mondani.

A Cédula minden kérdéshez új példányt indít, mert ritkán kell. Ha másodpercenként tízszer kellene, akkor egyszer indulna, és sorban kapná a kérdéseket. Ilyenkor már számozni kell őket, mert a válasz nem biztos, hogy sorrendben jön.

== Az árva folyamat

Ha a programod összeomlik, a segéd ott maradhat. Fut tovább, láthatatlanul, és a következő frissítésnél fogja a fájlt. A legegyszerűbb védekezés a segédben van: olvassa a bemenetét, és ha az bezárult, lépjen ki. A #kod("szamlalo") így működik, kipróbáltam: a bemenet végén nulla kóddal kilép.

Ha idegen programot viszel, azt nem tudod átírni. Ott a mag dolga, hogy kilépéskor leállítsa, amit elindított, és összeomlás után induláskor is megnézze, nincs-⁠e ott a tegnapi.

== A felületről hívva

Programot a lapról is lehet indítani, a #kod("shell") bővítménnyel. A jogosítványban név szerint fel kell sorolni, mit, és milyen paraméterekkel.

#kodlap([Ha mégis a lapról kell.], [A paraméter helye kötött, az értékére szabály van.], "", false, ((0, (("", "{"), )), (2, (("k", "  \"identifier\""), ("", ": "), ("s", "\"shell:allow-execute\""), ("", ","), )), (2, (("k", "  \"allow\""), ("", ": ["), )), (4, (("", "    {"), )), (6, (("k", "      \"name\""), ("", ": "), ("s", "\"binaries/szamlalo\""), ("", ","), )), (6, (("k", "      \"sidecar\""), ("", ": "), ("n", "true"), ("", ","), )), (6, (("k", "      \"args\""), ("", ": ["), ("s", "\"--fajl\""), ("", ", { "), ("k", "\"validator\""), ("", ": "), ("s", "\"^[a-z0-9_-]{1,40}\\\\.txt$\" "), ("", "}]"), )), (4, (("", "    }"), )), (2, (("", "  ]"), )), (0, (("", "}"), )),))

#doboz([Csapda], [Az #kod("\"args\": true") azt jelenti, hogy bármit. Ha a program egy parancsértelmező, akkor ez azonos azzal, mintha a felület bármit futtathatna a gépen. Windowson a #kod(".bat") és #kod(".cmd") fájlok külön veszélyesek: 2024-⁠ben kiderült, hogy a paramétereiket több nyelv könyvtára, köztük a Rusté is, rosszul védte~#hiv(67).])

A Cédulánál erre nincs szükség, mert a hívás a magból megy. Ott a hatókör nem számít, a Rust-kód azt indít, amit akar. Ezért a lap jogosítványában a #kod("shell") szó elő sem fordul.

== Miért nem találja

Fejlesztéskor minden jó, a kész programban pedig nem találja a #kod("git") vagy a #kod("node") parancsot. macOS-en és Linuxon ez klasszikus. Az ikonról indított program nem kapja meg azt az elérési utat, amelyet a terminálod beállító fájljai adnak~#hiv(36). Vagy teljes útvonalat használsz, vagy felolvasod a felhasználó terminálbeállítását, erre van kész csomag, a #kod("fix-path-env").

#tabla([A mellékelt program számlája], ([tétel], [mennyi],), (([méret], [a sajátja: a #kod("szamlalo") 0,3 MB, egy teljes Node ennek a százszorosa],), ([fordítás], [célgépenként külön],), ([aláírás], [mindet alá kell írni, macOS-en egyenként is],), ([frissítés], [a programoddal együtt megy],), ([hívás], [11 ms, ha minden alkalommal indul],),), (24.46, 101.54,), egyben: true)

#lepesek([Mielőtt melléteszel valamit], ([Van-e rá Rust-csomag? Sokszor van.], [Szabad-e terjeszteni? Nézd meg a licencét.], [Lefordul-e mind a három rendszerre és mindkét processzorra?], [Kilép-e, ha a bemenete bezárul?], [Mit csinál a programod, ha a segéd hiányzik vagy elszáll?],))

#place.flush()
#biz((("20.1", [A csomagoló a mellékelt program neve mögött a célhármast keresi.]), ("20.2", [Az ikonról indított program macOS-en és Linuxon nem a terminál elérési útját kapja.]), ("20.3", [A magból indított programra a jogosítvány hatóköre nem vonatkozik.]),), (("20.4", [A soronkénti JSON és a bemenet végén kilépő segéd a legtöbb esetben elég, saját hálózati kapcsolat nélkül.]),), (("20.5", [Mikor lesz a mellékelt programok aláírása minden rendszeren a csomagoló dolga?]),))

#place.flush()
#fejezet(21, "Hálózat, hivatkozás, egy példány", [Egy hivatkozással bárki kitöltheti a programod űrlapját. Az a kérdés, hogy el is mentheti-⁠e.], c: tenger)
== Három út a hálózatra

#tabla([Ki kérjen adatot], ([út], [előnye], [hátránya],), (([a lap #kod("fetch") hívása], [ismerős], [CORS, és a szabályzatba be kell írni a címet],), ([#kod("http") bővítmény], [nincs CORS, hatókör a jogosítványban], [a kulcs a lapon van],), ([saját parancs a magban], [a kulcs a magban marad], [neked kell megírni],),), (30.94, 44.10, 50.96,), egyben: true)

A CORS-t itt nem lehet kikapcsolni, és nem is kell. Ha a kiszolgáló a tiéd, engedélyezd rajta a program címét, de ne feledd, hogy az három rendszeren kétféle. Ha nem a tiéd, akkor a mag kérjen, ott nincs CORS.

A döntő kérdés a kulcs. Ami a lapon van, azt a bejutott kód elviszi. Ha a szolgáltatáshoz titok kell, a mag tartsa, és a felület csak annyit mondjon: „kérem a listát”.

#doboz([Apróság a leírásban], [A #kod("http") bővítmény lapján a példa #kod("https://", "*.", "tauri.", "app") címet enged, a mintakód viszont #kod("http://") címet kér~#hiv(34). Kipróbáltam: a kapu visszadobja. A hatókörben a protokoll is számít.])

A bejövő irányról: ha a programod a gépen kiszolgálót nyit, azt a gép minden programja és a böngésző minden lapja elérheti. A #kod("localhost") bővítmény a saját lapodat szolgálja ki így, és a leírása maga figyelmeztet, hogy jelentős biztonsági kockázat. A legtöbb programnak nincs rá szüksége.

== Saját hivatkozás

A #kod("cedula://", "uj?cim=", "Tej") címre kattintva megnyílik a Cédula, és ki van töltve az űrlap. Ez kényelmes, és ez az a pont, ahol az egész internet be tud nyúlni a programba. Levélből, weblapról, csevegésből bárki küldhet ilyet.

#kep("/02_ILLUSZTRACIOK/melyhivatkozas.svg", 126.0mm, "21.1", [A hivatkozás útja a kattintástól az űrlapig. Mentés csak a végén van, és azt a felhasználó végzi.])

#kodlap([Szűk értelmező: egy művelet, két mező.], [Ami nem illik bele, abból semmi nem lesz.], "cedula/src-tauri/src/hivatkozas.rs", false, ((0, (("c", "/// Bárki küldhet ilyen hivatkozást, ezért csak vázlat lesz belőle:"), )), (0, (("c", "/// menteni a felhasználó ment, gombbal."), )), (0, (("k", "pub fn "), ("f", "ertelmez"), ("", "(cim: "), ("k", "&"), ("t", "Url"), ("", ") -> "), ("t", "Option"), ("", "<Vazlat> {"), )), (4, (("k", "    if "), ("", "cim.scheme() != "), ("s", "\"cedula\" "), ("", "|| cim.host_str() != "), ("t", "Some"), ("", "("), ("s", "\"uj\""), ("", ") {"), )), (8, (("k", "        return "), ("t", "None"), ("", ";"), )), (4, (("", "    }"), )), (4, (("k", "    let mut "), ("", "v = Vazlat { cim: "), ("t", "String"), ("", "::new(), szoveg: "), ("t", "String"), ("", "::new() };"), )), (4, (("k", "    for "), ("", "(nev, ertek) "), ("k", "in "), ("", "cim.query_pairs() {"), )), (8, (("k", "        match "), ("", "nev.as_ref() {"), )), (12, (("s", "            \"cim\" "), ("", "=> v.cim = ertek.into_owned(),"), )), (12, (("s", "            \"szoveg\" "), ("", "=> v.szoveg = ertek.into_owned(),"), )), (12, (("", "            _ => "), ("k", "return "), ("t", "None"), ("", ","), )), (8, (("", "        }"), )), (4, (("", "    }"), )), (4, (("", "    v.ellenoriz().ok()"), )), (0, (("", "}"), )),))

Kipróbáltam a kész programon. A #kod("cedula://", "torol?cim=…") címre semmi nem történt, csak a naplóba került egy sor. A helyes címre kitöltődött az űrlap, és az adatbázisban továbbra is nulla cédula volt. A mentés gomb a felhasználóé.

#tabla([Mit szabad hivatkozásból], ([igen], [nem],), (([megnyitni egy nézetet], [törölni, fizetni, küldeni],), ([kitölteni egy űrlapot], [menteni kérdés nélkül],), ([bejelentkezés visszatérő lépése, ellenőrző kóddal], [titkot átvenni ellenőrzés nélkül],),), (72.59, 53.41,), egyben: true)

A hivatkozás rendszerenként máshogy érkezik. macOS-en és telefonon a futó program kapja meg eseményként. Windowson és Linuxon viszont új példány indul, és a cím a parancssorában van. Ezért tartozik ide a következő szakasz.

#doboz([Kipróbálás], [macOS-en a saját hivatkozás csak a becsomagolt, az Alkalmazások mappába tett programnál él~#hiv(32). #kod("tauri dev") alatt ne is keresd. Windowson és Linuxon a #kod("register_all") hívással fejlesztéskor is bejegyezhető.])

== Egyetlen példány

Két futó Cédula ugyanazt az adatbázist írná. Ezért a második megkéri az elsőt, hogy jöjjön elő, aztán kilép. Ezt a #kod("single-", "instance") bővítmény adja, és elsőként kell bejegyezni, mert a többinek már nem is szabad elindulnia.

#kodlap([A bővítmények sorrendje.], [Az első dönti el, hogy ez a példány él-⁠e.], "cedula/src-tauri/src/lib.rs", false, ((0, (("a", "#[cfg_attr(mobile, tauri::mobile_entry_point)]"), )), (0, (("k", "pub fn "), ("f", "run"), ("", "() {"), )), (4, (("", "    panik_a_naploba();"), )), (4, (("", "    tauri::Builder::default()"), )), (8, (("c", "        // ennek kell elsőnek lennie: a második példány itt lép ki"), )), (8, (("", "        .plugin(tauri_plugin_single_instance::init(|app, _, _| {"), )), (12, (("k", "            let "), ("", "_ = ablakok::elohiv(app);"), )), (8, (("", "        }))"), )), (8, (("", "        .plugin(naplo())"), )), (8, (("", "        .plugin(orseg())"), )), (8, (("", "        .plugin(tauri_plugin_deep_link::init())"), )), (8, (("", "        .plugin(tauri_plugin_dialog::init())"), )), (8, (("", "        .plugin(tauri_plugin_opener::init())"), )), (8, (("", "        .plugin(tauri_plugin_shell::init())"), )), (8, (("", "        .plugin(tauri_plugin_window_state::Builder::new().build())"), )), (8, (("", "        .setup(elokeszit)"), )), (8, (("", "        .on_window_event(ablakok::bezaras)"), )), (8, (("", "        .invoke_handler(kezelo())"), )), (8, (("", "        .build(keret())"), )), (8, (("", "        .expect("), ("s", "\"a Cédula nem indult el\""), ("", ")"), )), (8, (("", "        .run(|app, esemeny| ablakok::futas(app, &esemeny));"), )), (0, (("", "}"), )),))

Megmértem: a második indítás 0,07 másodperc alatt lezajlik, nulla kóddal. A felhasználó annyit lát, hogy az ablak előjött. Ha a bővítmény #kod("deep-link") kapcsolója is be van kapcsolva, a második példány a címet is átadja, mielőtt kilép.

Az első indításnál van egy csapda. Ha a programot maga a hivatkozás indítja el, Windowson és Linuxon a cím előbb megérkezik, mint hogy a program figyelni kezdene. A forrásból derült ki. A megoldás egy külön kérdés induláskor: van-⁠e már cím? A kilencedik fejezetben ott a kódja.

== Mi legyen hálózat nélkül

Az asztali programtól azt várják, hogy repülőn is elinduljon. Három dolgot érdemes betartani. Az indulás ne várjon hálózatra. A frissítés keresése ne tartson fel semmit, és ha nem sikerül, ne szóljon. Amit pedig a felhasználó beírt, az előbb a gépen legyen meg, és csak utána menjen bárhová.

#lepesek([Hálózati átnézés], ([Írd össze az összes címet, amelyet a program hív, és ki hívja: a lap vagy a mag.], [Kulcs ne legyen a lapon, és ne legyen a programfájlban sem.], [Legyen időkorlát minden kérésen.], [Húzd ki a kábelt, és indítsd el a programot.], [Küldj magadnak rosszindulatú hivatkozást: túl hosszút, ismeretlen művelettel, szkripttel a szövegben.],))

#place.flush()
#biz((("21.1", [A saját hivatkozást bárki elküldheti, tartalma nem megbízható.]), ("21.2", [Windowson és Linuxon a hivatkozás új folyamat parancssorában érkezik, macOS-en eseményként.]), ("21.3", [A #kod("single-", "instance") bővítményt elsőként kell bejegyezni.]),), (("21.4", [Hivatkozásból csak olyan művelet induljon, amelyet a felhasználó a képernyőn lát és ő fejez be.]),), (("21.5", [Elterjed-⁠e az asztali programoknál az ellenőrzött, webcímhez kötött hivatkozás, ahogyan a telefonokon már szokás?]),))

#place.flush()
#pagebreak(weak: true)
#resz([Ötödik rész], [A kikötő], 5, moha, ((22, [Fordítás és méret]), (23, [Csomagok]), (24, [Aláírás]), (25, [Frissítés]), (26, [Gépi kiadás]),))

#fejezet(22, "Fordítás és méret", [Ugyanaz az üres program 9,2 vagy 2,4 megabájt, attól függően, milyen kapcsolókkal fordítod. A kódjából egy betűt sem változtattam.], c: moha)
#kep("/03_KEPEK_RENDEREK/fotok/ontode.jpg", 126mm, "22.1", [Olvasztott fém az öntőüstben. Ami itt eldől, azon később csak reszelni lehet.], vag: 83.8mm)

A Tauri nem kicsi, csak kicsire fordítható. A sablon a legtöbb jó kapcsolót már beállítja, de ha régi projekttel vagy kézzel kezdtél, lehet, hogy hiányoznak. Lépésenként mértem meg, melyik mennyit hoz.

#kep("/02_ILLUSZTRACIOK/meret.svg", 126.0mm, "22.2", [Egy üres program mérete a kapcsolók szerint, megabájtban. A sötétebb oszlopnál tart a sablon.])

#tabla([A kiadási profil sorai], ([kapcsoló], [mit tesz], [a program utána],), (([(semmi)], [a Cargo alapbeállítása], [9,16 MB],), ([#kod("strip = true")], [kidobja a hibakereső neveket], [6,72 MB],), ([#kod("lto = true"), #kod("codegen-", "units = 1")], [az egészet egyben nézi át], [5,22 MB],), ([#kod("panic = \"abort\"")], [hiba esetén leáll, nem takarít], [4,03 MB],), ([#kod("opt-", "level = \"s\"")], [kisebb kódot keres a gyorsabb helyett], [3,24 MB],), ([#kod("remove", "Unused", "Commands")], [a nem engedélyezett parancsok kimaradnak], [2,81 MB],), ([#kod("opt-", "level = \"z\""), az #kod("\"s\"") helyett], [még kisebb kód; a parancsok törlése nélkül mérve], [2,44 MB],),), (43.17, 57.81, 25.02,), egyben: true)

A #kod("remove", "Unused", "Commands") nem Rust-kapcsoló, hanem a #kod("tauri.", "conf.", "json") egyik sora. A jogosítványokból látja, mit nem hívhat senki, és azt be sem fordítja~#hiv(24). Két haszna van: kisebb a program, és ami nincs benne, azt nem lehet kihasználni.

#kep("/03_KEPEK_RENDEREK/fotok/floppy.jpg", 126mm, "22.3", [Nyolchüvelykes hajlékonylemez a bolgár IZOT gyárból. A legkisebb Tauri-program sem férne rá.], vag: 82.9mm)

== Honnan jön a 600 kilobájt

A hivatalos leírás szerint egy apró Tauri-program 600 kilobájtnál is kisebb lehet~#hiv(49). Nekem a legkisebb is négyszer akkora lett, ezért megnéztem, honnan való a szám. A projekt tárában a bemutatkozó lap minden régi változata megvan~#hiv(73).

#tabla([Egy sor a bemutatkozó lap táblázatából], ([mikortól], [Tauri], [Electron],), (([2019\. július 13.], [3,6 MB], [148,7 MB],), ([2019\. július 24.], [2,6 MB], [147,7 MB],), ([2019\. december 1.], [0,6 MB], [47,7 MB],),), (61.36, 28.99, 35.66,), egyben: true)

Az utolsó lépéshez nincs indoklás, és ugyanazon a lapon ott maradt a régi mondat: 3 megabájt alatt. Az Electron száma közben végig együtt mozgott a Tauriéval. Hogy mit mértek, nem tudom. Az én 2,44 megabájtom a középső sorhoz áll közel, ezért annak hiszek.

== Mennyibe kerül a kicsi

A méret nem ingyen van. A Cédula adatbázisát mindhárom fokozattal lefordítottam, és ugyanazt a mérést futtattam rajtuk.

#tabla([Ugyanaz a munka három fokozattal], ([művelet], [#kod("3")], [#kod("\"s\"")], [#kod("\"z\"")],), (([98 000 cédula beírása], [1,69 s], [1,86 s], [2,36 s],), ([gyakori szó keresése százezer közt], [44 ms], [48 ms], [66 ms],),), (67.73, 19.42, 19.42, 19.42,), egyben: true)

Az #kod("\"s\"") tíz százalékkal lassabb, a #kod("\"z\"") negyven-ötvennel. A Cédula az #kod("\"s\"") mellett maradt: a különbséget ember nem veszi észre, a letöltésnél viszont minden megabájt számít valakinek. Ha a programod képet vagy hangot dolgoz fel, maradj a hármasnál.

== Mi van benne

#kep("/02_ILLUSZTRACIOK/osszetetel.svg", 126.0mm, "22.4", [A Cédula gépi kódja, összetevőnként. A saját kódba a keretrendszer rád szabott részei is beleszámítanak.])

A kód négy nagy tömbből áll. Az első a program maga, de ennek a nagy részét nem te írtad: a Tauri sablonfüggvényeit a fordító a te típusaidra szabva itt bontja ki. A második az SQLite. A harmadik a Rust alapkönyvtára. A negyedik a Tauri, az ablakkezelőjével és a bővítményekkel együtt.

Egy tétel meglepett. A reguláris kifejezések könyvtára 410 kilobájt, több, mint maga az ablakkezelő. Nem én kértem: a kapu használja, hogy a webcímes jogokat összehasonlítsa. Ott van a legkisebb Tauri-programban is.

== Miért tart ennyi ideig

Egy teljes fordítás hármas fokozaton, a próbákkal együtt 468 egységből állt, és 141 másodpercig tartott. A legdrágább nem valamelyik könyvtár volt, hanem a saját programom: 51 másodperc, a kibontott sablonok miatt. Utána jött a Tauri 37, aztán az SQLite 15 másodperccel.

#tabla([Mire számíts ezen a gépen (M2, 8 GB)], ([mi], [idő],), (([az első fejlesztői fordítás], [42 s],), ([utána egy sor változás a magban], [10 s],), ([ugyanez az alábbi kapcsolóval], [1,7 s],), ([egy sor változás a lapon], [azonnal, fordítás nélkül],), ([kiadás elölről, #kod("\"s\"") fokozaton, csomaggal], [97 s],),), (74.46, 51.54,), egyben: true)

Az a kapcsoló a könyv legjobb üzlete. A fejlesztői fordítás alapból teljes hibakereső adatot ír, és a gép az idő nagy részét ezzel tölti. A legtöbben sosem lépkednek végig a Rust-kódon hibakeresővel, csak a hiba sorszámára kíváncsiak. Az pedig megmarad.

#kodlap([A két profil.], [A felső sor hatodára vitte le a várakozást, és a munkamappa 2,5 gigabájtról 1,8-⁠ra csökkent.], "cedula/src-tauri/Cargo.toml", false, ((0, (("k", "[profile.dev]"), )), (0, (("", "debug = "), ("s", "\"line-tables-only\""), )), (0, ()), (0, (("k", "[profile.release]"), )), (0, (("", "codegen-units = "), ("n", "1"), )), (0, (("", "lto = "), ("n", "true"), )), (0, (("", "opt-level = "), ("s", "\"s\""), )), (0, (("", "panic = "), ("s", "\"abort\""), )), (0, (("", "strip = "), ("n", "true"), )),))

#lepesek([Ha még mindig lassú], ([A felületen dolgozz először. Amíg csak a lapot írod, nincs fordítás.], [A közös #kod("CARGO_", "TARGET_", "DIR") több projektnél megosztja a kész könyvtárakat.], [A kiadást bízd gépre, a huszonhatodik fejezet szerint.], [Figyeld a lemezt. A munkamappa könnyen több gigabájt, és magától nem fogy.],))

Az utolsót komolyan mondom. A könyv mérései közben többször is majdnem betelt a lemezem. Ha értelmetlen fordítási hibát kapsz, az első kérdés: van-⁠e még hely?

== Amit ne tegyél

#kepalvo("/03_KEPEK_RENDEREK/fotok/ontomunkas.jpg", 78.0mm, "22.5", [Daniel A. Wehrschmidt: Öntőmunkás, 1899. A forma az övé, a nyers öntvényt más csiszolja.])

Ne tömörítsd a programfájlt külön csomagolóval, például UPX-szel. Kisebb lesz, de minden induláskor ki kell bontania magát, az aláírás megsérülhet, és a víruskeresők joggal gyanakodnak rá. A telepítő amúgy is tömörít: a Cédula programfájlja 4,7 megabájt, a letölthető lemezkép fele akkora.

És ne a Rust-oldalon kezdd a fogyókúrát. Egyetlen nagy háttérkép vagy egy el nem hagyott betűkészlet többet nyom, mint az összes kapcsoló haszna együtt. A lap fájljai a programban utaznak, tehát azokat nézd át először.

#place.flush()
#biz((("22.1", [Egy üres Tauri-program ezen a gépen, a sablon beállításaival 4,03 megabájt, a legkisebb beállítással 2,44.]), ("22.2", [Az #kod("opt-", "level = \"z\"") a Cédula adatbázis-műveleteit negyven-ötven százalékkal lassította a hármashoz képest.]),), (("22.3", [A legtöbb programnak az #kod("\"s\"") a jó középút: ötödével kisebb program, és a tízszázalékos lassulást senki nem veszi észre.]),), (("22.4", [Meddig csökkenthető a kibontott sablonok mennyisége? A hármas változat típustörölt futtatója épp ezt ígéri.]),))

#place.flush()
#fejezet(23, "Csomagok", [Ugyanaz a program macOS-en öt megabájt, Linuxon, AppImage-ben hetven fölött. A különbség a böngésző.], c: moha)
#kep("/03_KEPEK_RENDEREK/fotok/terminal.jpg", 126mm, "23.1", [Konténerek Port Elizabethben, New Jerseyben. A daru nem tudja, mi van a dobozban, és nem is kell tudnia.], vag: 60.0mm)

A fordítás végén egy futtatható fájlod van. Azt még senki nem tudja rendesen letölteni, telepíteni és eltávolítani. A csomagoló dobozt tesz köré, minden rendszeren olyat, amilyet ott várnak.

#tabla([Melyik csomag kinek való], ([csomag], [rendszer], [mikor jó],), (([#kod(".app") egy #kod(".dmg") képben], [macOS], [a bolton kívül ez a megszokott],), ([#kod("-setup.exe") (NSIS)], [Windows], [a legtöbb programnak ez az első],), ([#kod(".msi") (WiX)], [Windows], [ha céges rendszergazda telepíti sok gépre],), ([#kod(".deb"), #kod(".rpm"), pacman], [Linux], [ha a felhasználó csomagkezelővel él],), ([AppImage], [Linux], [egyetlen fájl, telepítés nélkül],), ([Flatpak, Snap], [Linux], [külön leíróval, kézzel],), ([bolti csomag], [App Store, Microsoft Store], [külön beállítófájllal, külön szabályokkal],),), (32.44, 39.18, 54.39,), egyben: true)

A Windowsra szánt #kod("-setup.exe") alapból a felhasználó saját mappájába telepít, és nem kér rendszergazdai jogot~#hiv(30). Ez jó alap, hagyd így, hacsak nincs nyomós okod.

== Mi van a dobozban

#kodlap([A Cédula macOS-csomagja, a méretek bájtban.], [Ennyi az egész.], "", true, ((0, (("", "4742544  Contents/MacOS/cedula"), )), (1, (("", " 317440  Contents/MacOS/szamlalo"), )), (2, (("", "  84401  Contents/Resources/icon.icns"), )), (3, (("", "   1411  Contents/Info.plist"), )), (3, (("", "   2658  Contents/_CodeSignature/CodeResources"), )),))

Az #kod(".app") valójában mappa, a Finder mutatja egy fájlnak. Az #kod("Info.plist") mondja meg a rendszernek a nevet, az azonosítót, a verziót, a legkisebb macOS-t és azt is, hogy a #kod("cedula://") hivatkozás idetartozik. Ha a program kamerát vagy mikrofont használ, ide kell a magyarázat is, különben a rendszer kérdés nélkül elutasítja. A #kod("src-tauri") mappába tett saját #kod("Info.plist") magától beleolvad.

== A böngésző kérdése

macOS-en a motor a rendszer része. Linuxon függőség: a csomagkezelő hozza, vagy az AppImage magában viszi, ezért nagy. Windowson külön telepíthető összetevő, és neked kell dönteni, ki teszi fel, ha hiányzik.

#tabla([WebView2: öt út~#hiv(53)], ([beállítás], [ennyivel nő a telepítő], [mikor],), (([#kod("download", "Bootstrapper")], [semmivel], [ez az alap, de telepítéskor internet kell hozzá],), ([#kod("embed", "Bootstrapper")], [kb. 1,8 MB], [a letöltő benne van, a motor nem: internet itt is kell],), ([#kod("offline", "Installer")], [kb. 127 MB], [gépekre, ahol nincs internet],), ([#kod("fixedRuntime")], [kb. 180 MB], [ha a motor változatát te akarod rögzíteni],), ([#kod("skip")], [semmivel], [ha valaki más már előkészítette a gépeket],),), (31.44, 32.51, 62.05,), egyben: true)

A #kod("fixedRuntime") visszahozza azt, amitől az Electronnál szabadulni akartál: a motort neked kell frissítened, és vele a biztonsági javításokat is. Csak akkor válaszd, ha előírás kényszerít rá.

== A legrégebbi gép dönt

#tabla([Meddig nyúlhatsz vissza], ([rendszer], [mi szabja meg], [gyakorlati alsó határ],), (([Linux], [a gép, amelyen fordítasz: a glibc csak előre kompatibilis], [Ubuntu 22.04 vagy Debian 12],), ([macOS], [#kod("minimum", "System", "Version")], [a beállítás alapja 10.13, a Cédulában 11.0],), ([Windows], [a WebView2 és a Tauri], [Windows 10, a 7-⁠es támogatása a 2.12-⁠vel megszűnt],),), (18.26, 56.81, 50.95,), egyben: true)

Linuxon ez a leggyakoribb meglepetés. A saját, friss gépeden készült csomag a régebbin el sem indul, és a hibaüzenet egy könyvtár verziószámát emlegeti. Ezért fordíts a legrégebbi rendszeren, amelyet támogatni akarsz. A webkit2gtk 4.1 miatt ez ma az Ubuntu 22.04.

macOS-en a szám csak ígéret. A csomagoló beírja, amit megadsz, de nem ellenőrzi, hogy a lapod a régi Safari motorjával működik-⁠e. Azt neked kell kipróbálni.

== A DMG, amely nem készült el

Az első csomagolásnál a folyamat két percig állt, aztán hibával leállt. A csomagoló a Finderrel rendeztette volna el az ikonokat a képen, és a Finder nem válaszolt. A megoldás egyetlen környezeti változó volt, a #kod("CI=true"). Ettől a rendezés elmarad, a kép 27 másodperc alatt kész, csak kevésbé szép. Kiadó gépen ez amúgy is be van kapcsolva.

== Magyarul telepít?

#kep("/03_KEPEK_RENDEREK/fotok/hajo.jpg", 126mm, "23.2", [Két Maersk-hajó. A szabványos doboz tette lehetővé, hogy ekkorák legyenek.], vag: 59.1mm)

A #kod("-setup.exe") telepítőhöz a Tauri huszonnégy nyelvet mellékel, a magyar nincs köztük. A keret szövegei magyarul is megvannak az NSIS-ben, de a Tauri saját huszonnyolc mondatát le kell fordítani: hogy a program éppen fut, hogy van már újabb, hogy hiányzik a WebView2.

#kodlap([Magyar telepítő mindkét csomaghoz.], [A két szövegfájl a mintaprogram része, szabadon elvihető.], "cedula/src-tauri/tauri.conf.json", false, ((0, (("k", "\"windows\""), ("", ": {"), )), (2, (("k", "  \"nsis\""), ("", ": {"), )), (4, (("k", "    \"languages\""), ("", ": ["), ("s", "\"Hungarian\""), ("", "],"), )), (4, (("k", "    \"customLanguageFiles\""), ("", ": { "), ("k", "\"Hungarian\""), ("", ": "), ("s", "\"telepito/Hungarian.nsh\" "), ("", "}"), )), (2, (("", "  },"), )), (2, (("k", "  \"wix\""), ("", ": {"), )), (4, (("k", "    \"language\""), ("", ": { "), ("k", "\"hu-HU\""), ("", ": { "), ("k", "\"localePath\""), ("", ": "), ("s", "\"telepito/hu-HU.wxl\" "), ("", "} }"), )), (2, (("", "  }"), )), (0, (("", "}"), )),))

A #kod("Hungarian.nsh") fájlt egy próbatelepítővel lefordítottam, az NSIS 3.13 figyelmeztetés nélkül elfogadta. Valódi Windowson nem futott, ezt ki kell próbálnod.

== Ami ott marad

Az eltávolítás a programot viszi el, az adatot nem. Ez így helyes, de mondd meg valahol, hol keressék.

#tabla([Hol az adat, ha az azonosító hu.pelda.cedula], ([rendszer], [mappa],), (([macOS], [#kod("~/", "Library/", "Application Support/", "hu.", "pelda.", "cedula")],), ([Windows], [#kod("%APPDATA%\\\\hu.", "pelda.", "cedula")],), ([Linux], [#kod("~/.", "local/", "share/", "hu.", "pelda.", "cedula")],),), (26.57, 99.43,), egyben: true)

Ezért nem szabad az azonosítót kiadás után megváltoztatni. A program ugyanaz marad, de a felhasználó egy üres ablakot kap, mert az adatai a régi név alatt maradtak.

#lepesek([Csomagpróba], ([Vidd át olyan gépre, amelyen soha nem fejlesztettél. Virtuális gép is jó.], [Töltsd le böngészővel, ne pendrive-on vidd: a rendszer csak a letöltöttet ellenőrzi igazán.], [Telepítsd sima felhasználóként, rendszergazdai jog nélkül.], [Tedd olyan mappába, amelynek nevében szóköz és ékezet van.], [Telepítsd rá az újabb változatot. Megmaradt az adat?], [Távolítsd el, és nézd meg, mi maradt utána.],))

#place.flush()
#biz((("23.1", [Az AppImage magában viszi a webmotort, ezért hetven megabájt körül kezdődik.]), ("23.2", [A Linuxra szánt csomagot a legrégebbi támogatott rendszeren kell fordítani.]), ("23.3", [A Tauri a magyar NSIS-szövegeket nem adja, azokat neked kell mellékelned.]),), (("23.4", [A legtöbb Windows-programnak a felhasználó mappájába telepítő #kod("-setup.exe") és a letöltős WebView2 a jó választás.]),), (("23.5", [Mikor lesz a WebKitGTK olyan könnyen mellékelhető, hogy az AppImage ne hízzon a sokszorosára?]),))

#place.flush()
#fejezet(24, "Aláírás", [Az aláírás nem azt mondja, hogy a program jó. Azt mondja, kié, és hogy azóta senki nem nyúlt hozzá.], c: moha)
#kep("/03_KEPEK_RENDEREK/fotok/hengerpecset.jpg", 126.0mm, "24.1", [Mezopotámiai hengerpecset a Louvre-ból, mészkő. Agyagba görgetve ugyanazt mondta: ez az enyém, és bontatlan.])

Három aláírás van, és könnyű összekeverni őket. Más a céljuk, más ellenőrzi őket, és egyik sem helyettesíti a másikat.

#tabla([A három aláírás], ([melyik], [ki ellenőrzi], [mi van nélküle],), (([a rendszeré (Apple, Microsoft)], [a gép, letöltés után], [figyelmeztetés, vagy el sem indul],), ([a frissítőé], [a saját programod], [nincs, nem lehet kikapcsolni],), ([a csomagkezelőé (GPG)], [a linuxos csomagkezelő], [csak saját csomagtárnál kell],),), (43.89, 35.11, 47.01,), egyben: true)

#kep("/02_ILLUSZTRACIOK/alairasok.svg", 126.0mm, "24.2", [Mikor készül és ki nézi meg. A frissítő aláírása végig a tiéd, a másik kettőhöz más kell.])

== macOS

#kodlap([A Cédula, ahogy a könyvhöz készült: ad hoc aláírással.], [Az Apple szerint nem jó.], "", true, ((0, (("k", "$ codesign -dvv Cédula.app"), )), (0, (("", "Identifier=hu.pelda.cedula"), )), (0, (("", "Signature=adhoc"), )), (0, (("", "TeamIdentifier=not set"), )), (0, ()), (0, (("k", "$ spctl -a -vv Cédula.app"), )), (0, (("", "Cédula.app: rejected"), )),))

Az ad hoc aláírás annyit jelent: van pecsét, de név nélkül. Az M-sorozatú gépeken enélkül egyetlen program sem indul, ezért teszi rá a fordító magától. A saját gépeden elég. Aki viszont letölti, annak a rendszer azt mondja, hogy a fejlesztő nem ellenőrizhető.

Korábban ezen egy jobb kattintás átsegített. A macOS 15 óta nem: a felhasználónak a Beállítások Adatvédelem és biztonság lapján kell külön engedélyeznie~#hiv(2). Ezt egy barátodtól elvárhatod, egy vevőtől nem.

#lepesek([A rendes út macOS-en], ([Fejlesztői tagság az Apple-nél: évi 99 dollár. Ingyenes fiókkal hitelesítés nincs.], [#kod("Developer ID Application") tanúsítvány. Ez való bolton kívüli terjesztéshez.], [Fordítás: a Tauri a tanúsítvánnyal aláír, ha megtalálja.], [Hitelesítés: a Tauri feltölti az Apple-höz, ahol gép nézi át, nem ember.], [Tűzés: a kapott igazolás bekerül a csomagba, így internet nélkül is igazolható.],))

A könyvhöz ezt nem jártam végig, mert nincs hozzá tagságom. A lépések a leírásból valók~#hiv(37).

== Windows

Aláírás nélkül is fut a program, csak a SmartScreen kék ablaka jön elő, és abban meg kell keresni a továbblépést. Van egy fontos kivétel. A Windows 11 Smart App Control nevű védelme az ismeretlen, aláíratlan programot egyáltalán nem engedi, és egyenként nem lehet kivételt tenni~#hiv(52).

#tabla([Ami megváltozott, és a régi leírásokban még rosszul áll], ([régen], [most],), (([a drágább, EV tanúsítvánnyal azonnal eltűnt a figyelmeztetés], [2024 óta nem: a jó hírnevet mindkettőnek ki kell érdemelnie],), ([a kulcs egy fájl volt], [2023 júniusa óta hardveres tárban kell lennie],), ([három évre szólt], [2026\. március 1. óta legfeljebb 460 nap~#hiv(5)],),), (63.38, 62.62,), egyben: true)

Mivel a kulcs nem fájl többé, a gépi kiadáshoz felhős aláíró kell. A Microsofté az Artifact Signing, de azt az Európai Unióban csak szervezet veheti igénybe, magánszemély csak az Egyesült Államokban és Kanadában~#hiv(14). A Tauri bármilyen aláíróval együttműködik: a #kod("signCommand") beállításba beírod a parancsot, és ő minden fájlra lefuttatja.

A hírnév a tanúsítványhoz kötődik. Ha minden kiadást ugyanazzal írsz alá, az új változat örökli a régiek jó nevét.

== Linux

Az AppImage aláírható, de magától senki nem nézi meg. Aki akarja, külön eszközzel ellenőrizheti. A #kod(".deb") és az #kod(".rpm") aláírásának akkor van értelme, ha saját csomagtárat tartasz fenn, mert a csomagkezelő a tárat ellenőrzi.

== Mi kell a géphez

#tabla([Környezeti változók az aláíráshoz], ([változó], [mire],), (([#kod("TAURI_", "SIGNING_", "PRIVATE_", "KEY")], [a frissítő titkos kulcsa, tartalom vagy útvonal],), ([#kod("TAURI_", "SIGNING_", "PRIVATE_", "KEY_", "PASSWORD")], [a kulcs jelszava],), ([#kod("APPLE_", "CERTIFICATE")], [a #kod(".p12") tanúsítvány base64 alakban],), ([#kod("APPLE_", "CERTIFICATE_", "PASSWORD")], [a tanúsítvány jelszava],), ([#kod("APPLE_", "SIGNING_", "IDENTITY")], [melyik tanúsítvánnyal, ha több is van],), ([#kod("APPLE_ID"), #kod("APPLE_", "PASSWORD"), #kod("APPLE_TEAM_ID")], [hitelesítés jelszóval, erre a célra kért külön jelszóval],), ([#kod("APPLE_API_KEY"), #kod("APPLE_", "API_", "ISSUER")], [hitelesítés kulccsal, gépi kiadáshoz ez a jobb],), ([#kod("TAURI_", "WINDOWS_", "SIGNTOOL_", "PATH")], [a #kod("signtool.exe") helye],), ([#kod("TAURI_", "SIGNING_", "RPM_", "KEY")], [az #kod(".rpm") GPG-kulcsa],),), (55.41, 70.59,), egyben: true)

#doboz([Csapda], [A #kod(".env") fájlt a csomagoló nem olvassa, ezt a leírás külön kiemeli~#hiv(45). Jó is, hogy nem. 2023-⁠ban a sablonokban ajánlott Vite-beállítás minden #kod("TAURI_") kezdetű változót beleírt a lapba, a titkos kulcsot is. A tizenötödik fejezetben ott a története.])

== Kinél a kulcs

#kep("/03_KEPEK_RENDEREK/fotok/pecset.jpg", 126mm, "24.3", [Levelek pecsétviasszal. Aki a pecsétnyomót elveszi, az a nevedben ír.], vag: 62.7mm)

A tanúsítványt vissza lehet vonni, és kaphatsz újat. A frissítő kulcsát nem. Ha elvész, a már telepített programjaid nem fogadnak el tőled több frissítést. Ha kiszivárog, más is küldhet nekik.

#lepesek([Kulcsrend], ([A titkos kulcs két helyen legyen: a kiadó gép titkai közt és egy példány a széfben, papíron vagy lezárt adathordozón.], [Legyen rajta jelszó, és az máshol legyen.], [Írd fel, ki fér hozzá. Ha ketten többen, mint kellene, vedd el tőlük.], [Próbáld ki évente, hogy a széfben lévő példánnyal valóban alá tudsz írni.], [Döntsd el előre, mit teszel, ha kiszivárog. A következő fejezetben van rá terv.],))

Van egy határ, amelyet az aláírás nem lép át. Ken Thompson 1984-⁠ben megmutatta, hogy a fordítóprogramba rejtett kód a tiszta forrásból is rosszat készít~#hiv(77). Az aláírás ilyenkor is érvényes. Azt bizonyítja, hogy a te géped készítette, azt nem, hogy a géped a tiéd.

#place.flush()
#biz((("24.1", [A macOS 15 óta a hitelesítetlen program indításához a rendszerbeállításokba kell menni.]), ("24.2", [A frissítő aláírása nem kapcsolható ki, és független a rendszer aláírásától.]), ("24.3", [A 2026. március 1. után kiadott kódaláíró tanúsítvány legfeljebb 460 napig érvényes.]),), (("24.4", [Aki pénzt kér a programért, annak a macOS-hitelesítés és a Windows-aláírás ára megtérül abból, akit a figyelmeztetés nem riaszt el.]),), (("24.5", [Lesz-⁠e olyan aláírás, amelyet magyar magánszemély is megfizethetően, felhőből kap Windowsra?]),))

#place.flush()
#fejezet(25, "Frissítés", [Fogtam egy régi, szabályosan aláírt csomagot, és 9.9.9 néven felkínáltam a frissítőnek. Elfogadta.], c: moha)
Nem törtem fel semmit. Az aláírás jó volt, csak a csomag volt régebbi a számánál. Élesben egy ilyenben ott lehet minden hiba, amelyet azóta kijavítottál. Ez a fejezet arról szól, hogyan működik a frissítő, és melyik egy sor zárja be ezt a rést.

#kep("/03_KEPEK_RENDEREK/fotok/utantoltes.jpg", 126mm, "25.1", [A Lucky Lady II utántöltés közben. 1949-⁠ben elsőként repülte körbe a Földet leszállás nélkül, négy ilyen találkozással.], vag: 81.0mm)

== Hogyan megy

#kep("/02_ILLUSZTRACIOK/frissites.svg", 126.0mm, "25.2", [A frissítés útja. A jegyzéket senki nem írta alá, a csomagot igen.])

A program letölt egy #emph[jegyzéket]: ez egy kis JSON-fájl, benne a legújabb verzió száma, a csomag címe és az aláírása. Ha a szám nagyobb, mint a sajátja, letölti a csomagot, és a beépített nyilvános kulccsal ellenőrzi. Csak utána telepít.

#kodlap([A jegyzék.], [Minden rendszer külön sor, és az aláírás maga a szöveg, nem útvonal.], "", false, ((0, (("", "{"), )), (2, (("k", "  \"version\""), ("", ": "), ("s", "\"1.1.0\""), ("", ","), )), (2, (("k", "  \"notes\""), ("", ": "), ("s", "\"Gyorsabb keresés, két hiba javítva.\""), ("", ","), )), (2, (("k", "  \"pub_date\""), ("", ": "), ("s", "\"2026-12-28T10:00:00Z\""), ("", ","), )), (2, (("k", "  \"platforms\""), ("", ": {"), )), (4, (("k", "    \"darwin-aarch64\""), ("", ": {"), )), (6, (("k", "      \"url\""), ("", ": "), ("s", "\"https://pelda.hu/cedula/1.1.0/cedula.app.tar.gz\""), ("", ","), )), (6, (("k", "      \"signature\""), ("", ": "), ("s", "\"dW50cnVzdGVkIGNvbW1lbnQ6IHNpZ25hdHVyZSBmcm9t…\""), )), (4, (("", "    }"), )), (2, (("", "  }"), )), (0, (("", "}"), )),))

A jegyzék lehet egyszerű fájl egy tárhelyen, vagy adhatja kiszolgáló is. Ha nincs újabb, a kiszolgáló 204-⁠es kóddal válaszol. Kiadott programban a cím csak #kod("https") lehet.

== Hat próba

A próbákhoz saját kulcsokat készítettem, és egy helyi kiszolgálót, amely azt mond, amit én akarok.

#tabla([Mit enged át a frissítő], ([mit kap], [mit tesz],), (([új verzió, jó aláírás], [letölti],), ([ugyanaz, egyetlen bit megváltoztatva], [elutasítja: hibás aláírás],), ([ugyanaz, idegen kulccsal aláírva], [elutasítja: más kulcs],), ([régi csomag, valódi számmal], [nem ajánlja fel],), ([régi csomag 9.9.9 néven, az aláírásban nincs verzió], [#strong[átengedi]],), ([régi csomag 9.9.9 néven, az aláírásban ott a verzió], [elutasítja: nem egyezik],),), (78.82, 47.18,), egyben: true)

#kodlap([A rés és a zárja.], [Az első próba azt bizonyítja, hogy alapbeállítással a régi csomag átjut.], "probak/tests/frissito.rs", false, ((0, (("c", "/// A jegyzéket senki sem írta alá: a verziószám bármi lehet benne."), )), (0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "regi_csomag_uj_szam_alatt"), ("", "() {"), )), (4, (("c", "    // olyan aláírás, amelyben nincs benne a verzió"), )), (4, (("k", "    let "), ("", "alairas = "), ("f", "include_str!"), ("", "("), ("s", "\"../alairt/regi_verzio_nelkul.sig\""), ("", ");"), )), (4, (("k", "    let "), ("", "cim = kiszolgalo("), ("s", "\"9.9.9\""), ("", ", alairas, REGI);"), )), (4, (("k", "    let "), ("", "bajt = tolt(&cim, Value::Null).expect("), ("s", "\"alapbeállítással\""), ("", ");"), )), (4, (("f", "    assert_eq!"), ("", "(bajt, "), ("t", "Some"), ("", "(REGI.len()), "), ("s", "\"a hibás régi verzió átjutott\""), ("", ");"), )), (0, ()), (4, (("k", "    let "), ("", "szigoru = json!({ "), ("s", "\"requireSignedVersion\""), ("", ": "), ("t", "true "), ("", "});"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"{}\""), ("", ", tolt(&cim, szigoru).expect_err("), ("s", "\"nincs verzió\""), ("", "));"), )), (0, (("", "}"), )), (0, ()), (0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "ha_a_verzio_is_alairt"), ("", "() {"), )), (4, (("k", "    let "), ("", "cim ="), )), (8, (("", "        kiszolgalo("), ("s", "\"9.9.9\""), ("", ", "), ("f", "include_str!"), ("", "("), ("s", "\"../alairt/regi.sig\""), ("", "), REGI);"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"{}\""), ("", ", tolt(&cim, Value::Null).expect_err("), ("s", "\"eltér\""), ("", "));"), )), (0, (("", "}"), )),))

Kinek éri ez meg? Annak, aki a tárhelyedhez hozzáfér, de a kulcsodhoz nem. Új csomagot nem tud aláírni, de van egy fiókja a régiekből. Kiválasztja azt, amelyikben ismer egy hibát, és visszaviszi rá az összes felhasználódat. Visszajátszásos támadásnak hívják, és a csomagkezelőknél már 2008-⁠ban leírták~#hiv(6). Ott csak új telepítésnél működött, mert a csomagkezelő nem lép vissza. Itt a hamis szám ezt is megkerüli.

Van egy csendesebb változata is. Aki a tárhelyet uralja, annak elég, ha nem mutatja az új jegyzéket. A programod azt hiszi, hogy friss, és ezt ma semmi nem veszi észre. A kutatók javaslata aláírt, lejárati idővel ellátott jegyzék~#hiv(21).

#doboz([Egy sor], [A mostani parancssori eszköz a verziót már beleírja az aláírásba. A frissítő viszont a verzió nélkülit is elfogadja, hogy a régi csomagok működjenek. Kapcsold be a #kod("require", "Signed", "Version") beállítást, és ezzel a rés bezárul.])

#kodlap([A frissítő beállítása.], [A nyilvános kulcs szöveg, nem fájlnév.], "", false, ((0, (("", "{"), )), (2, (("k", "  \"bundle\""), ("", ": { "), ("k", "\"createUpdaterArtifacts\""), ("", ": "), ("n", "true "), ("", "},"), )), (2, (("k", "  \"plugins\""), ("", ": {"), )), (4, (("k", "    \"updater\""), ("", ": {"), )), (6, (("k", "      \"pubkey\""), ("", ": "), ("s", "\"dW50cnVzdGVkIGNvbW1lbnQ6IG1pbmlzaWduIHB1YmxpYyBrZXk…\""), ("", ","), )), (6, (("k", "      \"endpoints\""), ("", ": ["), ("s", "\"https://pelda.hu/cedula/legujabb.json\""), ("", "],"), )), (6, (("k", "      \"requireSignedVersion\""), ("", ": "), ("n", "true"), )), (4, (("", "    }"), )), (2, (("", "  }"), )), (0, (("", "}"), )),))

Ha már van kint programod, a sorrend számít. Előbb adj ki egy változatot, amelynek az aláírásában benne van a verzió, és csak utána kapcsold be a szigort.

== Az aláírás maga

A Tauri a minisign formátumot használja, benne Ed25519 aláírással. A kulcs rövid, az ellenőrzés gyors, és nincs benne beállítanivaló, amit el lehetne rontani~#hiv(3). Ezért nem kérdez semmit a #kod("tauri signer generate"), csak egy jelszót.

== Mikor szóljon

#tabla([Rossz szokás és jobb helyette], ([rossz], [jobb],), (([az indulást megállítja, amíg ellenőriz], [elindul, és fél perc múlva néz utána, csendben],), ([minden indításkor megkérdezi], [naponta egyszer, és a „később” egy hétig érvényes],), ([„Elérhető a 2.4.1.”], [mondja el egy mondatban, mi lett jobb],), ([magától újraindul], [csak akkor, ha nincs mentetlen munka],), ([hiba esetén ablakot dob], [naplóba ír, és legközelebb újra próbálja],),), (57.25, 68.75,), egyben: true)

Windowson a telepítéshez a program kilép, ezt a rendszer kényszeríti ki. Előtte ments el mindent. macOS-en és Linuxon a csere futás közben megtörténik, és az új változat a következő induláskor él.

== Vissza is kell tudni lépni

Lesz olyan kiadás, amely elrontja valakinek a napját. Három dolgot készíts elő, amíg nyugalom van.

#lepesek([Rossz kiadás esetén], ([Vedd vissza a jegyzéket az előző változatra. Aki még nem frissített, az megmenekült.], [Aki már igen, annak új, nagyobb számú kiadás kell a régi kódból. Ne visszalépést kérj tőle, hanem előre lépést.], [Az adatbázis lépcsői ne bontsanak: ha a rossz kiadás oszlopot törölt, nincs hová visszamenni.], [Engedd ki először kevesekre. Kiszolgálóval ez egyszerű: a kérések tizede kap 200-⁠ast, a többi 204-⁠est.],))

== Ha baj van a kulccsal

Ha a titkos kulcs elveszett, a kint lévő programok nem fogadnak többé tőled semmit. Új kulccsal új program kell, és minden felhasználót kézzel kell áthívni.

Ha kiszivárgott, sietned kell. Készíts új kulcspárt, és adj ki még egy frissítést a régi kulccsal aláírva, amelyben már az új nyilvános kulcs van. Attól a géptől, amelyik ezt megkapta, a régi kulcs semmit nem ér. Amelyik nem kapta meg, az nyitva marad.

A legjobb terv persze az, ha a kulcs nem egyetlen ember gépén él, és ha a kiadó gép titkaihoz kevesen férnek hozzá. A Cédulában egyébként nincs frissítő, mert nincs mögötte kiszolgáló. Egy mintaprogramban ez rendben van, egy kiadottban nem.

#place.flush()
#biz((("25.1", [A frissítő jegyzéke nincs aláírva, csak a csomag.]), ("25.2", [Alapbeállítással egy régi, verzió nélkül aláírt csomag nagyobb szám alatt átjut.]), ("25.3", [A #kod("require", "Signed", "Version") ezt kizárja.]), ("25.4", [Az elveszett titkos kulcs nem pótolható.]),), (("25.5", [A csendes, naponta egyszeri ellenőrzés és a fokozatos kiengedés több bajt előz meg, mint bármilyen utólagos javítás.]),), (("25.6", [Mikor kerül a jegyzék is aláírás alá, hogy a frissítés visszatartását is észre lehessen venni?]),))

#place.flush()
#fejezet(26, "Gépi kiadás", [Négy csomag, három rendszer. Ezt egyetlen gépen nem tudod elkészíteni, tehát a kiadás eleve gépekre való.], c: moha)
#kep("/03_KEPEK_RENDEREK/fotok/futoszalag.jpg", 126mm, "26.1", [A Ford gyár szerelőszalagja 1913-⁠ban. Attól lett olcsó, hogy minden darab ugyanúgy készült.], vag: 81.0mm)

MSI-t csak Windows tud készíteni, macOS-csomagot csak macOS, és a Linuxra szántat a régi Linux. A GitHub gépein mindhárom megvan. A lényeg mégsem a kényelem, hanem az, hogy a kiadás minden lépése le van írva, és mindig ugyanaz.

#kep("/02_ILLUSZTRACIOK/munkafolyamat.svg", 126.0mm, "26.2", [A Cédula kiadása. Az első munka jogai csak olvasásra elegek, és ha elbukik, a többi el sem indul.])

== Előbb a próba

#kodlap([Az első munka.], [Egy gépen, percek alatt megmondja, érdemes-⁠e csomagolni.], "cedula/.github/workflows/kiadas.yml", false, ((0, (("k", "proba"), ("", ":"), )), (2, (("k", "  runs-on"), ("", ": ubuntu-24.04"), )), (2, (("k", "  steps"), ("", ":"), )), (4, (("", "    - "), ("k", "uses"), ("", ": actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 "), ("c", "# v7"), )), (4, (("", "    - "), ("k", "uses"), ("", ": actions/setup-node@8fccf151e3ba8038c300f83b40c8fd1e94f9c5ce "), ("c", "# v7"), )), (6, (("k", "      with"), ("", ": {"), ("k", " node-version"), ("", ": 24,"), ("k", " cache"), ("", ": npm }"), )), (4, (("", "    - "), ("k", "run"), ("", ": sudo apt-get update && sudo apt-get install -y libwebkit2gtk-4.1-dev"), )), (4, (("", "    - "), ("k", "run"), ("", ": npm ci && npm run lint && npm test && npm run build"), )), (4, (("", "    - "), ("k", "run"), ("", ": ./segedek.sh"), )), (4, (("", "    - "), ("k", "working-directory"), ("", ": src-tauri"), )), (6, (("k", "      run"), ("", ": |"), )), (8, (("", "        cargo fmt --check"), )), (8, (("", "        cargo clippy --all-targets --locked -- -D warnings"), )), (8, (("", "        cargo test --locked"), )), (4, (("", "    - "), ("k", "uses"), ("", ": EmbarkStudios/cargo-deny-action@bb119f768ea239e765aeaef5769558d4f21213aa "), ("c", "# v2"), )), (6, (("k", "      with"), ("", ": {"), ("k", " manifest-path"), ("", ": src-tauri/Cargo.toml }"), )),))

Két apróság sokat számít. Az #kod("npm ci") és a #kod("--locked") azt telepíti, ami a zárolt listában van, nem azt, ami ma a legújabb. A próba pedig külön munka, saját, szűk jogokkal: a titkokat meg sem kapja.

#kodlap([A második munka négyszer fut, négy célra.], [A két macOS-cél ugyanazon a géptípuson készül.], "cedula/.github/workflows/kiadas.yml", false, ((0, (("k", "csomag"), ("", ":"), )), (2, (("k", "  needs"), ("", ": proba"), )), (2, (("k", "  permissions"), ("", ":"), )), (4, (("k", "    contents"), ("", ": write"), )), (2, (("k", "  strategy"), ("", ":"), )), (4, (("k", "    fail-fast"), ("", ": false"), )), (4, (("k", "    matrix"), ("", ":"), )), (6, (("k", "      include"), ("", ":"), )), (8, (("", "        - {"), ("k", " gep"), ("", ": macos-latest,"), ("k", " cel"), ("", ": aarch64-apple-darwin }"), )), (8, (("", "        - {"), ("k", " gep"), ("", ": macos-latest,"), ("k", " cel"), ("", ": x86_64-apple-darwin }"), )), (8, (("", "        - {"), ("k", " gep"), ("", ": windows-latest,"), ("k", " cel"), ("", ": x86_64-pc-windows-msvc }"), )), (8, (("", "        - {"), ("k", " gep"), ("", ": ubuntu-22.04,"), ("k", " cel"), ("", ": x86_64-unknown-linux-gnu }"), )), (2, (("k", "  runs-on"), ("", ": ${{ matrix.gep }}"), )), (2, (("k", "  steps"), ("", ":"), )), (4, (("", "    - "), ("k", "uses"), ("", ": actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 "), ("c", "# v7"), )), (4, (("", "    - "), ("k", "uses"), ("", ": actions/setup-node@8fccf151e3ba8038c300f83b40c8fd1e94f9c5ce "), ("c", "# v7"), )), (6, (("k", "      with"), ("", ": {"), ("k", " node-version"), ("", ": 24,"), ("k", " cache"), ("", ": npm }"), )), (4, (("", "    - "), ("k", "if"), ("", ": runner.os == 'Linux'"), )), (6, (("k", "      run"), ("", ": |"), )), (8, (("", "        sudo apt-get update"), )), (8, (("", "        sudo apt-get install -y libwebkit2gtk-4.1-dev \\"), )), (10, (("", "          libappindicator3-dev librsvg2-dev patchelf xdg-utils"), )), (4, (("", "    - "), ("k", "run"), ("", ": rustup target add ${{ matrix.cel }}"), )), (4, (("", "    - "), ("k", "uses"), ("", ": Swatinem/rust-cache@d1527c8f67ef9af357290475d4af4b0fab8f12e0 "), ("c", "# v2"), )), (6, (("k", "      with"), ("", ": {"), ("k", " workspaces"), ("", ": src-tauri }"), )), (4, (("", "    - "), ("k", "run"), ("", ": npm ci"), )), (4, (("", "    - "), ("k", "shell"), ("", ": bash"), )), (6, (("k", "      run"), ("", ": ./segedek.sh ${{ matrix.cel }}"), )),))

#kodlap([A csomagolás és a vázlat.], [A titkok csak ebben az egy lépésben látszanak.], "cedula/.github/workflows/kiadas.yml", false, ((0, (("", "- "), ("k", "uses"), ("", ": tauri-apps/tauri-action@2bdb93444bec41549fade7826d20ae1631b599eb "), ("c", "# v1"), )), (2, (("k", "  env"), ("", ":"), )), (4, (("k", "    GITHUB_TOKEN"), ("", ": ${{ secrets.GITHUB_TOKEN }}"), )), (4, (("k", "    TAURI_SIGNING_PRIVATE_KEY"), ("", ": ${{ secrets.FRISSITO_KULCS }}"), )), (4, (("k", "    TAURI_SIGNING_PRIVATE_KEY_PASSWORD"), ("", ": ${{ secrets.FRISSITO_JELSZO }}"), )), (4, (("k", "    APPLE_CERTIFICATE"), ("", ": ${{ secrets.APPLE_CERTIFICATE }}"), )), (4, (("k", "    APPLE_CERTIFICATE_PASSWORD"), ("", ": ${{ secrets.APPLE_CERTIFICATE_PASSWORD }}"), )), (4, (("k", "    APPLE_ID"), ("", ": ${{ secrets.APPLE_ID }}"), )), (4, (("k", "    APPLE_PASSWORD"), ("", ": ${{ secrets.APPLE_PASSWORD }}"), )), (4, (("k", "    APPLE_TEAM_ID"), ("", ": ${{ secrets.APPLE_TEAM_ID }}"), )), (2, (("k", "  with"), ("", ":"), )), (4, (("k", "    tagName"), ("", ": v__VERSION__"), )), (4, (("k", "    releaseName"), ("", ": Cédula __VERSION__"), )), (4, (("k", "    releaseDraft"), ("", ": true"), )), (4, (("k", "    args"), ("", ": --target ${{ matrix.cel }}"), )),))

A #kod("releaseDraft") miatt a végén vázlat készül, nem kiadás. Letöltöd, kipróbálod, és csak azután teszed közzé. Ez az egyetlen kézi lépés, és ezt nem érdemes megspórolni.

#doboz([Őszintén], [Ezt a munkafolyamatot egy ellenőrző program átnézte, és hibátlannak találta. A könyvhöz nem futott le, mert ahhoz nyilvános tár és Apple-tagság kellett volna. A lépéseit a saját gépemen egyenként kipróbáltam, a windowsos és a linuxos rész kivételével.])

== Miért van ott az a hosszú szám

2025 márciusában valaki hozzáfért egy népszerű kiadói kellékhez, a #kod("tj-", "actions/", "changed-", "files") nevűhöz. Nem új változatot adott ki. A régi címkéket irányította át a saját kódjára, így az is a rosszat kapta, aki hónapok óta ugyanazt a számot használta. A kód a gép titkait beleírta a naplóba~#hiv(7).

A címke átírható, a kivonat nem. Ezért áll a #kod("uses:") sorokban negyven jegyű szám, mögötte megjegyzésben a változat. Csúnya, de ez az egy sor mondja meg, pontosan mi fut a kulcsaid mellett.

== Mit húztál be

A Cédula Rust-oldalán négyszázhatvannál több idegen csomag van. Nem olvastam el őket, és te sem fogod. Amit tehetsz: megkérdezed, melyikről tudnak már rosszat.

#kep("/03_KEPEK_RENDEREK/fotok/vonat.jpg", 126mm, "26.3", [Kombinált vonat. A rakomány idegen, a felelősség azé, aki továbbviszi.], vag: 79.7mm)

#kodlap([Az első futás a könyv saját mintaprogramján, 2026. december 28-⁠án.], none, "", true, ((0, (("k", "$ cargo audit"), )), (0, (("", "Scanning Cargo.lock for vulnerabilities (467 crate dependencies)"), )), (0, (("", "libsqlite3-sys 0.35.0  RUSTSEC-2026-0459  6.8 (medium)"), )), (0, (("", "zbus           5.19.1  RUSTSEC-2026-0724  5.5 (medium)"), )), (0, (("", "error: 2 vulnerabilities found!"), )), (0, (("", "warning: 3 allowed warnings found"), )),))

Kettőt talált. Az első a beépített SQLite hibája volt: egy előre elkészített adatbázisfájl kiolvastathatta a program memóriájának egy darabját. A Cédula csak a saját fájlját nyitja meg, tehát nem volt nagy a baj, de a javítás is csak egy sor volt. Frissítettem a könyvtárat, és közben két helyen a kódot is igazítani kellett, mert az új változat szigorúbb a számokkal.

A második más eset. A #kod("zbus") csak Linuxon él, a Tauri két bővítménye hozza magával, és amíg azok nem lépnek újabbra, én sem tudok. Ilyenkor nem elhallgatni kell, hanem leírni.

#kodlap([Amit elfogadunk, és amit nem.], [A kivétel mellett ott az oka és a napja, amikor újra elő kell venni.], "cedula/src-tauri/deny.toml", false, ((0, (("c", "# Mit fogadunk el a függőségektől: `cargo deny check`"), )), (0, (("k", "[graph]"), )), (0, (("", "targets = ["), )), (4, (("s", "    \"aarch64-apple-darwin\""), ("", ","), )), (4, (("s", "    \"x86_64-apple-darwin\""), ("", ","), )), (4, (("s", "    \"x86_64-pc-windows-msvc\""), ("", ","), )), (4, (("s", "    \"x86_64-unknown-linux-gnu\""), ("", ","), )), (0, (("", "]"), )), (0, ()), (0, (("k", "[advisories]"), )), (0, (("c", "# Kivétel csak indokkal és határidővel. A dátum után újra elő kell venni."), )), (0, (("", "ignore = ["), )), (4, (("", "    { id = "), ("s", "\"RUSTSEC-2026-0724\""), ("", ", reason = "), ("s", "\"zbus 5, csak Linuxon, a két bővítmény húzza be; 2027. február 1.\" "), ("", "},"), )), (0, (("", "]"), )), (0, (("", "unmaintained = "), ("s", "\"workspace\""), )), (0, ()), (0, (("k", "[licenses]"), )), (0, (("", "allow = ["), )), (4, (("s", "    \"MIT\""), ("", ","), )), (4, (("s", "    \"Apache-2.0\""), ("", ","), )), (4, (("s", "    \"Apache-2.0 WITH LLVM-exception\""), ("", ","), )), (4, (("s", "    \"BSD-3-Clause\""), ("", ","), )), (4, (("s", "    \"CC0-1.0\""), ("", ","), )), (4, (("s", "    \"ISC\""), ("", ","), )), (4, (("s", "    \"MPL-2.0\""), ("", ","), )), (4, (("s", "    \"Unicode-3.0\""), ("", ","), )), (4, (("s", "    \"Zlib\""), ("", ","), )), (0, (("", "]"), )), (0, (("", "private = { ignore = "), ("n", "true "), ("", "}"), )), (0, ()), (0, (("k", "[bans]"), )), (0, (("", "multiple-versions = "), ("s", "\"allow\""), )), (0, (("", "wildcards = "), ("s", "\"deny\""), )), (0, ()), (0, (("k", "[sources]"), )), (0, (("", "unknown-registry = "), ("s", "\"deny\""), )), (0, (("", "unknown-git = "), ("s", "\"deny\""), )),))

#tabla([Négy ellenőrzés, mind percek alatt lefut], ([eszköz], [mit néz],), (([#kod("cargo audit")], [ismert hibák a Rust-csomagokban],), ([#kod("cargo deny")], [ugyanaz, és a licencek, a források, a kivételek],), ([#kod("npm audit")], [ismert hibák a felület csomagjaiban],), ([frissítő robot], [szól, ha egy csomagból új van, és kérést nyit rá],),), (36.75, 89.25,), egyben: true)

Ezek az eszközök csak azt tudják, amit valaki már bejelentett. A tizenkettedik fejezetben említett 174 rosszindulatú csomag átlagosan 209 napig volt elérhető, mielőtt valaki észrevette~#hiv(18). Az ellenőrzés ezért fusson hetente magától is, ne csak kiadáskor.

== A titkok

#lepesek([Mielőtt az első kulcsot feltöltöd], ([A kiadás csak címkére induljon, és címkét csak az tehessen ki, aki kiadhat.], [Tedd a titkokat védett környezetbe, amely jóváhagyást kér.], [Idegen módosítási kérésre soha ne fusson olyan munka, amely titkot lát.], [A naplót nézd át egyszer figyelmesen: van-⁠e benne bármi, ami nem oda való.], [Tudd fejből, hol vonod vissza a tanúsítványt.],))

Ha egyszer beállt a rend, a kiadás három lépés marad: átírod a verziót, kiteszed a címkét, és megiszol egy teát. A kapu, a próba és a csomag mind lefut nélküled is. A vázlat kipróbálása viszont a tiéd.

#place.flush()
#biz((("26.1", [A GitHub-címke átírható, a kivonat nem, ezért a kiadó kellékeket kivonatra kell rögzíteni.]), ("26.2", [Az #kod("npm ci") és a #kod("--locked") a zárolt változatokat telepíti.]), ("26.3", [Egy karbantartott Tauri-program függőségei közt is lehet ismert hiba: a könyv mintaprogramjában kettő volt.]),), (("26.4", [A kiadás és a próba szétválasztása külön jogokkal olcsó, és a legtöbb véletlen kiszivárgást megfogja.]),), (("26.5", [Mikor lesz a Rust-csomagoknál is bizonyítható, hogy a letöltött kód a látható forrásból készült?]),))

#place.flush()
#pagebreak(weak: true)
#resz([Hatodik rész], [A műhely], 6, tinta, ((27, [Mobil]), (28, [Saját bővítmény]), (29, [Tesztelés]), (30, [Hibakeresés és teljesítmény]), (31, [Átállás]), (32, [Feladatok]), (33, [Húsz tévhit]), (34, [Ami nyitva maradt]),))

#fejezet(27, "Mobil", [A Tauri csapata 2024-⁠ben leírta, hogy túl sokat ígért, amikor a telefont egyenrangú polgárnak nevezte. Ritka őszinte mondat, és máig jó mérce.], c: tinta)
#kep("/03_KEPEK_RENDEREK/fotok/htc.jpg", 126mm, "27.1", [HTC Dream 2008-⁠ból, az első bolti telefon Androiddal.], vag: 69.0mm)

A kettes változat óta ugyanaz a projekt androidos és iOS-es programmá is fordítható. A csapat szavával: az alap megvan, élesben is használják, de nem minden került át az asztalról, és a fejlesztés sem olyan sima~#hiv(69).

#doboz([Honnan tudom], [Ezt a fejezetet olvasásból írtam. A könyv gépén nincs Xcode és nincs Android SDK, tehát itt semmit nem fordítottam le telefonra. Ami következik, a leírásból és a forráskódból való. Kezeld útikönyvnek, ne úti beszámolónak.])

== Mi jön veled

A mag, a híd, a kapu, a jogosítvány és a lap ugyanaz marad. Ami az asztalhoz tartozik, az elmarad: menü, tálcaikon, több ablak, mellékelt program, frissítő. A bővítmények közt ezt pontosan meg lehet nézni, mert mindegyik leírja magáról, hol mit tud.

#kep("/02_ILLUSZTRACIOK/bovitmenyek.svg", 126.0mm, "27.2", [A harminc hivatalos bővítmény öt rendszeren, a saját adatlapjuk szerint. Tíz működik mindenhol egyformán.])

Kilenc csak asztali, négy csak telefonon él, hat a telefonon kevesebbet tud. A #kod("fs") például alapból csak a program saját mappáját éri el, a #kod("dialog") nem tud mappát választani, az #kod("opener") csak webcímet nyit.

== Mi kell hozzá

#tabla([Felkészülés], ([mi], [Android], [iOS],), (([fejlesztőgép], [macOS, Windows vagy Linux], [csak macOS],), ([eszközök], [Android Studio, SDK és NDK], [a teljes Xcode],), ([Rust-célok], [négy], [három],), ([legrégebbi rendszer alapból], [Android 7.0], [iOS 15],), ([bolti tagság], [egyszeri 25 dollár], [évi 99 dollár],), ([felület hibakeresője], [Chrome, #kod("chrome://", "inspect")], [Safari, Fejlesztés menü],),), (43.99, 42.81, 39.20,), egyben: true)

== Nem program, hanem könyvtár

Telefonon nincs #kod("main"). A rendszer egy natív alkalmazást indít, és az tölti be a te kódodat könyvtárként. Ezért van a #kod("run") függvény a #kod("lib.rs") fájlban, és ezért áll fölötte egy különös sor. A Cédulában is ott van, bár csak asztalon fut.

#kodlap([Ennyi a különbség.], [Asztalon a main.rs hívja, telefonon a rendszer.], "", false, ((0, (("a", "#[cfg_attr(mobile, tauri::mobile_entry_point)]"), )), (0, (("k", "pub fn "), ("f", "run"), ("", "() {"), )),))

#lepesek([Az első futás telefonon], ([#kod("tauri android init") vagy #kod("tauri ios init"). Létrejön a natív projekt a #kod("gen") mappában.], [Tedd verziókezelőbe. Ezt innentől te is szerkeszted: ikon, jogosultság, aláírás.], [Ami asztali, azt tedd #kod("cfg(desktop)") mögé, különben nem fordul le.], [#kod("tauri android dev"): elindul a szimulátorban vagy a bekötött telefonon.], [Valódi iPhone-nál a fejlesztői kiszolgálónak a hálózaton is figyelnie kell. A címet a #kod("TAURI_", "DEV_", "HOST") változó adja.],))

#doboz([Csapda], [A fejlesztői kiszolgáló nem titkosít és nem kérdez jelszót. Amíg a telefon kedvéért a hálózaton figyel, a kávézó összes vendége elérheti a félkész lapodat. Otthoni hálózaton, rövid ideig rendben van.])

== A híd itt lassabb

Androidon a webnézet nem engedi, hogy a program elolvassa a saját protokollján érkező kérés törzsét. A Tauri ezért a kérést mindig szövegként küldi át, a régi úton. A tizedik fejezetben megmértem ezt a tartalék utat macOS-en: tíz megabájt feltöltése ott 3 helyett 771 ezredmásodperc volt. Telefonon ne számíts jobbra.

A tanulság ugyanaz, csak szigorúbb: képet, videót, nagy fájlt ne a hídon vigyél, hanem útvonallal vagy az asset protokollon.

== Két kapu egymás után

Az asztalon a Tauri kapuja az utolsó. A telefonon van mögötte még egy, a rendszeré. A kamerához mindkettő kell, és bármelyik nemet mondhat.

#tabla([Ugyanaz a kérés, két kapu], ([kapu], [hol írod le], [ki dönt],), (([Tauri], [a jogosítványban], [te, fordításkor],), ([Android], [#kod("Android", "Manifest.", "xml"), és futás közbeni kérdés], [a felhasználó, bármikor visszavonhatja],), ([iOS], [#kod("Info.plist"), indoklással], [a felhasználó, bármikor visszavonhatja],),), (16.54, 58.49, 50.97,), egyben: true)

Ezért a nemet itt nem hibának kell kezelni, hanem válasznak. A program működjön tovább kamera nélkül is, és mondja el, mi hiányzik.

== Ujjal, nem egérrel

#tabla([Ami asztalon jó, telefonon nem], ([asztalon], [telefonon],), (([rámutatásra megjelenő gomb], [nincs rámutatás],), ([14 képpontos link], [ujjal eltalálhatatlan, legalább 44 kell],), ([a fejléc az ablak tetején], [ott a kamera kivágása: #kod("env(safe-", "area-", "inset-", "top)")],), ([a vissza gomb a böngészőé], [Androidon a rendszeré, és a programból is kiléptethet],), ([az ablak addig él, amíg be nem zárják], [a rendszer bármikor leállíthatja a háttérben],),), (54.89, 71.11,), egyben: true)

Az utolsó sor a legfontosabb. A #kod("Suspended") esemény az utolsó biztos pillanat a mentésre, utána talán semmi nem fut már. Ha a program asztalon minden változást azonnal tárol, mint a Cédula, akkor ezzel nincs dolgod.

Az Android vissza gombját az #kod("on", "Back", "Button", "Press") adja át. Ha figyelsz rá, onnantól te felelsz érte: a program magától már nem lép vissza és nem is lép ki.

== Bolt

Androidra AAB készül, iOS-re IPA, mindkettő aláírva. A verziószámból a Tauri egész számot csinál: az 1.2.3 az 1002003 lesz. Az első androidos feltöltést kézzel kell elvégezni a Play felületén, és azt a Tauri később sem végzi el helyetted~#hiv(33).

Frissítő itt nincs, és nem is lehet: a bolt frissít. Ez kevesebb munka, de a javításod akkor ér oda, amikor az ellenőrzés végzett vele.

== Megéri?

#tabla([Mikor igen, mikor nem], ([igen], [inkább natív vagy más keret],), (([van egy asztali Tauri-programod, és kellene mellé egy egyszerű mobil nézet], [a program a kameráról, a térképről vagy a mozgásról szól],), ([belső céges eszköz, űrlapok, listák], [a háttérben kell folyamatosan dolgoznia],), ([a logika Rustban van, és közös], [az első benyomás a siker, és a felületnek natívnak kell hatnia],),), (67.01, 58.99,), egyben: true)

#place.flush()
#biz((("27.1", [Telefonon a programod könyvtár, a rendszer natív alkalmazása tölti be.]), ("27.2", [A harminc hivatalos bővítményből kilenc csak asztalon működik.]), ("27.3", [Androidon a hívás adata mindig a lassabb, szöveges úton megy.]),), (("27.4", [Meglévő asztali programhoz a mobil változat olcsó második termék.]), ("27.5", [Új, elsősorban mobil programhoz nem a Tauri a kézenfekvő választás.]),), (("27.6", [Elkészül-⁠e valaha a teljes bővítménykészlet mobilra, vagy marad a közösségé?]),))

#place.flush()
#fejezet(28, "Saját bővítmény", [A bővítmény nem azért jó, mert másnak is odaadhatod. Hanem mert alapból zárva van.], c: tinta)
Emlékszel a tizenharmadik fejezetre: a program saját parancsai minden ablakból hívhatók, amíg fel nem sorolod őket. A bővítménynél fordítva van. Ott semmi nem hívható, amíg egy jogosítvány ki nem mondja. Aki a kényesebb kódját bővítménybe teszi, az a jó alapbeállítást kapja ajándékba.

#kepalvo("/03_KEPEK_RENDEREK/fotok/szerszam.jpg", 60.1mm, "28.1", [Üveges szerszámai: vágók, fogók, szegek. Mindegyik egy dologra jó, és arra nagyon.])

#tabla([Mikor érdemes bővítménybe tenni], ([jel], [miért],), (([két programodban is kell], [egy helyen javítod],), ([olyasmihez nyúl, ami kényes], [alapból tiltott, saját hatókörrel],), ([a program életéhez kötődik], [indul, figyel, kilép a programmal együtt],), ([külön csapat dolgozik rajta], [saját próbák, saját verzió],),), (54.14, 71.86,), egyben: true)

== A mintapélda

A #kod("mentes") nevű bővítmény forgó biztonsági másolatot készít a program adatmappájának egy fájljáról. Megtartja az utolsó ötöt, a régebbit törli. Kicsi, de megvan benne minden: beállítás, parancs, jog, hatókör, életciklus.

#kodlap([A bővítmény összerakása.], [A kilépéskori mentéshez nem kell parancs, elég figyelni.], "bovitmeny/src/lib.rs", false, ((0, (("k", "pub fn "), ("f", "init"), ("", "<R: "), ("t", "Runtime"), ("", ">() -> "), ("t", "TauriPlugin"), ("", "<R, "), ("t", "Option"), ("", "<Beallitas>> {"), )), (4, (("", "    Builder::<R, "), ("t", "Option"), ("", "<Beallitas>>::new("), ("s", "\"mentes\""), ("", ")"), )), (8, (("", "        .invoke_handler(tauri::generate_handler!["), )), (12, (("", "            parancsok::keszit,"), )), (12, (("", "            parancsok::lista,"), )), (8, (("", "        ])"), )), (8, (("", "        .setup(|app, api| {"), )), (12, (("k", "            let "), ("", "beallitas = api.config().clone().unwrap_or_default();"), )), (12, (("k", "            let "), ("", "mappa = app.path().app_data_dir()?;"), )), (12, (("", "            app.manage(Mentes::uj(mappa, beallitas));"), )), (12, (("t", "            Ok"), ("", "(())"), )), (8, (("", "        })"), )), (8, (("", "        .on_event(|app, esemeny| {"), )), (12, (("k", "            if "), ("f", "matches!"), ("", "(esemeny, RunEvent::Exit) {"), )), (16, (("", "                app.mentes().kilepeskor();"), )), (12, (("", "            }"), )), (8, (("", "        })"), )), (8, (("", "        .build()"), )), (0, (("", "}"), )),))

A név szabály szerint kisbetű, számjegy és kötőjel, a csomagé pedig #kod("tauri-plugin-") kezdetű. A beállítás típusa #kod("Option"), mert a program el is hagyhatja. A #kod("Mentes") az állapotba kerül, és onnantól a mag oldaláról egy sorral elérhető.

#kodlap([Ettől lesz #kod("app.mentes()").], [Minden hivatalos bővítmény ugyanígy csinálja.], "bovitmeny/src/lib.rs", false, ((0, (("c", "/// A mag oldalán így hívható: `app.mentes().keszit(\"lista.txt\")`."), )), (0, (("k", "pub trait "), ("", "MentesExt<R: "), ("t", "Runtime"), ("", "> {"), )), (4, (("k", "    fn "), ("f", "mentes"), ("", "(&"), ("t", "self"), ("", ") -> "), ("k", "&"), ("t", "Mentes"), ("", ";"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "impl"), ("", "<R: "), ("t", "Runtime"), ("", ", T: "), ("t", "Manager"), ("", "<R>> MentesExt<R> "), ("k", "for "), ("", "T {"), )), (4, (("k", "    fn "), ("f", "mentes"), ("", "(&"), ("t", "self"), ("", ") -> "), ("k", "&"), ("t", "Mentes "), ("", "{"), )), (8, (("t", "        self"), ("", ".state::<Mentes>().inner()"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

#tabla([Mikor szól a keretrendszer], ([pont], [mire jó],), (([#kod("setup")], [induláskor: állapot, mappa, háttérszál],), ([#kod("on_navigation")], [a lap máshová menne: ilyen a Cédula őrsége a tizennegyedik fejezetben],), ([#kod("on_", "webview_", "ready")], [elkészült egy ablak],), ([#kod("on_event")], [minden programesemény, a kilépés is],), ([#kod("on_drop")], [a bővítmény megszűnik],),), (34.70, 91.30,), egyben: true)

== A kapu fele a tiéd

A Tauri azt ellenőrzi, hívható-⁠e a parancs. Azt nem tudja, melyik #emph[fájlra]. A hatókört ő olvassa be a jogosítványból, és odaadja, de összehasonlítani neked kell.

#kodlap([A hatókör ellenőrzése.], [A tiltás erősebb, és ha nincs találat, akkor nem.], "bovitmeny/src/parancsok.rs", false, ((0, (("c", "/// Egy hatókör-bejegyzés a jogosítványban: `{ \"fajl\": \"lista.txt\" }`"), )), (0, (("a", "#[derive(Debug, Deserialize)]"), )), (0, (("k", "pub struct "), ("t", "Bejegyzes "), ("", "{"), )), (4, (("", "    fajl: "), ("t", "String"), ("", ","), )), (0, (("", "}"), )), (0, ()), (0, (("k", "fn "), ("f", "ellenoriz"), ("", "("), )), (4, (("", "    fajl: "), ("k", "&"), ("t", "str"), ("", ","), )), (4, (("", "    sajat: "), ("k", "&"), ("t", "CommandScope"), ("", "<Bejegyzes>,"), )), (4, (("", "    kozos: "), ("k", "&"), ("t", "GlobalScope"), ("", "<Bejegyzes>,"), )), (0, (("", ") -> "), ("t", "Result"), ("", "<(), Hiba> {"), )), (4, (("k", "    let "), ("", "van ="), )), (8, (("", "        |lista: "), ("k", "&"), ("", "[Arc<Bejegyzes>]| lista.iter().any(|b| b.fajl == fajl);"), )), (4, (("k", "    let "), ("", "tiltott = van(sajat.denies()) || van(kozos.denies());"), )), (4, (("k", "    let "), ("", "engedett = van(sajat.allows()) || van(kozos.allows());"), )), (4, (("k", "    if "), ("", "engedett && !tiltott {"), )), (8, (("t", "        Ok"), ("", "(())"), )), (4, (("", "    } "), ("k", "else "), ("", "{"), )), (8, (("t", "        Err"), ("", "(Hiba::Tiltott(fajl.to_owned()))"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

#kodlap([A parancs.], [Az első sora az ellenőrzés, a második a munka.], "bovitmeny/src/parancsok.rs", false, ((0, (("a", "#[tauri::command]"), )), (0, (("k", "pub"), ("", "("), ("k", "crate"), ("", ") "), ("k", "async fn "), ("f", "keszit"), ("", "<R: "), ("t", "Runtime"), ("", ">("), )), (4, (("", "    app: "), ("t", "AppHandle"), ("", "<R>,"), )), (4, (("", "    sajat: "), ("t", "CommandScope"), ("", "<Bejegyzes>,"), )), (4, (("", "    kozos: "), ("t", "GlobalScope"), ("", "<Bejegyzes>,"), )), (4, (("", "    fajl: "), ("t", "String"), ("", ","), )), (0, (("", ") -> "), ("t", "Result"), ("", "<Masolat, Hiba> {"), )), (4, (("", "    ellenoriz(&fajl, &sajat, &kozos)?;"), )), (4, (("", "    app.mentes().keszit(&fajl)"), )), (0, (("", "}"), )),))

Ha ezt az első sort elfelejted, a fordító nem szól, a próba nem szól, és a hatókör csak dísz lesz a beállítófájlban. A 2026-⁠os #kod("fs") hiba pontosan ilyen volt: a leírt tiltás egy mappára nem élt. Ezért kell rá próba.

== Jogok, gépi segítséggel

#kodlap([A lista, amelyből a jogok készülnek.], [Parancsonként kettő: egy megengedő és egy tiltó.], "bovitmeny/build.rs", false, ((0, (("k", "const "), ("", "PARANCSOK: "), ("k", "&"), ("", "[&"), ("t", "str"), ("", "] = &["), ("s", "\"keszit\""), ("", ", "), ("s", "\"lista\""), ("", "];"), )), (0, ()), (0, (("k", "fn "), ("f", "main"), ("", "() {"), )), (4, (("", "    tauri_plugin::Builder::new(PARANCSOK).build();"), )), (0, (("", "}"), )),))

#kodlap([Az alapkészlet.], [Nézni szabad, készíteni külön kérésre.], "bovitmeny/permissions/default.toml", false, ((0, (("s", "\"$schema\" "), ("", "= "), ("s", "\"schemas/schema.json\""), )), (0, ()), (0, (("k", "[default]"), )), (0, (("", "description = "), ("s", "\"Megmutatja a másolatokat. Készíteni külön jog kell.\""), )), (0, (("", "permissions = ["), ("s", "\"allow-lista\""), ("", "]"), )),))

A #kod("default") a legfontosabb döntésed. Aki a bővítményt használja, többnyire ezt írja be, és nem gondolkodik tovább. Tedd bele azt, ami kár nélkül elhagyható felügyelet mellett is jó, és semmi többet. Írni, törölni, elindítani: ez mind külön jog.

#kodlap([A felületnek szánt oldal.], [A parancs neve előtt ott a bővítményé.], "bovitmeny/guest-js/index.ts", false, ((0, (("k", "import "), ("", "{ invoke } "), ("k", "from "), ("s", "\"@tauri-apps/api/core\""), ("", ";"), )), (0, ()), (0, (("k", "export interface "), ("", "Masolat {"), )), (2, (("", "  nev: "), ("t", "string"), ("", ";"), )), (2, (("", "  bajt: "), ("t", "number"), ("", ";"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "export const "), ("", "keszit = (fajl: "), ("t", "string"), ("", "): "), ("t", "Promise"), ("", "<Masolat> =>"), )), (2, (("", "  invoke("), ("s", "\"plugin:mentes|keszit\""), ("", ", { fajl });"), )), (0, ()), (0, (("k", "export const "), ("", "lista = (fajl: "), ("t", "string"), ("", "): "), ("t", "Promise"), ("", "<Masolat[]> =>"), )), (2, (("", "  invoke("), ("s", "\"plugin:mentes|lista\""), ("", ", { fajl });"), )),))

== Próbáld ki csukott kapuval

#kodlap([Négy hívás, mind a négynek el kell buknia, mindegyiknek másért.], none, "probak/tests/bovitmeny.rs", false, ((0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "a_bovitmeny_alapbol_zarva"), ("", "() {"), )), (4, (("k", "    let "), ("", "app = app();"), )), (4, (("k", "    let "), ("", "egy = ablak(&app, "), ("s", "\"egy\""), ("", ");"), )), (4, (("k", "    let "), ("", "hiv = |parancs: "), ("k", "&"), ("t", "str"), ("", ", fajl: "), ("k", "&"), ("t", "str"), ("", "| {"), )), (8, (("k", "        let "), ("", "parancs = "), ("f", "format!"), ("", "("), ("s", "\"plugin:mentes|{parancs}\""), ("", ");"), )), (8, (("k", "        let "), ("", "adat = json!({ "), ("s", "\"fajl\""), ("", ": "), ("t", "fajl "), ("", "});"), )), (8, (("", "        hiv_innen(&egy, "), ("s", "\"tauri://localhost\""), ("", ", &parancs, adat)"), )), (12, (("", "            .expect_err("), ("s", "\"nem futhat le\""), ("", ")"), )), (4, (("", "    };"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"jog nélkül: {}\""), ("", ", hiv("), ("s", "\"keszit\""), ("", ", "), ("s", "\"lista.txt\""), ("", "));"), )), (0, ()), (4, (("", "    app.add_capability("), )), (8, (("s", "        r#\"{ \"identifier\": \"m\", \"windows\": [\"egy\"],"), )), (13, (("s", "             \"permissions\": [\"mentes:default\","), )), (15, (("s", "               { \"identifier\": \"mentes:allow-keszit\","), )), (17, (("s", "                 \"allow\": [{ \"fajl\": \"nincs-ilyen.txt\" }] }] }\"#"), ("", ","), )), (4, (("", "    )"), )), (4, (("", "    .expect("), ("s", "\"jog\""), ("", ");"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"más fájlra: {}\""), ("", ", hiv("), ("s", "\"keszit\""), ("", ", "), ("s", "\"../titok.txt\""), ("", "));"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"jó fájlra:  {}\""), ("", ", hiv("), ("s", "\"keszit\""), ("", ", "), ("s", "\"nincs-ilyen.txt\""), ("", "));"), )), (4, (("c", "    // a hatókör csak ahhoz a parancshoz szól, amelyik mellé írtuk"), )), (4, (("f", "    println!"), ("", "("), ("s", "\"listázás:   {}\""), ("", ", hiv("), ("s", "\"lista\""), ("", ", "), ("s", "\"nincs-ilyen.txt\""), ("", "));"), )), (0, (("", "}"), )),))

#kodlap([A négy válasz.], [A harmadik már átjutott a kapun, csak fájl nem volt mögötte.], "", true, ((0, (("", "jog nélkül: mentes.keszit not allowed. Permissions associated with"), )), (12, (("", "            this command: mentes:allow-keszit"), )), (0, (("", "más fájlra: ehhez a fájlhoz nincs engedély: ../titok.txt"), )), (0, (("", "jó fájlra:  a másolat nem készült el: No such file or directory"), )), (0, (("", "listázás:   ehhez a fájlhoz nincs engedély: nincs-ilyen.txt"), )),))

Az utolsó sor engem is meglepett. A fájlt engedélyeztem, a listázást is, mégis tiltott. A hatókör ugyanis ahhoz az egy parancshoz tartozik, amelyik mellé írtam. Ha mindegyikre vonatkozzon, akkor önálló hatókör-bejegyzés kell, parancs nélkül. A leírásban ez egy félmondat, a próbában egy piros sor.

== Ha kiadod

#lepesek([Mielőtt mások is használnák], ([Írd le, melyik rendszeren mit tud. Erre külön táblázat van a #kod("Cargo.toml") fájlban, és a hivatalos lista is ebből készül.], [A hatókör formáját írd le példával. Ez az, amit a legtöbben elrontanak.], [Hibaszövegben ne legyen teljes útvonal.], [A Rust- és a JavaScript-rész verziója járjon együtt.], [Készülj a hármasra: a 2-⁠es bővítményt a 3-⁠as Tauri nem fogadja el~#hiv(54).],))

Mobilra a bővítménynek natív fele is lehet, Kotlinban és Swiftben. A Rust-oldal ilyenkor csak átadja a kérést. Ezt sem próbáltam ki, a leírásban külön oldala van.

#place.flush()
#biz((("28.1", [A bővítmény parancsai alapból tiltottak, a saját parancsok alapból szabadok.]), ("28.2", [A hatókört a Tauri beolvassa, de érvényesíteni a bővítmény dolga.]), ("28.3", [Az egy parancs mellé írt hatókör a többi parancsra nem érvényes.]),), (("28.4", [A kényes kód bővítménybe költöztetése akkor is megéri, ha senki más nem fogja használni.]),), (("28.5", [Hogyan lehetne fordításkor észrevenni, ha egy parancs a hatókörét nem ellenőrzi?]),))

#place.flush()
#fejezet(29, "Tesztelés", [A Cédula húsz Rust-próbája 0,03 másodperc alatt lefut. Közben egyetlen ablak sem nyílik ki, mégis a valódi kapun mennek át.], c: tinta)
#kep("/03_KEPEK_RENDEREK/fotok/szelcsatorna.jpg", 126mm, "29.1", [Mary Jackson mérnök modellel a NASA Langley szélcsatornájában. Kicsiben és gyakran: így olcsó hibázni.], vag: 81.0mm)

#kep("/02_ILLUSZTRACIOK/retegek.svg", 126.0mm, "29.2", [Öt réteg. Lefelé egyre lassabb és egyre igazabb. A Cédulában az első három gépi, a negyedik hiányzik, az ötödik kézi.])

#tabla([Melyik réteg mit fog meg], ([réteg], [példa a Cédulából], [mit nem lát],), (([tiszta függvény], [a hivatkozás értelmezése, a címkék keresése], [hogy bekötötted-⁠e],), ([parancs és kapu], [#kod("MockRuntime"): hívás névvel és JSON-nal], [a valódi motort],), ([felület], [#kod("mockIPC"): a hívás neve és alakja], [hogy a mag ugyanazt várja-⁠e],), ([egész program], [WebDriver, igazi ablakban], [a telepítést],), ([kézi lista], [ablak, menü, csomag, másik gép], [amit elfelejtesz megnézni],),), (27.03, 57.70, 41.27,), egyben: true)

== A mag, ablak nélkül

#kodlap([Ugyanaz a kezelő és ugyanaz a beállítás, mint élesben.], [Csak az ablak és a tár van a memóriában.], "cedula/src-tauri/src/proba.rs", false, ((0, (("c", "/// Ugyanaz a parancslista és ugyanaz a kapu, mint élesben; csak az ablak"), )), (0, (("c", "/// és a tár van a memóriában."), )), (0, (("k", "fn "), ("f", "app"), ("", "() -> "), ("t", "App"), ("", "<MockRuntime> {"), )), (4, (("k", "    let "), ("", "app = mock_builder()"), )), (8, (("", "        .plugin(tauri_plugin_opener::init())"), )), (8, (("", "        .invoke_handler("), ("k", "crate"), ("", "::kezelo())"), )), (8, (("", "        .build("), ("k", "crate"), ("", "::keret())"), )), (8, (("", "        .expect("), ("s", "\"app\""), ("", ");"), )), (4, (("k", "    let "), ("", "ut = std::env::temp_dir().join("), ("s", "\"cedula-proba-nincs.json\""), ("", ");"), )), (4, (("", "    app.manage(Allapot::uj(Tar::memoriaban().expect("), ("s", "\"tár\""), ("", "), ut));"), )), (4, (("", "    app"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "fn "), ("f", "ablak"), ("", "("), )), (4, (("", "    app: "), ("k", "&"), ("t", "App"), ("", "<MockRuntime>,"), )), (4, (("", "    nev: "), ("k", "&"), ("t", "str"), ("", ","), )), (0, (("", ") -> "), ("t", "WebviewWindow"), ("", "<MockRuntime> {"), )), (4, (("", "    app.get_webview_window(nev).unwrap_or_else(|| {"), )), (8, (("", "        WebviewWindowBuilder::new(app, nev, "), ("t", "Default"), ("", "::default())"), )), (12, (("", "            .build()"), )), (12, (("", "            .expect("), ("s", "\"ablak\""), ("", ")"), )), (4, (("", "    })"), )), (0, (("", "}"), )),))

Ez a legjobb befektetés az egész programban. A #kod("keret") ugyanazokat a jogosítványfájlokat olvassa, amelyek a kiadott programba kerülnek. Ha valaki kitöröl belőlük egy sort, egy próba elbukik, mégpedig névvel.

#kodlap([Úgy hív, ahogyan a lap hívna: a parancs neve és egy JSON.], none, "cedula/src-tauri/src/proba.rs", false, ((0, (("c", "/// Úgy hív, ahogyan a felület hívna: név és JSON."), )), (0, (("k", "fn "), ("f", "hiv"), ("", "("), )), (4, (("", "    ablak: "), ("k", "&"), ("t", "WebviewWindow"), ("", "<MockRuntime>,"), )), (4, (("", "    parancs: "), ("k", "&"), ("t", "str"), ("", ","), )), (4, (("", "    adat: "), ("t", "Value"), ("", ","), )), (0, (("", ") -> "), ("t", "Result"), ("", "<Value, Value> {"), )), (4, (("k", "    let "), ("", "keres = InvokeRequest {"), )), (8, (("", "        cmd: "), ("t", "parancs"), ("", ".into(),"), )), (8, (("", "        callback: "), ("t", "CallbackFn"), ("", "("), ("n", "0"), ("", "),"), )), (8, (("", "        error: "), ("t", "CallbackFn"), ("", "("), ("n", "1"), ("", "),"), )), (8, (("", "        url: "), ("t", "ablak"), ("", ".url().expect("), ("s", "\"cím\""), ("", "),"), )), (8, (("", "        body: "), ("t", "InvokeBody"), ("", "::Json(adat),"), )), (8, (("", "        headers: "), ("t", "Default"), ("", "::default(),"), )), (8, (("", "        invoke_key: "), ("t", "INVOKE_KEY"), ("", ".into(),"), )), (4, (("", "    };"), )), (4, (("", "    tauri::test::get_ipc_response(ablak, keres)"), )), (8, (("", "        .map(|b| b.deserialize().expect("), ("s", "\"json\""), ("", "))"), )), (0, (("", "}"), )),))

#doboz([Miért nem hívom közvetlenül a függvényt?], [Mert akkor csak a függvényt próbálom ki. A hibák nagy része mellette van: elgépelt paraméternév, kimaradt parancs, hiányzó jog, rosszul olvasott JSON. Ez a rövid segéd mindet megfogja.])

#kodlap([A rossz hívásokat is ki kell próbálni.], [Ezek a válaszok kerültek a hetedik fejezetbe.], "cedula/src-tauri/src/proba.rs", false, ((0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "a_hibas_hivas_nem_jut_a_fuggvenyig"), ("", "() {"), )), (4, (("k", "    let "), ("", "app = app();"), )), (4, (("k", "    let "), ("", "fo = ablak(&app, "), ("s", "\"main\""), ("", ");"), )), (4, (("k", "    for "), ("", "adat "), ("k", "in "), ("", "["), )), (8, (("", "        json!({}),"), )), (8, (("", "        json!({ "), ("s", "\"vazlat\""), ("", ": { "), ("s", "\"szoveg\""), ("", ": "), ("s", "\"cím nélkül\" "), ("", "} }),"), )), (8, (("", "        json!({ "), ("s", "\"vazlat\""), ("", ": { "), ("s", "\"cim\""), ("", ": "), ("s", "\"a\""), ("", ", "), ("s", "\"admin\""), ("", ": "), ("t", "true "), ("", "} }),"), )), (8, (("", "        json!({ "), ("s", "\"vazlat\""), ("", ": { "), ("s", "\"cim\""), ("", ": "), ("n", "5 "), ("", "} }),"), )), (4, (("", "    ] {"), )), (8, (("k", "        let "), ("", "h = hiv(&fo, "), ("s", "\"cedula_letrehoz\""), ("", ", adat).expect_err("), ("s", "\"hibás\""), ("", ");"), )), (8, (("f", "        println!"), ("", "("), ("s", "\"{h}\""), ("", ");"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

== Ami visszafelé folyik

A csatornát nehéz tesztelni, mert üzenetek sorát várja valaki, aki itt nincs. A megoldás az, hogy a munka nem csatornát kér, hanem egy függvényt, amelyet meghívhat. Élesben az küldi a csatornán, a próbában egy listába gyűjti.

#kodlap([A teljes üzenetsor, sorrendben.], [A cím nélküli tétel kimarad, és ezt is elmondja.], "cedula/src-tauri/src/proba.rs", false, ((0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "a_behozas_minden_kotegrol_szol"), ("", "() {"), )), (4, (("k", "    let "), ("", "tar = Mutex::new(Tar::memoriaban().expect("), ("s", "\"tár\""), ("", "));"), )), (4, (("k", "    let mut "), ("", "szoveg = "), ("t", "String"), ("", "::from("), ("s", "\"# "), ("n", "\\n"), ("s", "nincs címe"), ("n", "\\n"), ("s", "\""), ("", ");"), )), (4, (("k", "    for "), ("", "i "), ("k", "in "), ("n", "0"), ("", ".."), ("n", "450 "), ("", "{"), )), (8, (("", "        szoveg.push_str(&"), ("f", "format!"), ("", "("), ("s", "\"# {i}. cédula"), ("n", "\\n"), ("s", "szöveg"), ("n", "\\n"), ("s", "\""), ("", "));"), )), (4, (("", "    }"), )), (4, (("k", "    let "), ("", "uzenetek = Mutex::new("), ("t", "Vec"), ("", "::new());"), )), (4, (("", "    betolt(&tar, &szoveg, |h| {"), )), (8, (("", "        uzenetek.lock().expect("), ("s", "\"zár\""), ("", ").push(h);"), )), (4, (("", "    })"), )), (4, (("", "    .expect("), ("s", "\"betölt\""), ("", ");"), )), (4, (("f", "    assert_eq!"), ("", "("), )), (8, (("", "        uzenetek.into_inner().expect("), ("s", "\"zár\""), ("", "),"), )), (8, (("", "        ["), )), (12, (("", "            Haladas::Indul { osszes: "), ("n", "451 "), ("", "},"), )), (12, (("", "            Haladas::Halad { kesz: "), ("n", "200 "), ("", "},"), )), (12, (("", "            Haladas::Halad { kesz: "), ("n", "400 "), ("", "},"), )), (12, (("", "            Haladas::Halad { kesz: "), ("n", "450 "), ("", "},"), )), (12, (("", "            Haladas::Vege { bekerult: "), ("n", "450"), ("", ", kimaradt: "), ("n", "1 "), ("", "},"), )), (8, (("", "        ]"), )), (4, (("", "    );"), )), (0, (("", "}"), )),))

== A felület

A #kod("mockIPC") elkapja a hívást, mielőtt a híd felé indulna. Így böngésző és mag nélkül is kiderül, hogy a lap a jó néven és a jó kulcsokkal hív. A tizenegyedik fejezetben ez védte a két partot egymástól. Itt van egy másik, amely a bejutott kódtól véd.

#kodlap([Ha valaki egyszer #kod("innerHTML")-re cseréli, ez a próba elbukik.], none, "cedula/src/kartya.test.ts", false, ((0, (("", "test("), ("s", "\"a cédula szövege nem válik HTML-lé\""), ("", ", () => {"), )), (2, (("k", "  const "), ("", "c = {"), )), (4, (("", "    id: "), ("t", "1"), ("", ","), )), (4, (("", "    cim: "), ("s", "\"<img src=x onerror=alert(1)>\""), ("", ","), )), (4, (("", "    szoveg: "), ("s", "\"\""), ("", ","), )), (4, (("", "    cimkek: ["), ("s", "\"egy\""), ("", ", "), ("s", "\"két\""), ("", "],"), )), (4, (("", "    modositva: "), ("t", "0"), ("", ","), )), (2, (("", "  };"), )), (2, (("k", "  const "), ("", "li = kartya(c, "), ("n", "true"), ("", ", () => "), ("n", "undefined"), ("", ");"), )), (2, (("", "  expect(li.querySelector("), ("s", "\"img\""), ("", ")).toBeNull();"), )), (2, (("", "  expect(li.querySelector("), ("s", "\"strong\""), ("", ")?.textContent).toBe(c.cim);"), )), (2, (("", "  expect(li.querySelector("), ("s", "\"small\""), ("", ")?.textContent).toContain("), ("s", "\"#egy #két\""), ("", ");"), )), (0, (("", "});"), )),))

== Egész program, valódi ablakban

A böngészők vezérlésére szabvány van, a WebDriver. Windowson és Linuxon a #kod("tauri-driver") közvetít. macOS-en az Apple nem ad vezérlőt a beágyazott webnézethez, ezért sokáig azt mondták, ott nem megy. Ma a WebdriverIO saját kiszolgálót tesz a programba egy bővítménnyel, és ezzel mindhárom rendszeren működik~#hiv(47).

#doboz([Csapda], [Ez a bővítmény a programod teljes távirányítója. Csak próbafordításba kerüljön, külön kapcsoló mögé. A kiadott programban ugyanaz lenne, mintha kulcsot hagynál a zárban.])

A Cédulának nincs ilyen próbája, mert a kézi átnézés egy kis programnál gyorsabb volt. Nagyobbnál, több emberrel már nem az: két-három útvonal elég, a legfontosabbak, nem kell minden gomb.

== Amit a zöld próbák nem mondtak el

Amikor a Cédula összes próbája zöld volt, megnéztem, ki tud-⁠e jutni belőle egy szó. Kijutott. A szabályzat tiltott mindent, amit felsoroltam, de a lap egyszerűen átnavigálhatott máshová, és a címben vihette az adatot. A tizennegyedik fejezet mondja el, mi lett belőle.

Egyik próba sem hazudott. Csak azt ellenőrizték, amire gondoltam. A gépi próba a tudott hibák visszatérését akadályozza meg. Az ismeretlent valódi programban, rossz szándékkal kell keresni, és ami kiderül, abból lesz az új próba.

== Mérés is lehet próba

#kodlap([Mellőzött próba: csak kérésre fut.], [Így a mérés is a kóddal együtt él.], "cedula/src-tauri/src/tar.rs", false, ((0, (("c", "/// Mérés, nem próba: `cargo test --release meres -- --ignored`"), )), (0, (("a", "#[test]"), )), (0, (("a", "#[ignore = "), ("s", "\"mérés\""), ("a", "]"), )), (0, (("k", "fn "), ("f", "meres"), ("", "() {"), )), (4, (("k", "    let "), ("", "mappa = std::env::temp_dir().join("), ("s", "\"cedula-meres\""), ("", ");"), )), (4, (("k", "    let "), ("", "_ = std::fs::remove_dir_all(&mappa);"), )), (4, (("k", "    let mut "), ("", "tar = Tar::megnyit(&mappa.join("), ("s", "\"a.db\""), ("", ")).expect("), ("s", "\"tár\""), ("", ");"), )), (0, ()), (4, (("k", "    let "), ("", "ezer = sokfele("), ("n", "1"), ("", ", "), ("n", "1000"), ("", ");"), )), (4, (("", "    ido("), ("s", "\"1000 egyenként\""), ("", ", || {"), )), (8, (("", "        ezer.iter().for_each(|x| "), ("t", "drop"), ("", "(tar.letrehoz(x)));"), )), (4, (("", "    });"), )), (4, (("k", "    let "), ("", "ezer = sokfele("), ("n", "1001"), ("", ", "), ("n", "1000"), ("", ");"), )), (4, (("", "    ido("), ("s", "\"1000 egy tranzakcióban\""), ("", ", || "), ("t", "drop"), ("", "(tar.sokat(&ezer)));"), )), (4, (("k", "    let "), ("", "sok = sokfele("), ("n", "2001"), ("", ", "), ("n", "98_000"), ("", ");"), )), (4, (("", "    ido("), ("s", "\"98 000 kötegenként\""), ("", ", || {"), )), (8, (("", "        sok.chunks("), ("n", "200"), ("", ").for_each(|k| "), ("t", "drop"), ("", "(tar.sokat(k)));"), )), (4, (("", "    });"), )), (4, (("k", "    for "), ("", "mit "), ("k", "in "), ("", "["), ("s", "\"\""), ("", ", "), ("s", "\"tuzo\""), ("", ", "), ("s", "\"híd kap\""), ("", ", "), ("s", "\"99999\""), ("", ", "), ("s", "\"nincsilyen\""), ("", "] {"), )), (8, (("", "        ido(&"), ("f", "format!"), ("", "("), ("s", "\"keresés: „{mit}”\""), ("", "), || {"), )), (12, (("t", "            drop"), ("", "(tar.lista(mit))"), )), (8, (("", "        });"), )), (4, (("", "    }"), )), (4, (("f", "    assert_eq!"), ("", "(tar.lista("), ("s", "\"99999\""), ("", ").expect("), ("s", "\"lista\""), ("", ").len(), "), ("n", "1"), ("", ");"), )), (4, (("t", "    drop"), ("", "(tar);"), )), (4, (("", "    std::fs::remove_dir_all(mappa).expect("), ("s", "\"takarítás\""), ("", ");"), )), (0, (("", "}"), )),))

#lepesek([Jó szokások], ([Hibához előbb próbát írj, aztán javítást. Lásd pirosan is.], [Az idő, a véletlen és a hálózat jöjjön kívülről, ne a függvény kérje le.], [Egy próba egy dolgot mondjon, a neve legyen mondat.], [Fusson minden mentésnél. Amelyik egy másodpercnél lassabb, azt senki nem futtatja.], [A jogosítványokra legyen tiltó próba is: ezt az ablak nem teheti meg.],))

#place.flush()
#biz((("29.1", [A parancsok, a jogosítványok és a hibaválaszok ablak nélkül, a valódi beállításokkal próbálhatók.]), ("29.2", [macOS-en a beágyazott webnézethez nincs gyári vezérlő, a WebdriverIO a programba tett kiszolgálóval oldja meg.]),), (("29.3", [A parancs és a kapu együttes próbája adja a legtöbbet a ráfordított percekért.]),), (("29.4", [Hogyan lehet a három motor rajzolási eltéréseit géppel, megbízhatóan észrevenni?]),))

#place.flush()
#fejezet(30, "Hibakeresés és teljesítmény", [A naplóbővítmény alapból mindent leír, a kiadott programban is. Nem a leírásból tudom, hanem a saját naplófájlomból.], c: tinta)
#kep("/03_KEPEK_RENDEREK/fotok/bogar.jpg", 112.0mm, "30.1", [A Harvard Mark II naplója, 1947. szeptember 9. A „bug” szót hibára addigra régen használták, ez volt az első, amelyik valóban bogár.])

Két folyamatod van, tehát két helyen kell keresned. A mag a terminálba ír, ahonnan a #kod("tauri dev") indult. A lap a böngésző konzoljába, amelyet jobb kattintással és a „Vizsgálat” ponttal nyitsz ki. Ha az egyikben nincs nyoma a hibának, nézd meg a másikat is, mielőtt kétségbeesel.

#tabla([Tünet és hol kezdd], ([tünet], [mi szokott lenni], [hol nézd],), (([fehér ablak], [hibás útvonal a lapban, vagy a szabályzat tilt valamit], [a lap konzolja],), ([„not allowed by ACL”], [hiányzó jog, a pontos okot csak a fejlesztői fordítás írja ki], [#kod("tauri dev"), terminál],), ([„Command … not found”], [kimaradt a listából, vagy elgépelted], [#kod("generate_", "handler!")],), ([a hívás sosem tér vissza], [áll a főszál: szinkron parancs vár párbeszédre, ablakra vagy zárra], [tedd #kod("async")-ra, nyolcadik fejezet],), ([minden hívás lassú], [a szabályzatból kimaradt az #kod("ipc:"), a híd a tartalékra váltott], [a lap konzolja, sárga sor],), ([fejlesztéskor jó, kiadva nem], [a #kod("devCsp") enged, a #kod("csp") nem, vagy más a #kod("PATH")], [#kod("tauri build --", "debug")],), ([csak Linuxon üres vagy villog], [NVIDIA-meghajtó és a WebKitGTK], [#kod("WEBKIT_", "DISABLE_", "DMABUF_", "RENDERER=", "1")],), ([csak Windowson fagy le], [ablaknyitás szinkron parancsból vagy eseménykezelőből], [tizenhatodik fejezet],),), (31.69, 57.29, 37.03,), egyben: true)

A #kod("tauri build --", "debug") a legjobban alulértékelt parancs. Ugyanazt a csomagot adja, mint a kiadás, de van benne konzol, és a kapu is megmondja, miért utasított el.

== Napló, amelyet a felhasználó elküldhet

#kodlap([Egy sor, amely nélkül a kiadott program minden belső lépést lemezre ír.], none, "cedula/src-tauri/src/lib.rs", false, ((0, (("c", "/// Szint nélkül a bővítmény kiadásban is mindent ír, nyomkövetéssel."), )), (0, (("k", "fn "), ("f", "naplo"), ("", "<R: "), ("t", "Runtime"), ("", ">() -> "), ("t", "tauri"), ("", "::plugin::TauriPlugin<R> {"), )), (4, (("", "    tauri_plugin_log::Builder::new().level(log::LevelFilter::Info).build()"), )), (0, (("", "}"), )),))

A bővítmény alapszintje a #kod("Trace"). Ez azt jelenti, hogy a kiadott programban a könyvtárak saját megjegyzései is a fájlba kerülnek, köztük olyanok, amelyekben útvonal vagy cím van. Az #kod("Info") a felhasználónak elég, a hibakereséshez pedig legyen egy kapcsoló a beállításokban.

#tabla([Mi kerüljön a naplóba], ([igen], [nem],), (([mi indult, mi állt le, mennyi idő alatt], [amit a felhasználó beírt],), ([a hiba kódja és a belső részlet], [jelszó, kulcs, munkamenet],), ([a program és a rendszer verziója], [teljes fájlnév, ha elég a kiterjesztés],), ([visszautasított hivatkozás, navigáció], [a hivatkozás tartalma],),), (63.59, 62.41,), egyben: true)

#kodlap([Ablakos programnál a pánik üzenete a semmibe megy.], [Ez a naplóba is beírja.], "cedula/src-tauri/src/lib.rs", false, ((0, (("c", "/// Ablakos programnál a pánik üzenetét senki nem látja: naplóba is írjuk."), )), (0, (("k", "fn "), ("f", "panik_a_naploba"), ("", "() {"), )), (4, (("k", "    let "), ("", "eredeti = std::panic::take_hook();"), )), (4, (("", "    std::panic::set_hook("), ("t", "Box"), ("", "::new("), ("k", "move "), ("", "|p| {"), )), (8, (("", "        log::error!("), ("s", "\"váratlan leállás: {p}\""), ("", ");"), )), (8, (("", "        eredeti(p);"), )), (4, (("", "    }));"), )), (0, (("", "}"), )),))

A kiadási profil #kod("panic = \"abort\"") sora miatt az első pánik az egész programot leállítja, szó nélkül. A felhasználó annyit lát, hogy eltűnt az ablak. Ezzel a néhány sorral legalább te megtudod, miért.

== Mennyi az elég

#tabla([Három határ, amely 1968 óta alig változott~#hiv(15)~#hiv(17)], ([idő], [hogyan éli meg], [mit tegyél],), (([0,1 másodperc], [azonnal történt], [semmit],), ([1 másodperc], [észreveszi, de a gondolat nem szakad meg], [többnyire elég, ha a gomb jelzi],), ([10 másodperc], [eddig figyel], [haladásjelző, becsült idő, mégse gomb],), ([fölötte], [mást kezd csinálni], [fusson a háttérben, és szóljon, ha kész],),), (23.11, 51.91, 50.98,), egyben: true)

A Cédula minden művelete az első sorba fér, a behozást kivéve. Oda került csatorna, haladás és kötegelés. Ez így a jó arány: a munkát oda kell tenni, ahol a felhasználó vár.

== Mérj, mielőtt gyorsítasz

#lepesek([Tisztességes mérés], ([Kiadási fordításon. A fejlesztői változat sokszorosan lassabb, és máshol lassú.], [Az első futást dobd el: ott még a lemez dolgozik.], [Mérj legalább háromszor, és a középső értéket írd fel, ne a legjobbat.], [Írd mellé a gépet, a rendszert és a dátumot.], [Egyszerre egy dolgot változtass.], [Ha a különbség kisebb, mint két futás közt a szórás, akkor nincs különbség.],))

Ebben a könyvben minden saját szám így készült, és kétszer is keresztülhúzta a várakozást. A keresőnek kellett volna lassúnak lennie, mégis a lista eleje volt az. A Taurinak kellett volna gyorsabban indulnia, mégis egyforma volt az Electronnal. Aki mérés nélkül javít, a meggyőződését javítja.

== Hova megy az idő

#tabla([Nagyságrendek a könyv gépén], ([mi], [mennyi], [hol volt róla szó],), (([üres hívás a hídon], [0,2 ms], [tizedik fejezet],), ([ritka szó keresése százezer cédulán], [0,1 ms], [tizenkilencedik],), ([gyakori szó keresése ugyanott], [50 ms], [tizenkilencedik],), ([10 MB nyersen át a hídon], [3,5 ms], [tizedik],), ([10 MB számtömbként], [140 ms], [tizedik],), ([külső program indítása és válasza], [11 ms], [huszadik],), ([a program indulása a kész lapig], [310–340 ms], [hatodik],),), (62.99, 25.56, 37.45,), egyben: true)

A sorokat érdemes egymás mellett nézni. Ha egy művelet nálad 400 ezredmásodperc, a híd ebből legfeljebb egy-kettő, hacsak nem számtömböt küldesz rajta. A többi a lapon, a lemezen vagy a saját kódodban van.

A lap oldalán a böngésző saját mérője a legjobb: a Teljesítmény fülön látszik, mennyi megy a szkriptre és mennyi az elrendezésre. A mag oldalán macOS-en az Instruments, Linuxon a #kod("perf"), Windowson a Windows Performance Analyzer mutatja meg ugyanezt.

== Memória

Ha a memória nő, és nem áll meg, négy gyanúsított van: figyelő, amelyet sosem iratkoztattál le; csatorna, amelyet a lap már nem olvas; ablak, amelyet elrejtettél, de nem zártál be; és egy lista a lapon, amely minden frissítéskor hosszabb. Az első hármat a keretrendszer nem tudja helyetted, mert nem tudja, kell-⁠e még.

A számot ne a feladatkezelő első oszlopából vedd. A webnézet külön folyamatokban él, és a közös könyvtárakat mindegyiknél újra beleszámolják. A hatodik fejezetben ezért használtam a rendszer saját, összevont mérőszámát.

#place.flush()
#biz((("30.1", [A naplóbővítmény alapszintje kiadásban is #kod("Trace").]), ("30.2", [A kiadott programban a kapu csak a tiltás tényét írja ki, az okát nem.]), ("30.3", [A #kod("panic = \"abort\"") mellett az első pánik az egész programot leállítja.]),), (("30.4", [Aki előbb mér, többnyire máshol javít, mint ahol eredetileg akart.]),), (("30.5", [Hogyan lehet a felhasználó gépén történt lassulásról tudomást szerezni úgy, hogy közben nem figyeljük meg őt?]),))

#place.flush()
#fejezet(31, "Átállás", [Az átállító parancs a „1.8” verziószámon elhasalt. „1.8.0”-ként már értette. Innen sejtettem, hogy a többit is el kell olvasnom.], c: tinta)
#kep("/03_KEPEK_RENDEREK/fotok/hazkoltoztetes.jpg", 126.0mm, "31.1", [A Belleview-Biltmore szálló 2016-⁠ban, Floridában. Egyben vitték arrébb, hidraulikus kocsikon.])

== Egyesről kettesre

A hivatalos út a #kod("tauri migrate") parancs. Készítettem hozzá egy apró, egyes változatú programot, párbeszédablakkal, fájlolvasással, tálcaikonnal és frissítővel, és megnéztem, mi lesz belőle.

#tabla([Mit intézett el, és mit hagyott rám], ([megcsinálta], [nekem kellett],), (([a beállítófájl átrendezése az új kulcsokra], [#kod("file", "Drop", "Enabled") → #kod("drag", "Drop", "Enabled"): ettől el sem indult a fordítás],), ([a JavaScript-importok átírása], [#kod("emit_all") → #kod("emit")],), ([a hiányzó bővítmények telepítése mindkét oldalon], [#kod("get_window") → #kod("get_", "webview_", "window")],), ([a régi engedélylistából jogosítvány], [a jogosítvány megnyirbálása],), ([a frissítő szigorítása, a híd beírása a szabályzatba], [a fordítóhoz illő csomagváltozatok kikeresése],),), (56.61, 69.39,), egyben: true)

Ez jó arány. A parancs sok kopogást megspórolt, és a két átnevezett függvénynél a fordító maga írta ki az új nevet. A régi kulcsnál viszont félrevezetett: azt állította, hogy túl új a parancssori eszközöm.

#doboz([A leírás is így mondja], [A parancs nem helyettesíti az útmutatót. Az útmutatót végig kell olvasni, akkor is, ha a parancs hiba nélkül lefutott~#hiv(46).])

== A jogok híztak

A régi programnak három joga volt: fájlt megnyitni egy párbeszédablakban, olvasni a Dokumentumok mappából, és átírni az ablak címét. Az átállás után hét sor lett belőle.

#kodlap([A migrated.json jogai.], [Az első és az utolsó kettő többet enged, mint a régi lista.], "", false, ((0, (("k", "\"permissions\""), ("", ": ["), )), (2, (("s", "  \"core:default\""), ("", ","), )), (2, (("s", "  \"fs:allow-read-file\""), ("", ","), )), (2, (("", "  { "), ("k", "\"identifier\""), ("", ": "), ("s", "\"fs:scope\""), ("", ", "), ("k", "\"allow\""), ("", ": ["), ("s", "\"$DOCUMENT/**\""), ("", "] },"), )), (2, (("s", "  \"core:window:allow-set-title\""), ("", ","), )), (2, (("s", "  \"dialog:allow-open\""), ("", ","), )), (2, (("s", "  \"dialog:default\""), ("", ","), )), (2, (("s", "  \"fs:default\""), )), (0, (("", "]"), )),))

A #kod("fs:default") a program saját mappáinak olvasását is megadja, a #kod("dialog:", "default") a mentés ablakát is, a #kod("core:default") pedig a menük és a tálcaikon teljes kezelését. Egyik sem végzetes. De ha azért állsz át, mert a kettes kapuja szorosabb, akkor húzd is meg. Töröld a három #kod("default") sort, és tedd vissza egyenként, amire tényleg szükség van.

#lepesek([Átállás kettesre, sorrendben], ([Ments el mindent, és ezt a munkát külön ágon végezd.], [Írd ki a teljes verziószámot a #kod("Cargo.toml") fájlban, mielőtt a parancsot futtatod.], [Futtasd, és nézd át a teljes különbséget, soronként.], [Fordítsd le. A fordító hibái a legjobb feladatlista.], [Vedd sorra a jogokat, és vágd vissza őket.], [Add hozzá az #kod("App", "Manifest::", "commands") listát, különben a saját parancsaid továbbra is nyitva vannak.], [Próbáld ki a frissítést a régi, kint lévő programból. Ezen múlik, hogy a felhasználóid átérnek-⁠e.],))

Az utolsóhoz két beállítás tartozik, és az átállító mindkettőt magától megadta. A #kod("create", "Updater", "Artifacts") értéke #kod("v1Compatible"), hogy a régi program is értse az új csomagot. A #kod("use", "Https", "Scheme") értéke #kod("true"), mert Windowson a lap címe megváltozott, és enélkül a böngésző tárolójában lévő adat elveszne.

== Electronról

#kep("/03_KEPEK_RENDEREK/fotok/hazkocsi.jpg", 126mm, "31.2", [Ház hidraulikus kocsikon, Newark, Delaware. A bútor bent marad, a csöveket le kell kötni.], vag: 66.4mm)

Itt nincs parancs, és nem is lehet, mert a két program máshogy gondolkodik. Az Electron fő folyamata JavaScript, a Tauri magja Rust. A lapod jó része átvihető, a fő folyamatot újra kell írni.

#tabla([Mi minek felel meg], ([Electron], [Tauri],), (([fő folyamat, Node], [mag, Rust],), ([renderelő], [webnézet],), ([#kod("preload.js") és #kod("contextBridge")], [a híd, készen adják],), ([#kod("ipc", "Main.", "handle")], [#kod("#[tauri::", "command]")],), ([#kod("ipc", "Renderer.", "invoke")], [#kod("invoke")],), ([#kod("web", "Contents.", "send")], [esemény vagy csatorna],), ([#kod("BrowserWindow")], [#kod("Webview", "Window", "Builder")],), ([#kod("electron-", "builder"), #kod("electron-", "updater")], [a csomagoló és az #kod("updater") bővítmény],), ([#kod("utility", "Process"), Node-segédek], [mellékelt program],), ([#kod("safeStorage")], [nincs közvetlen megfelelője, a #kod("keyring") csomag a rendszer kulcstárát éri el],),), (47.01, 78.99,), egyben: true)

#lepesek([Electronról, fájdalom nélkül], ([Számold össze a hívásokat a #kod("preload") fájlban. Ennyi parancsod lesz.], [Tedd a felületben az összes hívást egyetlen modulba, még Electron alatt.], [Cseréld ki a modul belsejét Taurira. A lap többi része nem veszi észre.], [Ami Node-ban nagy és bonyolult, azt először tedd mellékelt programba. Átírni ráérsz.], [Nézd meg a lapot a másik két motorral. Itt fogsz a legtöbbet meglepődni.], [Csak ezután kezdj méricskélni.],))

A második pont a lényeg, és akkor is megéri, ha a végén maradsz az Electronnál. Aki a hívásait egy helyen tartja, az nem a keretrendszernek írja a programját.

#doboz([Mikor ne], [Ha a program a Chromiumra épít, például bővítményeket futtat, képernyőt vesz fel, vagy egy adott motor viselkedésére számít, akkor az átállás nem csere, hanem újraírás. A hatodik fejezet döntési ábrája erről szól.])

== A felhasználó adata

Akárhonnan jössz, a felhasználót egy dolog érdekli: megvan-⁠e, amit beírt. A régi program mappája máshol van, és más formában tárolja. Az új program első indulásakor nézd meg, ott van-⁠e a régi mappa, hozd át, ami kell, és a régit hagyd békén. Ha baj lesz, onnan még vissza lehet térni.

#place.flush()
#biz((("31.1", [A #kod("tauri migrate") a beállításokat, az importokat és a bővítményeket átírja, a Rust-kód átnevezett függvényeit nem.]), ("31.2", [Az átállított jogosítvány bővebb lehet, mint a régi engedélylista volt.]), ("31.3", [Windowson a lap eredete a kettes változatban megváltozott.]),), (("31.4", [Ha a felület hívásai egyetlen modulban vannak, a keretrendszer cseréje napok kérdése, nem hónapoké.]),), (("31.5", [Mennyire lesz sima az út kettesről hármasra? Az átállító parancs ezt 2026 decemberében még nem tudja.]),))

#place.flush()
#fejezet(32, "Feladatok", [Tizenkét feladat és két feladvány megoldása. A programozós négyre próba is van, úgyhogy a megoldás nem vélemény.], c: tinta)
Olvasni könnyű, és utána az ember azt hiszi, tudja. Az alábbi kérdésekből három perc alatt kiderül. Előbb válaszolj, csak aztán lapozz, a megoldások a fejezet végén vannak.

== Fejben

#strong[1\.] Az alap beállítófájl két ablakot ír le. A #kod("tauri.", "macos.", "conf.", "json") csak egyet, átlátszó címsorral. Hány ablak nyílik macOS-en?

#strong[2\.] A Rust-parancs paramétere #kod("kep_id"). A felületen ezt írod: #kod("invoke(\"kep\", { kep_", "id: 5 })"). Mi történik?

#strong[3\.] Egy jogosítvány megengedi az „egy” ablaknak a parancsot. Egy másik megtiltja a „ketto” ablaknak ugyanazt. Ki hívhatja?

#strong[4\.] A távoli eredet mintája #kod("https://", "*.", "pelda.", "hu"). Melyik cím jut át ezek közül: #kod("https://", "app.", "pelda.", "hu"), #kod("https://", "pelda.", "hu"), #kod("http://", "app.", "pelda.", "hu"), #kod("https://", "app.", "pelda.", "hu.", "gonosz.", "hu")?

#strong[5\.] A jegyzékben 1.4.0 áll, a hozzá tartozó csomag viszont a tavalyi 1.2.0, szabályosan aláírva. Mit csinál a frissítő?

#strong[6\.] Futó program mellett a felhasználó egy másik gépre másolja a #kod("cedulak.db") fájlt. Mi lesz benne?

== Kézzel

#strong[7\.] Írj függvényt, amely eldönti, elfogadható-⁠e egy fájlnév, ha csak #kod(".txt") végűeket szeretnél, almappa és meglepetés nélkül. Gondolj a Windowsra is.

#strong[8\.] A Cédula adatbázisát megnyitja egy régebbi kiadás. Állítsd meg egy érthető mondattal, mielőtt bármit írna.

#strong[9\.] A segédprogram egyszerre több kérdést is kap, és nem sorrendben felel. Párosítsd a válaszokat a kérdésekkel. Mi legyen azzal, aki akkor vár, amikor a segéd összeomlik?

#strong[10\.] Engedd ki a frissítést a gépek tizedének. Ugyanaz a gép mindig ugyanazt a választ kapja, de ne mindig ugyanazok a gépek kezdjék.

#strong[11\.] Írj próbát, amely megbukik, ha valaki kitörli a parancsok listáját a #kod("build.rs") fájlból.

#strong[12\.] Mérd meg a saját programodat: a csomag mérete, az indulás ideje a kész lapig, a memória egy perc múlva. Írd fel a dátummal, és ismételd meg minden kiadásnál.

== Hosszabbat szeretnél

#tabla([Négy program, amelyből sokat lehet tanulni], ([program], [mit gyakorolsz], [hol a csapda],), (([mappafigyelő, amely szól, ha új fájl jön], [háttérszál, értesítés, tálcaikon], [egy másolás tíz eseményt ad],), ([vágólap-előzmény], [globális gyorsbillentyű, adatbázis], [a jelszókezelő is a vágólapra ír],), ([képméretező mappákra], [csatorna, haladás, mégse gomb], [az eredetit ne írd felül],), ([közös bevásárlólista két gépre], [hálózat a magból, ütközések, kulcstár], [mindkettő szerkesztette, amíg nem volt net],),), (42.27, 39.96, 43.78,), egyben: true)

== Megoldások, fejben

#strong[1\.] Egy. A tömb egészben cserélődik, az alap mindkét ablaka eltűnik. Ötödik fejezet.

#strong[2\.] Hibát kapsz, hogy hiányzik a #kod("kepId"). A híd a Rust neveit átírja, és a felületen már csak az átírt nevet ismeri. Hetedik fejezet.

#strong[3\.] Senki. A tiltás nem nézi, melyik ablakhoz írtad. Tizenharmadik fejezet, próbával.

#strong[4\.] Csak az első. A csillaghoz aldomain kell, a sima #kod("http") más eredet, az utolsó pedig a gonosz.hu címe, csak ügyesen van elnevezve.

#strong[5\.] Alapbeállítással feltelepíti, ha az aláírásban nincs verzió. A #kod("require", "Signed", "Version") mellett elutasítja. Huszonötödik fejezet.

#strong[6\.] Lehet, hogy semmi. Az én próbámban ötszáz sorból nulla ment át. Tizenkilencedik fejezet.

== Megoldások, kézzel

#kodlap([A hetedik.], [Nem a rosszat tiltja, hanem a jót sorolja fel. A lista rövid, és át is lehet olvasni.], "feladatok/src/lib.rs", false, ((0, (("c", "/// Szűk készlet, és a Windows foglalt nevei kizárva."), )), (0, (("k", "pub fn "), ("f", "jo_fajlnev"), ("", "(nev: "), ("k", "&"), ("t", "str"), ("", ") -> "), ("t", "bool "), ("", "{"), )), (4, (("k", "    let "), ("t", "Some"), ("", "(to) = nev.strip_suffix("), ("s", "\".txt\""), ("", ") "), ("k", "else "), ("", "{"), )), (8, (("k", "        return "), ("n", "false"), ("", ";"), )), (4, (("", "    };"), )), (4, (("k", "    let "), ("", "jo = |c: "), ("t", "char"), ("", "| {"), )), (8, (("", "        c.is_ascii_lowercase() || c.is_ascii_digit() || "), ("s", "\"-_\""), ("", ".contains(c)"), )), (4, (("", "    };"), )), (4, (("k", "    let "), ("", "kapu ="), )), (8, (("", "        to.len() == "), ("n", "4 "), ("", "&& (to.starts_with("), ("s", "\"com\""), ("", ") || to.starts_with("), ("s", "\"lpt\""), ("", "));"), )), (4, (("k", "    let "), ("", "foglalt = kapu || ["), ("s", "\"con\""), ("", ", "), ("s", "\"prn\""), ("", ", "), ("s", "\"aux\""), ("", ", "), ("s", "\"nul\""), ("", "].contains(&to);"), )), (4, (("", "    ("), ("n", "1"), ("", "..="), ("n", "60"), ("", ").contains(&to.len()) && to.chars().all(jo) && !foglalt"), )), (0, (("", "}"), )),))

A Windowson a #kod("con"), az #kod("aux") és társaik eszköznevek, kiterjesztéssel is. Aki egy ilyen nevű fájlba ír, az nem fájlba ír. A próba tizenhárom rossz névvel kínálja meg a függvényt, köztük a #kod("../titok.txt") nevűvel.

#kodlap([A nyolcadik.], [Egy összehasonlítás és egy mondat, amelyből a felhasználó tudja, mit tegyen.], "feladatok/src/lib.rs", false, ((0, (("c", "/// Ha az adatbázis újabb, mint a program, nem nyúlunk hozzá."), )), (0, (("k", "pub fn "), ("f", "lepcso"), ("", "(db: "), ("k", "&"), ("t", "Connection"), ("", ", ismert: "), ("t", "u32"), ("", ") -> "), ("t", "Result"), ("", "<"), ("t", "u32"), ("", ", "), ("t", "String"), ("", "> {"), )), (4, (("k", "    let "), ("", "hol: "), ("t", "u32 "), ("", "= db"), )), (8, (("", "        .pragma_query_value("), ("t", "None"), ("", ", "), ("s", "\"user_version\""), ("", ", |s| s.get("), ("n", "0"), ("", "))"), )), (8, (("", "        .map_err(|h| h.to_string())?;"), )), (4, (("k", "    if "), ("", "hol > ismert {"), )), (8, (("k", "        return "), ("t", "Err"), ("", "("), ("f", "format!"), ("", "("), )), (12, (("s", "            \"Ezt az adatbázist a program újabb változata készítette \\"), )), (13, (("s", "             ({hol}. lépcső, ez a változat {ismert}-ig ismeri). \\"), )), (13, (("s", "             Frissítsd a programot.\""), )), (8, (("", "        ));"), )), (4, (("", "    }"), )), (4, (("t", "    Ok"), ("", "(hol)"), )), (0, (("", "}"), )),))

#kodlap([A kilencedik.], [Ha a segéd kilép, a küldő felek eldobódnak, és minden várakozó azonnal hibát kap.], "feladatok/src/lib.rs", false, ((0, (("c", "/// A segéd nem biztos, hogy sorrendben felel: a sorszám párosít."), )), (0, (("a", "#[derive(Default)]"), )), (0, (("k", "pub struct "), ("t", "Varolista "), ("", "{"), )), (4, (("", "    kovetkezo: "), ("t", "u64"), ("", ","), )), (4, (("", "    varok: "), ("t", "HashMap"), ("", "<"), ("t", "u64"), ("", ", Sender<"), ("t", "String"), ("", ">>,"), )), (0, (("", "}"), )), (0, ()), (0, (("k", "impl "), ("", "Varolista {"), )), (4, (("c", "    /// Új kérdés: a sorszám a kérdés mellé megy, a másik fele vár."), )), (4, (("k", "    pub fn "), ("f", "kerdes"), ("", "(&"), ("k", "mut "), ("t", "self"), ("", ") -> ("), ("t", "u64"), ("", ", Receiver<"), ("t", "String"), ("", ">) {"), )), (8, (("t", "        self"), ("", ".kovetkezo += "), ("n", "1"), ("", ";"), )), (8, (("k", "        let "), ("", "(ad, vesz) = channel();"), )), (8, (("t", "        self"), ("", ".varok.insert("), ("t", "self"), ("", ".kovetkezo, ad);"), )), (8, (("", "        ("), ("t", "self"), ("", ".kovetkezo, vesz)"), )), (4, (("", "    }"), )), (0, ()), (4, (("c", "    /// Válasz jött. Ismeretlen vagy lejárt sorszámra `false`."), )), (4, (("k", "    pub fn "), ("f", "valasz"), ("", "(&"), ("k", "mut "), ("t", "self"), ("", ", sorszam: "), ("t", "u64"), ("", ", szoveg: "), ("t", "String"), ("", ") -> "), ("t", "bool "), ("", "{"), )), (8, (("t", "        self"), ("", ".varok"), )), (12, (("", "            .remove(&sorszam)"), )), (12, (("", "            .is_some_and(|ad| ad.send(szoveg).is_ok())"), )), (4, (("", "    }"), )), (0, ()), (4, (("c", "    /// A segéd kilépett: mindenki, aki vár, hibát kap."), )), (4, (("k", "    pub fn "), ("f", "vege"), ("", "(&"), ("k", "mut "), ("t", "self"), ("", ") {"), )), (8, (("t", "        self"), ("", ".varok.clear();"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

A megoldás lényege a #kod("vege") függvény. A sorszámozás mindenkinek eszébe jut. Az, hogy mi lesz a félbemaradt kérdésekkel, többnyire csak az első éles összeomláskor.

#kodlap([A tizedik.], [A gép és a verzió együtt adja a számot, ezért kiadásonként mások az elsők.], "feladatok/src/lib.rs", false, ((0, (("c", "/// Melyik gép kapja meg az első körben? Egy gép mindig ugyanazt a"), )), (0, (("c", "/// választ kapja, de minden kiadásnál más gépek kezdenek."), )), (0, (("k", "pub fn "), ("f", "elso_korben"), ("", "(gep: "), ("k", "&"), ("t", "str"), ("", ", verzio: "), ("k", "&"), ("t", "str"), ("", ", szazalek: "), ("t", "u64"), ("", ") -> "), ("t", "bool "), ("", "{"), )), (4, (("k", "    let "), ("", "kivonat = gep"), )), (8, (("", "        .bytes()"), )), (8, (("", "        .chain(verzio.bytes())"), )), (8, (("", "        .fold("), ("n", "0xcbf2_9ce4_8422_2325_"), ("k", "u64"), ("", ", |h, b| {"), )), (12, (("", "            (h ^ "), ("t", "u64"), ("", "::from(b)).wrapping_mul("), ("n", "0x0100_0000_01b3"), ("", ")"), )), (8, (("", "        });"), )), (4, (("", "    kivonat % "), ("n", "100 "), ("", "< szazalek"), )), (0, (("", "}"), )),))

#kodlap([Tízezer kitalált gép, tíz százalékra állítva, három kiadásnál.], none, "", true, ((0, (("", "1.1.0: 1007"), )), (0, (("", "1.2.0: 992"), )), (0, (("", "2.0.0: 982"), )),))

A tizenegyedikre a tizenharmadik fejezet próbája a válasz, az egész programra pedig az E függeléké. Jogosítvány nélküli ablakból hívja a parancsot, és hibát vár. Lista nélkül a hívás átmenne, tehát a próba elbukna.

A tizenkettedikre nincs megoldás, csak szám. De ha a harmadik kiadásnál a program tíz megabájttal nagyobb, legalább tudni fogod, melyik héten történt.

== A két feladvány

A fejezetek élén álló kapuban hat ablak van. A világító ablak egy, a sötét nulla. Balról jobbra harminckettőt, tizenhatot, nyolcat, négyet, kettőt és egyet érnek, és együtt a fejezet számát adják. Lapozz vissza ennek a fejezetnek az elejére: csak a bal szélső ég. A borítón a kettes látszik, mert ez a kettes Tauri könyve.

A csillagtérképről a #emph[théta Tauri] neve hiányzik. A csillag ott van a Hyadokban, két ponttal, közvetlenül egymás mellett. A keretrendszer emblémáját róla mintázták. A kszí és az omikron betű is hiányzik, de az a két csillag már a térkép jobb szélén túl van.

#place.flush()
#fejezet(33, "Húsz tévhit", [Cikkekben és fórumokon keringenek. Tizenkettőt kipróbáltam vagy megmértem, a többihez a forráskód és a leírás kellett.], c: tinta)
#tevhit(1, [Egy Tauri-program 600 kilobájt.], [A hivatalos leírásban is ez áll, egy 2019-⁠es táblázat nyomán. A könyv gépén az üres sablon 4,03 megabájt, a legkisebb beállítással 2,44. Így is hatvanad része az Electronénak, nem kell szépíteni.])

#tevhit(2, [Gyorsabban indul, mint az Electron.], [Ezen a gépen, ugyanazzal az üres lappal egyforma volt: 309–337 ezredmásodperc az egyik, 307–427 a másik. Lassabb lemezen, hidegen lehet különbség, azt nem mértem.])

#tevhit(3, [Hatvanszor kisebb, tehát hatvanszor kevesebb memóriát kér.], [A lemezen igen, a memóriában nem: 61–64 megabájt a 88 ellen. A webmotor ugyanannyit eszik, akárki hozta.])

#tevhit(4, [Rustban van, tehát biztonságos.], [A Rust a memóriahibák nagy részét zárja ki. A Tauri eddigi biztonsági közleményei közt egy sem memóriahiba: rosszul illesztett minta, elnézett cím, kitalálható sorszám. Ezt semmilyen nyelv nem veszi észre helyetted.])

#tevhit(5, [A saját parancsaimat védi a jogosítvány.], [Alapból nem. Amíg az #kod("App", "Manifest::", "commands") listában fel nem sorolod őket, minden helyi ablak mindegyiket hívhatja. Az általam átnézett harminckét kettes programból kettőben volt meg ez a lista.])

#tevhit(6, [A #kod("deny") arra az ablakra vonatkozik, ahová írtam.], [Mindegyikre. A tiltás csak a parancsot és az eredetet nézi, az ablakot nem. Próba bizonyítja a tizenharmadik fejezetben.])

#tevhit(7, [Ha szigorú a szabályzat, semmi nem szivároghat ki.], [A lap átnavigálhat egy idegen címre, és a címben vihet adatot. A szabályzat ezt nem állítja meg, egy rövid #kod("on_navigation") kezelő igen.])

#tevhit(8, [Egy ablaknak címzett eseményt a másik nem hall.], [Az általános #kod("listen") mindent hall, a másnak címzettet is. A célzás kényelem, nem titoktartás.])

#tevhit(9, [A híd lassú, ezért nagy adatnál nem jó a Tauri.], [Tíz megabájt nyersen 3,5 ezredmásodperc. Számtömbként 140. Nem a híd lassú, hanem a JSON, amelyet számokból építettél.])

#tevhit(10, [Az #kod("async") parancsból akárhány futhat egyszerre.], [Ha a parancs várakozás helyett dolgozik vagy alszik, annyi fut, ahány szál van. Nyolc magon nyolc hívás 210 ezredmásodperc volt, a kilencedik miatt 414.])

#tevhit(11, [macOS-en az ablak bezárása nem zárja be a programot.], [A Taurinál de, az utolsó ablaknál. Ha nem ezt akarod, a #kod("Close", "Requested") eseménynél el kell rejtened az ablakot, és gondoskodnod kell arról, hogy a Dock-ikon előhozza.])

#tevhit(12, [Ami a saját gépemen működik, az működik a másik kettőn is.], [Három motor van, három kiadási renddel. A WebKit alatt nincs fájlválasztó API és nincs WebUSB, Linuxon a motor a rendszer csomagjaival együtt öregszik.])

#tevhit(13, [A #kod("localhost") kiszolgáló biztonságos, hiszen ki se megy a gépről.], [Bármelyik másik program és a böngésző bármelyik lapja beszélhet vele. A leírás is külön figyelmeztet a #kod("localhost") bővítménynél.])

#tevhit(14, [Az aláírt program megbízható.], [Az aláírás azt mondja meg, kié. Hogy jó-⁠e, arról semmit. Tisztességes névvel is lehet rossz programot írni.])

#tevhit(15, [Az aláírt frissítés már biztonságos.], [Egy régi, szabályosan aláírt csomag nagyobb verziószám alatt átment a frissítőn. A #kod("require", "Signed", "Version") zárja be ezt a rést.])

#tevhit(16, [A CORS-t a Taurinál ki lehet kapcsolni.], [Nem, és nem is kell. A CORS a böngészőé. Ha a kérést a mag küldi, ott a szabály nem létezik, és a kulcsod sem kerül a lapra.])

#tevhit(17, [Az SQLite-adatbázis egy fájl, tehát elég lemásolni.], [Futás közben három fájl. Az én próbámban a másolatban nulla sor volt az ötszázból. A #kod("VACUUM INTO") parancs ad jó mentést.])

#tevhit(18, [Előbb meg kell tanulni a Rustot.], [A mag nagy része egyszerű függvény, és a bővítmények mellett sokáig alig kell hozzányúlni. Viszont amit kiadsz, azt értened kell, különben a kapud mögött egy ismeretlen szoba van.])

#tevhit(19, [A telefonos változat ajándék.], [A mag és a lap igen. A harminc hivatalos bővítményből viszont kilenc csak asztalon él, és a menüd, a tálcád, a frissítőd, a mellékelt programod mind ottmarad.])

#tevhit(20, [A Tauri minden Electron-program helyére való.], [Ha egyforma rajzolás kell mindenhol, ha a program a Chromium képességeire épül, vagy a csapatban senki nem akar Rustot látni, az Electron a jobb választás. Ez nem vereség, hanem döntés.])

#place.flush()
#fejezet(34, "Ami nyitva maradt", [A hármas Tauri első alfája 2026. szeptember 13-⁠án jelent meg. Hozhat magával saját böngészőt: azt, amitől az egész elindult.], c: tinta)
#kepalvo("/03_KEPEK_RENDEREK/fotok/vilagito.jpg", 78.0mm, "34.1", [A gibraltári Európa-fok világítótornya. Azt mutatja meg, hol a szikla. Hogy merre menj, azt nem.])

Egy könyv végén illik összefoglalni. Én inkább azt írom le, amit nem tudok, mert ezek a kérdések tartják ébren a következő kiadást.

== A hármas változat

A nagy újdonság az, hogy a webnézet cserélhető. Az egyik futtató a rendszer böngészője marad, ahogy eddig. A másik a CEF, egy mellékelt Chromium~#hiv(54).

#tabla([Mit adsz és mit kapsz, ha a mellékelt Chromiumot választod], ([kapsz], [adsz érte],), (([egyforma rajzolást mindenhol], [több száz megabájtot a csomagban],), ([a Chromium saját homokozóját], [Windowson ezt sem, ott most homokozó nélkül fut],), ([a DevTools Protocolt, tehát rendes gépi tesztelést], [egy gigabájt letöltést az első fordításkor],), ([a motor változatát te döntöd el], [a motor frissítését is te végzed],),), (64.40, 61.60,), egyben: true)

Ismerős? Ez az Electron alkuja, Rust-maggal. Nem visszalépés: van, akinek pont ez kell. De az első fejezet nyitánya, a 266 és a 4,2 megabájt, ezután a választásodtól függ, nem a keretrendszertől.

A hármasra most ne építs terméket. A csapat is ezt írja: éles program maradjon a kettesen. A kettes bővítmények a hármason nem működnek, és az átállító parancs sem ismeri még.

#tabla([Amit ma tehetsz, hogy könnyű legyen az átállás], ([teendő], [miért segít],), (([a felület hívásai egy modulban], [a híd neve változhat],), ([a parancsok általános #kod("Runtime") típussal, mint a Cédulában], [a #kod("tauri::Wry") név eltűnik],), ([kevés, karbantartott bővítmény], [mindet cserélni kell],), ([sok próba a parancsokra és a jogokra], [a kapu szabályai ugyanazok maradnak, de ezt neked kell látnod],),), (61.06, 64.94,), egyben: true)

== A harmadik motor

A Servo, a Rustban írt böngészőmotor sokáig úgy tűnt, mint a természetes társ. A csapat 2025 márciusában be is mutatott egy kísérletet, a Verso nevűt~#hiv(66). A hármasnak végül nem lett része. A Verso tárát 2025 őszén lezárták, és a fejlesztők odaírták, miért: kevés volt az ember és a pénz, hogy lépést tartsanak a Servo változásaival~#hiv(78). Hogy lesz-⁠e valaha olyan motor, amely kicsi, mindenhol egyforma, és nem egyetlen nagy cégé, az továbbra is a legérdekesebb kérdés ezen a területen.

== Amit a könyvben nem tudtam kipróbálni

#tabla([Őszinte lista], ([mi], [mire támaszkodtam helyette],), (([Windows, a teljes program], [a forráskód és a leírás, a telepítő szövegeinél próbafordítás],), ([Linux, a teljes program], [a forráskód és a leírás],), ([Android és iOS], [a leírás],), ([hitelesítés az Apple-nél], [a leírás],), ([a kiadó munkafolyamat a GitHub gépein], [szabályellenőrző, és a lépések helyben],), ([száznál több felhasználó egy frissítésen], [semmi],),), (53.50, 72.50,), egyben: true)

Ha ezek közül valamelyiken dolgozol, és mást látsz, mint ami itt áll, neked van igazad. A mérés erősebb a könyvnél.

== Öt kérdés, amelyre nem találtam választ

#emph[Miért nincs aláírva a jegyzék?] A csomag alá van írva, a hozzá vezető papír nem. A verziót ma már lehet védeni, de a visszatartott frissítést nem lehet észrevenni. A csomagkezelőknél erre csaknem húsz éve van leírt megoldás~#hiv(6).

#emph[Miért nyitva az alap?] A bővítmények parancsai zárva születnek, a sajátjaid nyitva. A leírás egy mondatban közli, a sablon nem szól róla, és a hármas alfája sem változtat rajta. Egy figyelmeztetés a fordításkor már sokat segítene.

#emph[Ki fizeti?] A Tauri alapítvány alatt él, adományokból és egy partnercégből. A kettes változat biztonsági átvizsgálását uniós kutatási pénz fedezte, egy holland alapítványon keresztül~#hiv(70). Amíg te ezt olvasod, valaki ingyen javít egy hibát, amelyre a terméked épül. Ha pénzt keresel vele, adj vissza belőle.

#emph[Meddig lesz a böngésző közös ügy?] A Tauri azért kicsi, mert a motort más adja és más frissíti. Ha egy gyártó egyszer úgy dönt, hogy a beágyazott webnézet kevesebbet tud, vagy pénzbe kerül, akkor ez az alap megmozdul.

#emph[Hol a határ a kényelem és a kapu között?] A jogosítvány szép ötlet, és a felmérésben a programok több mint felében #kod("null") volt a szabályzat. Az emberek nem lusták: a jó beállítás nehezebb, mint a rossz. Az a keretrendszer nyer, amelyik ezt megfordítja.

== Végül

#kep("/02_ILLUSZTRACIOK/hid_zar.svg", 126.0mm, "34.2", [A két sziget, a híd és a kapu. Aki idáig eljutott, az tudja, mi történik, ha valaki kopog.])

A felület üveg: szép, látszik rajta minden, és eltörhet. A mag vas: erős, de rozsdásodik, ha nem törődnek vele. A kettő között híd van, a hídon kapu, és a kapuban te állsz. A keretrendszer kulcsot ad a kezedbe, nem őrt.

#place.flush()
#biz((("34.1", [A Tauri 3 alfa állapotú, és mellékelt Chromiummal is működhet.]), ("34.2", [A kettes bővítmények a hármason nem jegyezhetők be.]), ("34.3", [Éles programhoz a csapat 2026 végén is a kettest ajánlja.]),), (("34.4", [A következő évek legtöbb Tauri-programja a rendszer böngészőjén marad, mert a méret a fő érv mellette.]),), (("34.5", [Az öt kérdés, amelyet ez a fejezet feltett.]),))

#place.flush()
#set text(size: 10pt)
#set par(first-line-indent: 0mm, spacing: 0.8em)
#nagycim("Időrend", [Huszonhét év három táblában. A Tauri kiadásainak napja a csomagtárból való, a többi az eredeti közleményekből.], jel: "A", ide: "fug-A")
#tabla([Előzmények], ([mikor], [mi történt],), (([1999], [az Internet Explorer 5 elindítja a HTA-fájlokat: kívül HTML, belül egy program jogai~#hiv(13)],), ([2008], [megszületik a PhoneGap: a telefon böngészője, híddal a kamerához és a névjegyekhez~#hiv(1)],), ([2011], [a PhoneGap az Adobe-é lesz, a kódja Apache Cordova néven él tovább~#hiv(1)],), ([2011], [elindul a node-webkit, később már egész böngészőt csomagol a program mellé~#hiv(81)],), ([2013], [Atom Shell, a GitHub szövegszerkesztőjéhez~#hiv(10)],), ([2015], [az Atom Shell új neve Electron~#hiv(10)],), ([2020\. október 19.], [a Microsoft kiadja a WebView2-⁠t~#hiv(12)],),), (33.74, 92.33,), egyben: true)

#kell(52mm)
#tabla([A Tauri], ([mikor], [mi történt],), (([2019\. július 13.], [a tár első bemutatkozó lapja, még Proton néven~#hiv(73)],), ([2019\. augusztus 14.], [a tárban Taurira írják át a nevet, a miértje szeptemberben jön~#hiv(75)],), ([2019\. november 27.], [0\.1.0, az első csomag~#hiv(9)],), ([2021\. február 25.], [a beépített kiszolgáló helyére saját protokoll kerül~#hiv(72)],), ([2021\. május 11.], [az 1.0 első bétája~#hiv(9)],), ([2021\. július 16.], [a projekt a Commons Conservancy alá kerül~#hiv(71)],), ([2022\. június 16.], [1\.0.0~#hiv(9)],), ([2022\. december 9.], [a 2.0 első alfája~#hiv(9)],), ([2023\. november 13.], [a CrabNebula a fejlesztés hivatalos partnere],), ([2024\. február 3.], [a 2.0 első bétája~#hiv(9)],), ([2024\. augusztus 2.], [a 2.0 első jelöltje~#hiv(9)],), ([2024\. október 2.], [2\.0.0, már telefonra is~#hiv(70)],), ([2025\. március 17.], [kísérlet a Verso motorral~#hiv(66)],), ([2026\. szeptember 13.], [a 3.0 első alfája~#hiv(9)],), ([2026\. szeptember 26.], [2\.12, a Windows 7 támogatása véget ér~#hiv(64)],), ([2026\. december 12.], [2\.13.1, a könyv ezzel készült~#hiv(9)],),), (38.90, 87.12,))

#tabla([Ami a Tauri körül változott], ([mikor], [mi történt],), (([2023\. június 1.], [a kódaláíró kulcsnak hardveres tárban kell lennie],), ([2024\. április 9.], [kiderül, hogy a #kod(".bat") fájlok paramétereit több nyelv rosszul védi~#hiv(67)],), ([2024\. szeptember 16.], [macOS 15: a hitelesítetlen program indításához a Beállításokba kell menni~#hiv(2)],), ([2025\. március 12–15.], [a #kod("tj-", "actions/", "changed-", "files") átirányított címkéi titkokat szivárogtatnak~#hiv(7)],), ([2026\. március 1.], [a kódaláíró tanúsítvány legfeljebb 460 napra szól~#hiv(5)],),), (38.90, 87.20,), egyben: true)

#tabla([A tizenegy biztonsági közlemény, pontszámmal, ahol kapott], ([mikor], [súly], [mi volt a hiba], [azonosító],), (([2022\. szeptember 15.], [alacsony], [a könyvtárlistázás szimbolikus hivatkozáson át kilépett a hatókörből], [#kod("GHSA-", "28m8-", "9j7v-", "x499")],), ([2022\. november 8.], [alacsony], [a fájlhatókör részben megkerülhető volt], [#kod("GHSA-", "q9wv-", "22m9-", "vhqh")],), ([2022\. december 22.], [6,8], [a csillag átment a mappahatáron~#hiv(62)], [#kod("GHSA-", "6mv3-", "wm7j-", "h4w5")],), ([2023\. május 3.], [4,8], [átirányítás után az idegen lap megkapta a hidat~#hiv(59)], [#kod("GHSA-", "4wm2-", "cwcf-", "wwvp")],), ([2023\. június 21.], [4,8], [a ponttal kezdődő fájlok újra átjutottak~#hiv(61)], [#kod("GHSA-", "wmff-", "grcw-", "jcfm")],), ([2023\. október 19.], [alacsony], [az ajánlott Vite-beállítás a lapba írta az aláírókulcsot~#hiv(63)], [#kod("GHSA-", "2rcp-", "jvr4-", "r259")],), ([2024\. május 23.], [közepes], [a beágyazott lap a gazdája jogaival hívott~#hiv(55)], [#kod("GHSA-", "57fm-", "592m-", "34r7")],), ([2025\. április 2.], [magas], [a #kod("shell") bővítmény bármit megnyitott~#hiv(57)], [#kod("GHSA-", "c9pr-", "q8gx-", "3mgp")],), ([2026\. május 6.], [közepes], [a #kod("http://", "app.", "evil.", "com") helyi címnek látszott~#hiv(60)], [#kod("GHSA-", "7gmj-", "67g7-", "phm9")],), ([2026\. augusztus 31.], [alacsony], [az #kod("fs") alaptiltása egy mappában nem élt~#hiv(56)], [#kod("GHSA-", "9g54-", "6x48-", "9vpw")],), ([2026\. szeptember 26.], [7,6], [a csatorna sorszámát ki lehetett találni~#hiv(58)], [#kod("GHSA-", "w28w-", "mhc8-", "qvjv")],),), (38.90, 18.26, 48.66, 21.59,), egyben: true)

#nagycim("Fogalomtár", [A könyv szavai, az angol eredetivel. A leírásban és a hibaüzenetben az angolt fogod látni.], jel: "B", ide: "fug-B")
#tabla([A felépítés], ([magyarul], [angolul], [mit jelent],), (([mag], [core process], [a Rust-program, minden joggal, amije a felhasználónak van],), ([webnézet], [webview], [a rendszer ablakba ágyazott böngészőmotorja],), ([felület, lap], [frontend], [a HTML, CSS és JavaScript, amelyet a webnézet mutat],), ([híd], [IPC], [üzenetváltás a felület és a mag között],), ([futtató], [runtime], [a réteg, amely a webnézetet kezeli; a hármasban cserélhető],), ([WRY, TAO], [WRY, TAO], [a csapat saját könyvtárai: webnézet és ablak],), ([crate], [crate], [a Rust csomagja, a #kod("Cargo.toml") sorolja fel],), ([bővítmény], [plugin], [külön csomagban érkező parancsok és életciklus],),), (24.66, 24.66, 76.68,), egyben: true)

#tabla([A híd], ([magyarul], [angolul], [mit jelent],), (([parancs], [command], [a felületről név szerint hívható Rust-függvény],), ([hívás], [invoke], [egy parancs elindítása a felületről],), ([esemény], [event], [üzenet mindenkinek, aki figyel, név szerint],), ([csatorna], [channel], [sorszámozott üzenetek annak, aki a parancsot hívta],), ([állapot], [managed state], [a mag közös adata, típus szerint elérhető],), ([hívókulcs], [invoke key], [a lap indulásakor kapott titok, nélküle nincs hívás],), ([nyers válasz], [raw response], [bájtok JSON nélkül, #kod("ArrayBuffer") a lapon],), ([saját protokoll], [custom protocol], [#kod("tauri://"), #kod("ipc://"), #kod("asset://"): a program szolgálja ki, nem a hálózat],),), (25.85, 25.85, 74.30,), egyben: true)

#tabla([A kapu], ([magyarul], [angolul], [mit jelent],), (([kapu, jogosultsági rendszer], [ACL, runtime authority], [a mag része, amely minden hívásnál dönt],), ([engedély], [permission], [egy vagy több parancs megnyitása vagy tiltása],), ([engedélykészlet], [permission set], [több engedély közös néven],), ([hatókör], [scope], [az engedély határa: mappa, cím, név],), ([jogosítvány], [capability], [melyik ablak melyik engedélyeket kapja],), ([címke], [label], [az ablak neve a kódban, a jogosítvány erre szól],), ([eredet], [origin], [a lap címének eleje: protokoll, gépnév, kapu],), ([tartalombiztonsági szabályzat], [Content Security Policy], [honnan tölthet és kivel beszélhet a lap],), ([elkülönítés], [isolation pattern], [titkosító, ellenőrző lap a felület és a híd között],),), (37.88, 32.06, 56.07,), egyben: true)

#tabla([A kikötő], ([magyarul], [angolul], [mit jelent],), (([csomag, csomagoló], [bundle, bundler], [a telepíthető végtermék, és ami készíti],), ([célhármas], [target triple], [a célgép neve: processzor, gyártó, rendszer],), ([kiadási és fejlesztői fordítás], [release, debug build], [az egyik gyors és kicsi, a másik beszédes],), ([mellékelt program, oldalkocsi], [sidecar], [a csomagban utazó másik program],), ([erőforrás], [resource], [a csomagban utazó egyéb fájl],), ([hitelesítés], [notarization], [az Apple gépi átnézése, igazolással],), ([frissítő], [updater], [letölti, ellenőrzi és telepíti az új változatot],), ([jegyzék], [update manifest], [a frissítő által olvasott JSON: verzió, cím, aláírás],), ([saját hivatkozás], [deep link], [a programot megnyitó cím, például #kod("cedula://")],), ([tálca, tálcaikon], [system tray], [az ikon az óra mellett],),), (38.98, 29.11, 57.92,), egyben: true)

#tabla([A Rust, amennyi a könyvhöz kell], ([szó], [mit jelent],), (([#kod("Result"), #kod("Ok"), #kod("Err")], [eredmény: vagy érték, vagy hiba],), ([#kod("Option"), #kod("Some"), #kod("None")], [van érték, vagy nincs],), ([#kod("?")], [ha hiba, azonnal visszatér vele],), ([#kod("Mutex"), #kod("RwLock")], [zár: egyszerre egy szál, illetve sok olvasó vagy egy író],), ([#kod("async"), #kod("await")], [a függvény várakozás közben átadja a szálat],), ([#kod("trait")], [képesség, amelyet egy típus megvalósít],), ([#kod("#[…]")], [jelölés: a fordító vagy egy makró olvassa],), ([#kod("unwrap"), #kod("expect")], [érték kivétele; ha hiba van, összeomlás],), ([#kod("feature")], [fordítási kapcsoló egy csomagban],),), (38.60, 87.40,), egyben: true)

#nagycim("Parancsok és kapcsolók", [A 2.13-⁠as parancssori eszközből, ahogy ezen a gépen a súgója kiírja. Csak az áll itt, amit a könyv is használ, vagy amit érdemes ismerni.], jel: "C", ide: "fug-C")
#kell(52mm)
#tabla([A tauri parancs], ([parancs], [mire való],), (([#kod("tauri init")], [Tauri-rész egy meglévő webes projektbe],), ([#kod("tauri dev")], [fejlesztői futtatás, figyeli a fájlokat],), ([#kod("tauri build")], [kiadási fordítás és csomagolás],), ([#kod("tauri build --", "debug")], [ugyanaz a csomag, konzollal és részletes hibákkal],), ([#kod("tauri build --", "no-", "bundle")], [csak a futtatható fájl],), ([#kod("tauri bundle --", "bundles app,dmg")], [csomagolás a már kész fájlból],), ([#kod("tauri add <név>")], [bővítmény felvétele mindkét oldalon, alapjogokkal],), ([#kod("tauri remove <név>")], [a bővítmény kivétele],), ([#kod("tauri permission ls")], [az összes adható engedély, bővítményenként],), ([#kod("tauri permission add <név>")], [engedély hozzáadása egy jogosítványhoz],), ([#kod("tauri capability new")], [új jogosítványfájl],), ([#kod("tauri icon kep.", "png")], [ikonok minden rendszerre egyetlen négyzetes képből],), ([#kod("tauri signer generate")], [kulcspár a frissítőhöz],), ([#kod("tauri signer sign <fájl>")], [csomag aláírása kézzel; #kod("--app-version") nélkül nincs benne a verzió],), ([#kod("tauri migrate")], [átállás egyesről kettesre],), ([#kod("tauri info")], [a gép, a Rust, a Node és a csomagok változata; hibajelentéshez ezt mellékeld],), ([#kod("tauri android"), #kod("tauri ios")], [#kod("init"), #kod("dev"), #kod("build") a telefonokhoz],),), (43.34, 82.66,))

#tabla([Kapcsolók, amelyekért érdemes ide lapozni], ([kapcsoló], [mit tesz],), (([#kod("--", "config <fájl vagy JSON>")], [még egy beállítás az alap fölé, több is lehet],), ([#kod("--", "target <célhármas>")], [másik processzorra; #kod("universal-", "apple-", "darwin") mindkét Apple-géphez],), ([#kod("--", "features <név>")], [Cargo-kapcsolók],), ([#kod("--no-watch")], [a #kod("dev") ne figyelje a fájlokat],), ([#kod("--no-sign")], [aláírás nélkül csomagol],), ([#kod("--", "skip-", "stapling")], [nem várja meg az Apple hitelesítését],), ([#kod("--ci")], [nem kérdez semmit],), ([#kod("-- <…>")], [ami utána áll, a Cargóhoz megy; a #kod("dev") alatt a második #kod("--") után a programhoz],),), (40.34, 85.66,), egyben: true)

#tabla([Környezeti változók], ([változó], [mire való],), (([#kod("CI")], [kérdés nélkül fut; a DMG ablakrendezése is kimarad],), ([#kod("TAURI_CONFIG")], [JSON, amely a beállítófájlra olvad],), ([#kod("TAURI_", "SIGNING_", "PRIVATE_", "KEY")], [a frissítő titkos kulcsa],), ([#kod("TAURI_", "SIGNING_", "PRIVATE_", "KEY_", "PASSWORD")], [a kulcs jelszava],), ([#kod("TAURI_", "ENV_", "PLATFORM"), #kod("TAURI_", "ENV_", "ARCH")], [a célgép, a felület fordítójának],), ([#kod("TAURI_", "ENV_", "DEBUG")], [csak #kod("dev") és #kod("--debug") alatt van beállítva],), ([#kod("TAURI_", "DEV_", "HOST")], [a hálózati cím, ha valódi telefonon próbálsz],), ([#kod("WEBKIT_", "DISABLE_", "DMABUF_", "RENDERER")], [Linux, NVIDIA: #kod("1"), ha üres vagy villog az ablak],), ([#kod("CARGO_", "TARGET_", "DIR")], [közös munkamappa több projektnek],), ([#kod("CARGO_", "RESOLVER_", "INCOMPATIBLE_", "RUST_", "VERSIONS")], [#kod("fallback"): a fordítódhoz illő csomagváltozatokat választ],),), (58.46, 67.54,), egyben: true)

#tabla([Beállítások, amelyeknek az alapértékét ismerni kell], ([kulcs], [alap], [mit ajánl a könyv],), (([#kod("app.", "security.", "csp")], [nincs], [saját szabályzat, a tizennegyedik fejezet szerint],), ([#kod("app.", "security.", "freeze", "Prototype")], [#kod("false")], [#kod("true")],), ([#kod("app.", "security.", "asset", "Protocol.", "enable")], [#kod("false")], [csak ha kell, szűk hatókörrel],), ([#kod("app.", "with", "Global", "Tauri")], [#kod("false")], [maradjon, ha importálni tudsz],), ([#kod("app.", "windows[].", "create")], [#kod("true")], [#kod("false"), ha kódból nyitod],), ([#kod("app.", "windows[].", "drag", "Drop", "Enabled")], [#kod("true")], [#kod("false"), ha a lapon belül húzogatsz],), ([#kod("app.", "windows[].", "use", "Https", "Scheme")], [#kod("false")], [egyesről átállva #kod("true"), különben elvész a webes tároló],), ([#kod("build.", "remove", "Unused", "Commands")], [#kod("false")], [#kod("true")],), ([#kod("bundle.", "create", "Updater", "Artifacts")], [#kod("false")], [#kod("true"), ha van frissítő],), ([#kod("bundle.", "mac", "OS.", "minimum", "System", "Version")], [#kod("10.13")], [amit ki is próbáltál],), ([#kod("bundle.", "windows.", "webview", "Install", "Mode")], [letöltő], [maradjon],), ([#kod("bundle.", "windows.", "nsis.", "install", "Mode")], [#kod("currentUser")], [maradjon],), ([#kod("plugins.", "updater.", "require", "Signed", "Version")], [#kod("false")], [#kod("true")],),), (46.12, 23.42, 56.48,), egyben: true)

#kodlap([Minden kiadás előtt, ebben a sorrendben.], [A Cédulánál ez együtt pár perc.], "", true, ((0, (("k", "$ "), ("", "cargo fmt --check"), )), (0, (("k", "$ "), ("", "cargo clippy --all-targets --locked -- -D warnings"), )), (0, (("k", "$ "), ("", "cargo test --locked"), )), (0, (("k", "$ "), ("", "cargo deny check"), )), (0, (("k", "$ "), ("", "npm ci && npm run lint && npm test"), )), (0, (("k", "$ "), ("", "npm audit"), )), (0, (("k", "$ "), ("", "tauri build"), )),))

#nagycim("Ellenőrző lapok", [Másolni és kitölteni való. A „nem” is jó válasz, ha oda tudod írni mellé, miért.], jel: "D", ide: "fug-D")
#tabla([Választólap: mielőtt keretet döntesz], ([kérdés], [válasz és indok],), (([Mit kell a programnak a gépen elérnie, amit weboldal nem tud?], [#v(5.6mm)],), ([Hány rendszerre kell, és melyikre először?], [#v(5.6mm)],), ([Van-⁠e a felületben olyan elem, amelynek mindenhol képpontra egyformának kell lennie?], [#v(5.6mm)],), ([Milyen nyelven van a program nehéz része most?], [#v(5.6mm)],), ([Ki fogja olvasni a Rust-kódot két év múlva?], [#v(5.6mm)],), ([Mi lenne az a tény, amelytől mást választanál?], [#v(5.6mm)],),), (66.00, 60.00,), egyben: true, racs: true)

#tabla([Parancslap: minden saját parancshoz egy], ([kérdés], [válasz],), (([A neve, és mit tesz egy mondatban], [#v(5.6mm)],), ([Melyik ablaknak kell, melyiknek nem], [#v(5.6mm)],), ([Mi a legrosszabb, ami vele tehető], [#v(5.6mm)],), ([Mit ellenőriz a mag, mielőtt bármit csinál], [#v(5.6mm)],), ([Kérdezzen-⁠e a felhasználótól, mielőtt lefut], [#v(5.6mm)],), ([Melyik próba bukik el, ha valaki elrontja], [#v(5.6mm)],),), (66.00, 60.00,), egyben: true, racs: true)

#tabla([Biztonsági lap: egy óra, kiadás előtt], ([kérdés], [igen vagy nem, és hol],), (([Minden saját parancs szerepel a #kod("build.rs") listájában?], [#v(5.6mm)],), ([Minden ablaknak külön jogosítványa van, csillag nélkül?], [#v(5.6mm)],), ([Nincs #kod("default") készlet, amelynek a tartalmát nem ismered?], [#v(5.6mm)],), ([A szabályzat nem #kod("null"), és nincs benne #kod("unsafe-eval") vagy sima #kod("https:")?], [#v(5.6mm)],), ([A lap nem navigálhat idegen címre?], [#v(5.6mm)],), ([Idegen szöveg sehol nem kerül HTML-ként a lapra?], [#v(5.6mm)],), ([A csomagban nincs kulcs, jelszó, belső cím?], [#v(5.6mm)],), ([A frissítőnél be van kapcsolva a #kod("require", "Signed", "Version")?], [#v(5.6mm)],), ([A naplóban nincs olyasmi, amit a felhasználó írt be?], [#v(5.6mm)],), ([A hibaüzenet nem árul el útvonalat?], [#v(5.6mm)],),), (66.00, 60.00,), egyben: true, racs: true)

#tabla([Kiadási lap], ([kérdés], [kész, dátum],), (([A verziószám egy helyen van, és nagyobb, mint az előző], [#v(5.6mm)],), ([A próbák zöldek, az ismert hibák listája átnézve], [#v(5.6mm)],), ([A csomag olyan gépen is elindult, amelyen soha nem fejlesztettél], [#v(5.6mm)],), ([Az előző kiadásról frissítve megmaradt az adat], [#v(5.6mm)],), ([Az aláírás ellenőrizve, letöltés után is], [#v(5.6mm)],), ([Megvan, hogyan vonod vissza, ha baj van], [#v(5.6mm)],), ([A kiadási jegyzék emberi nyelven írja le, mi változott], [#v(5.6mm)],),), (66.00, 60.00,), egyben: true, racs: true)

#tabla([Mérőlap: kiadásonként egy oszlop], ([mit mérsz], [most], [előző],), (([a csomag mérete], [#v(5.6mm)], [#v(5.6mm)],), ([a program mérete telepítve], [#v(5.6mm)], [#v(5.6mm)],), ([indulás a kész lapig, öt mérés közepe], [#v(5.6mm)], [#v(5.6mm)],), ([memória egy perc nyugalom után, minden folyamat], [#v(5.6mm)], [#v(5.6mm)],), ([a leggyakoribb művelet ideje], [#v(5.6mm)], [#v(5.6mm)],), ([gép, rendszer, dátum], [#v(5.6mm)], [#v(5.6mm)],),), (66.00, 30.00, 30.00,), egyben: true, racs: true)

#nagycim("A Cédula jogosultsági lapja", [Ki mit hívhat, egyetlen táblában. A tábla nem ígéret: próba tartja igaznak.], jel: "E", ide: "fug-E")
#tabla([Kilenc saját parancs, két ablak], ([parancs], [főablak], [beállítás-ablak], [mit ellenőriz még a mag],), (([#kod("cedula_lista")], [igen], [nem], [a keresőszó nem lehet lekérdezés],), ([#kod("cedula_", "letrehoz")], [igen], [nem], [cím és szöveg hossza, ismeretlen mező hiba],), ([#kod("cedula_", "modosit")], [igen], [nem], [ugyanaz, és létező azonosító kell],), ([#kod("cedula_torol")], [igen], [nem], [rendszerablakban rákérdez, ha a beállítás kéri],), ([#kod("cedula_behoz")], [igen], [nem], [a fájlt a felhasználó választja, legfeljebb 20 MB],), ([#kod("cedula_", "szoszam")], [igen], [nem], [a segédprogram neve a magban rögzített],), ([#kod("cedula_", "varakozo")], [igen], [nem], [egyszer adja oda, másodszor üres],), ([#kod("beallitas_", "olvas")], [igen], [igen], [semmi, nincs benne titok],), ([#kod("beallitas_ir")], [nem], [igen], [a típus: ismert téma, a többi igen vagy nem],),), (26.11, 16.54, 24.92, 58.44,), egyben: true)

#tabla([Amit a keret és a bővítmények adnak], ([jog], [főablak], [beállítás-ablak], [mire kell],), (([#kod("core:", "event:", "allow-", "listen")], [igen], [nem], [a lista frissül, ha változott valami],), ([#kod("core:", "event:", "allow-", "unlisten")], [igen], [nem], [leiratkozás],), ([#kod("opener:", "allow-", "open-", "url")], [igen, csak #kod("https")], [nem], [a cédulában lévő hivatkozás a böngészőben nyílik],), ([#kod("deep-link"), #kod("dialog"), #kod("log"), #kod("shell"), #kod("single-", "instance"), #kod("window-state")], [nem], [nem], [csak a mag használja őket],),), (47.70, 18.20, 19.98, 40.14,), egyben: true)

Az utolsó sorra érdemes kétszer ránézni. A program hét bővítményt használ, és ezek közül egyetlenhez van joga a lapnak. A többit a Rust-kód hívja, arra pedig a kapu nem vonatkozik.

#kodlap([A beállításablak jogosítványa.], [A főablaké a tizenharmadik fejezetben áll.], "cedula/src-tauri/capabilities/beallitasok.json", false, ((0, (("", "{"), )), (2, (("k", "  \"$schema\""), ("", ": "), ("s", "\"../gen/schemas/desktop-schema.json\""), ("", ","), )), (2, (("k", "  \"identifier\""), ("", ": "), ("s", "\"beallitasok\""), ("", ","), )), (2, (("k", "  \"description\""), ("", ": "), ("s", "\"A beállításablak: csak a beállítások, cédula nem.\""), ("", ","), )), (2, (("k", "  \"windows\""), ("", ": ["), ("s", "\"beallitasok\""), ("", "],"), )), (2, (("k", "  \"permissions\""), ("", ": ["), ("s", "\"allow-beallitas-olvas\""), ("", ", "), ("s", "\"allow-beallitas-ir\""), ("", "]"), )), (0, (("", "}"), )),))

#kodlap([A fenti tábla próbaként.], [Aki jogot ad vagy vesz el, annak ezt is át kell írnia, és akkor már gondolkodik is rajta.], "cedula/src-tauri/src/proba.rs", false, ((0, (("c", "/// A jogosultsági lap, próbaként. Sorrend: főablak, beállításablak,"), )), (0, (("c", "/// és egy olyan ablak, amelynek senki nem adott jogot."), )), (0, (("a", "#[test]"), )), (0, (("k", "fn "), ("f", "a_jogosultsagi_lap_igaz"), ("", "() {"), )), (4, (("k", "    let "), ("", "app = app();"), )), (4, (("k", "    let "), ("", "hol = ["), ("s", "\"main\""), ("", ", "), ("s", "\"beallitasok\""), ("", ", "), ("s", "\"idegen\""), ("", "].map(|c| ablak(&app, c));"), )), (4, (("k", "    for "), ("", "(parancs, lap) "), ("k", "in "), ("", "["), )), (8, (("", "        ("), ("s", "\"cedula_lista\""), ("", ", "), ("s", "\"x--\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"cedula_letrehoz\""), ("", ", "), ("s", "\"x--\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"cedula_modosit\""), ("", ", "), ("s", "\"x--\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"cedula_torol\""), ("", ", "), ("s", "\"x--\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"cedula_behoz\""), ("", ", "), ("s", "\"x--\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"cedula_szoszam\""), ("", ", "), ("s", "\"x--\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"cedula_varakozo\""), ("", ", "), ("s", "\"x--\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"beallitas_olvas\""), ("", ", "), ("s", "\"xx-\""), ("", "),"), )), (8, (("", "        ("), ("s", "\"beallitas_ir\""), ("", ", "), ("s", "\"-x-\""), ("", "),"), )), (4, (("", "    ] {"), )), (8, (("k", "        let "), ("", "kapott: "), ("t", "String "), ("", "= hol"), )), (12, (("", "            .iter()"), )), (12, (("", "            .map(|a| "), ("k", "if "), ("", "atjut(a, parancs) { "), ("s", "'x' "), ("", "} "), ("k", "else "), ("", "{ "), ("s", "'-' "), ("", "})"), )), (12, (("", "            .collect();"), )), (8, (("f", "        assert_eq!"), ("", "(kapott, lap, "), ("s", "\"{parancs}\""), ("", ");"), )), (4, (("", "    }"), )), (0, (("", "}"), )), (0, ()), (0, (("c", "/// Adat nélkül hívunk. Aki a hiányzó adatra panaszkodik, az a kapun"), )), (0, (("c", "/// már átjutott."), )), (0, (("k", "fn "), ("f", "atjut"), ("", "(ablak: "), ("k", "&"), ("t", "WebviewWindow"), ("", "<MockRuntime>, parancs: "), ("k", "&"), ("t", "str"), ("", ") -> "), ("t", "bool "), ("", "{"), )), (4, (("k", "    match "), ("", "hiv(ablak, parancs, json!({})) {"), )), (8, (("t", "        Ok"), ("", "(_) => "), ("n", "true"), ("", ","), )), (8, (("t", "        Err"), ("", "(h) => !h.as_str().is_some_and(|h| h.contains("), ("s", "\"not allowed\""), ("", ")),"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

Két ötlet van ebben. Az első: adat nélkül hívunk, tehát egyetlen parancs sem csinál semmit, a válaszból mégis kiderül, átjutott-⁠e a kapun. A második: a harmadik ablak, az „idegen”. Őt senki nem ismeri, és pontosan ezért kell minden sorban nemet kapnia.

#lepesek([Készíts ilyet a sajátodhoz], ([Írd a sorokba a #kod("build.rs") listáját, az oszlopokba az ablakaid címkéit.], [Töltsd ki fejből, mielőtt megnézed a jogosítványokat.], [Másold a próbát a saját programodba, és futtasd.], [Ahol eltér attól, amit fejből írtál, ott vagy a jogosítvány rossz, vagy az emlékezeted. Mindkettőt jó tudni.],))

#nagycim("Mérések", [Egy gép, egy nap. Az abszolút számok a tiédtől eltérnek majd, az arányoknak hasonlítaniuk kell.], jel: "F", ide: "fug-F")
#tabla([A gép és az eszközök], ([mi], [változat],), (([gép], [Apple M2, 8 mag, 8 GB memória, SSD],), ([rendszer], [macOS 27.3, WebKit 22626],), ([Rust], [1\.95.0, kiadási fordítás, ahol más nincs odaírva],), ([Tauri], [2\.13.1, wry 0.58.2, tao 0.38.0],), ([Electron], [45\.8.2],), ([Node], [26\.7.0],),), (27.20, 98.80,), egyben: true)

#tabla([Méret, bájtban], ([mi], [eredmény],), (([üres program, Cargo-alap], [9 163 752],), ([nevek nélkül], [6 717 792],), ([egyben optimalizálva], [5 216 448],), ([a sablon beállításai], [4 026 240],), ([#kod("opt-", "level = \"s\"")], [3 236 960],), ([ugyanaz, #kod("remove", "Unused", "Commands")], [2 805 696],), ([#kod("opt-", "level = \"z\"")], [2 435 200],), ([Electron, ugyanaz a lap, a teljes csomag], [266 millió],),), (92.07, 33.93,), egyben: true)

#tabla([Indulás és memória, három futás egymás után], ([mit], [Tauri], [Electron],), (([indulás a lap első hívásáig, 11 mérés közepe], [326, 337, 309 ms], [307, 318, 427 ms],), ([fizikai lábnyom, 8 másodperc nyugalom után], [61–64 MB], [88 MB],), ([folyamatok], [mag, lap, rajz, hálózat], [fő, renderelő, két segéd],),), (55.43, 34.75, 35.83,), egyben: true)

#tabla([A híd, három futás középértéke, ezredmásodpercben], ([mit], [rendes], [tartalék], [elkülönítés],), (([üres hívás, szinkron], [0,183], [0,065], [0,255],), ([1000 hívás egyszerre], [75], [22], [82],), ([10 MB le, nyersen], [3,5], [249], [3,5],), ([10 MB fel, nyersen], [3], [771], [4257],), ([1000 csatornaüzenet, 64 KB], [110], [924], [133],),), (54.45, 18.94, 23.30, 29.31,), egyben: true)

#tabla([Szálak], ([mit], [eredmény],), (([várakozás egy alvó szinkron parancs mellett], [482 ms],), ([ugyanez aszinkron alvó mellett], [1 ms],), ([négy hívás, egyenként 200 ms, szinkron], [808 ms],), ([négy hívás, egyenként 200 ms, aszinkron], [205 ms],), ([nyolc, kilenc, tizenhét alvó hívás egyszerre], [210, 414, 617 ms],),), (84.98, 41.02,), egyben: true)

#tabla([Adatbázis, százezer cédula], ([mit], [eredmény],), (([1000 beírás egyenként], [95 ms],), ([1000 beírás egy tranzakcióban], [12 ms],), ([gyakori szó keresése], [52 ms],), ([ritka szó keresése], [0,1 ms],), ([a lista eleje, index nélkül és indexszel], [97 ms és 0,8 ms],), ([a fájl mérete], [52 MB, az indexszel 56 MB],),), (73.56, 52.44,), egyben: true)

#tabla([Fejlesztői fordítás, a Cédulán], ([beállítás], [elölről], [egy sor után], [munkamappa],), (([alap], [41,7 s], [10,0 s], [2,5 GB],), ([#kod("debug = \"line-", "tables-", "only\"")], [44,4 s], [1,7 s], [1,8 GB],), ([#kod("debug = 0")], [35,9 s], [1,7 s], [1,4 GB],),), (52.76, 19.44, 28.66, 25.14,), egyben: true)

== Hogyan készültek

Az indulást a folyamat indítása és a lap első hívása közt mértem, melegen, tehát a fájlok már a memóriában voltak. A memóriánál a rendszer fizikai lábnyomát adtam össze, minden folyamatra, a WebKit segédjeit is beleszámítva. A hídnál maga a lap mért, a saját órájával, ötször egymás után, és ezt háromszor ismételtem.

Közben más programok is futottak a gépen, ahogy nálad is futnak. Ezért van minden szám mögött több futás, és ezért a középső érték áll itt, nem a legjobb.

#lepesek([Ha meg akarod ismételni], ([A mérőprogramok a példamappa #kod("meres") könyvtárában vannak, a Cédula adatbázis-mérése pedig #kod("cargo test --", "release -- --", "ignored") paranccsal fut.], [Csukd be, amit be tudsz, és hagyd a gépet töltőn.], [Írd fel a rendszer és a csomagok változatát.], [Ha az arányaid nagyon mások, az érdekes. Ilyenkor előbb a különbség okát keresd, ne a hibásat.],))

#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "G", ide: "fug-G")
#block(above: 7mm, below: 3mm, sticky: true, fill: uveg, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Biztos])
#regi([1.1], [A Tauri-program nem tartalmaz böngészőmotort, a rendszerét használja.], ide: "tet-1")
#regi([1.2], [A mag és a webnézet külön folyamat.], ide: "tet-1")
#regi([1.3], [A bővítmények parancsai alapból tiltottak.], ide: "tet-1")
#regi([1.4], [A saját parancsok alapból minden helyi ablakból hívhatók, amíg a fordítási lépésben fel nem soroljuk őket.], ide: "tet-1")
#regi([2.1], [A Tauri első csomagja 2019. november 27-⁠én, az 1.0 2022 júniusában, a 2.0 2024. október 2-⁠án jelent meg.], ide: "tet-2")
#regi([2.2], [A WRY 2021 februárja óta a keret webnézete.], ide: "tet-2")
#regi([2.3], [Mindkét nagy kiadást külső biztonsági vizsgálat előzte meg.], ide: "tet-2")
#regi([3.1], [Windowson Chromium, macOS-en és Linuxon WebKit rajzolja a felületet.], ide: "tet-3")
#regi([3.2], [A macOS webnézete csak a rendszerrel együtt frissül.], ide: "tet-3")
#regi([3.3], [A lap eredete rendszerenként eltér, ezért a webes tároló nem hordozható.], ide: "tet-3")
#regi([3.4], [A soros port, az USB, a Bluetooth és a fájlválasztó API a WebKitből hiányzik.], ide: "tet-3")
#regi([4.1], [A legkisebb működő Tauri-program kilenc fájl, és a felület oldalán nem kell hozzá se Node, se csomagoló.], ide: "tet-4")
#regi([4.2], [A parancs egy függvény és a fölé írt makró.], ide: "tet-4")
#regi([4.3], [A felület a függvény nevével és paramétereinek nevével hív.], ide: "tet-4")
#regi([4.4], [A Rust #kod("Err") értéke a felületen elutasított ígéret.], ide: "tet-4")
#regi([5.1], [A rendszerenkénti beállítófájl az RFC 7396 szerint olvad az alapba, tehát a tömb egészben cserélődik.], ide: "tet-5")
#regi([5.2], [A #kod("frontendDist") mappa teljes tartalma bekerül a programba.], ide: "tet-5")
#regi([5.3], [Ha a beállítófájlban nincs változatszám, a #kod("Cargo.toml") száma él.], ide: "tet-5")
#regi([6.1], [Ugyanaz az üres lap Tauriban 4,2, Electronban 266 megabájt.], ide: "tet-6")
#regi([6.2], [Az indulás ideje ezen a gépen a mérési szóráson belül egyforma volt.], ide: "tet-6")
#regi([6.3], [A memóriaigény Tauriban 61–64, Electronban 88 megabájt, minden folyamatot összeadva.], ide: "tet-6")
#regi([7.1], [A parancs hívása előtt a mag négy dolgot ellenőriz: a hívókulcsot, az eredetet, a jogot és az adatok típusát.], ide: "tet-7")
#regi([7.2], [A Rust #kod("snake_case") paramétere a felületen #kod("camelCase").], ide: "tet-7")
#regi([7.3], [Több #kod("invoke_", "handler") közül csak az utolsó él.], ide: "tet-7")
#regi([7.4], [A kölcsönzött paraméterű aszinkron parancsnak #kod("Result") a kötelező visszatérése.], ide: "tet-7")
#regi([8.1], [A szinkron parancs a főszálon fut, és feltartja az ablakot és a többi hívást.], ide: "tet-8")
#regi([8.2], [A nem bejegyzett állapot futás közbeni hiba, nem fordítási.], ide: "tet-8")
#regi([8.3], [A beállítófájl ablakai a #kod("setup") előtt létrejönnek, a lap hívásai mégis csak utána futnak le.], ide: "tet-8")
#regi([9.1], [Az esemény elvész, ha a küldéskor nincs figyelője.], ide: "tet-9")
#regi([9.2], [A JavaScript általános #kod("listen()") függvénye a más ablaknak címzett eseményt is megkapja.], ide: "tet-9")
#regi([9.3], [A csatorna üzenetei sorszámozottak, és az ezer üzenet fele annyi idő, mint ezer esemény.], ide: "tet-9")
#regi([10.1], [A nyers bájtként küldött tíz megabájt 3,5, a számtömbként küldött 140 ezredmásodperc volt ugyanazon a gépen.], ide: "tet-10")
#regi([10.2], [A hiányos #kod("connect-src") nem hibát ad, hanem lassú tartalékutat, amelyen a nyers törzs JSON-ként érkezik.], ide: "tet-10")
#regi([10.3], [Az elkülönítés a feltöltést drágítja, a letöltést nem.], ide: "tet-10")
#regi([11.1], [Az #kod("invoke") típusparamétere állítás, nem ellenőrzés: a két nyelv típusai között semmi nem őrzi az egyezést.], ide: "tet-11")
#regi([11.2], [A 2⁵³ fölötti egész számok a lapon pontatlanná válnak.], ide: "tet-11")
#regi([11.3], [A #kod("Option") hiányzó értéke #kod("null"), nem #kod("undefined").], ide: "tet-11")
#regi([12.1], [A mag minden jogot megkap, amit a felhasználó, a webnézet csak azt, amit a híd megenged.], ide: "tet-12")
#regi([12.2], [A felületen végzett ellenőrzés nem biztonsági határ.], ide: "tet-12")
#regi([12.3], [A kapu nem véd a hibás Rust-kód, a tág hatókör, a webnézet hibája és a beépített csomag ellen.], ide: "tet-12")
#regi([13.1], [A saját parancsok jogosítvány nélkül minden ablakból hívhatók, amíg a #kod("build.rs") fel nem sorolja őket.], ide: "tet-13")
#regi([13.2], [A tiltás minden ablakra érvényes, bármelyik jogosítványban áll.], ide: "tet-13")
#regi([13.3], [A hatókört nem a kapu, hanem maga a parancs tartatja be.], ide: "tet-13")
#regi([13.4], [Kiadott programban a hibaüzenet nem részletes.], ide: "tet-13")
#regi([14.1], [A tartalombiztonsági szabályzat az elnavigálást nem akadályozza meg, ezt külön kell tiltani az #kod("on_navigation") figyelővel.], ide: "tet-14")
#regi([14.2], [Az idegen címre jutott lap a hidat megkapja, de jogosítvány nélkül a kapu elutasítja.], ide: "tet-14")
#regi([14.3], [Az elkülönítés a feltöltést nagyságrendekkel lassítja.], ide: "tet-14")
#regi([15.1], [2022 szeptembere és 2026 szeptembere között tizenegy nyilvános közlemény jelent meg a Taurihoz és bővítményeihez, ezek közül kettő magas súlyosságú.], ide: "tet-15")
#regi([15.2], [A 2026-⁠os csatornahiba ugyanazt a mintát követi, mint a 2024-⁠es vizsgálat két lelete: közös sor, sorszámozott azonosító.], ide: "tet-15")
#regi([15.3], [Az egyik közlemény nem kódhibáról, hanem hibás útmutatóról szól.], ide: "tet-15")
#regi([16.1], [Az utolsó ablak bezárása macOS-en is kilépteti a programot, ha nem akadályozod meg.], ide: "tet-16")
#regi([16.2], [A #kod("Close", "Requested") eseménynél a bezárás visszatartható.], ide: "tet-16")
#regi([16.3], [Windowson az ablak szinkron parancsból vagy eseménykezelőből nyitva megakasztja a programot.], ide: "tet-16")
#regi([17.1], [A saját menü a Tauri alapmenüjét teljesen lecseréli, macOS-en a szerkesztő billentyűkkel együtt.], ide: "tet-17")
#regi([17.2], [macOS-en a legfelső szinten csak almenü lehet.], ide: "tet-17")
#regi([17.3], [A tálcaikon kattintása Linuxon nem ad eseményt.], ide: "tet-17")
#regi([18.1], [A felületről nyitott párbeszédablak a kiválasztott fájlt vagy mappát a futás végéig a hatókörbe teszi.], ide: "tet-18")
#regi([18.2], [A ráejtett fájl eseménye teljes útvonalat ad.], ide: "tet-18")
#regi([18.3], [A #kod("blocking_") párbeszéd a főszálon hívva lefagyasztja a programot.], ide: "tet-18")
#regi([19.1], [Az #kod("sql") bővítmény alapkészlete csak olvasni enged, de az írási jog bármilyen SQL-re szól.], ide: "tet-19")
#regi([19.2], [A nyitott, #kod("wal") módú SQLite-fájl egyszerű másolatából hiányozhatnak a friss sorok.], ide: "tet-19")
#regi([19.3], [Az FTS5 #kod("remove_", "diacritics") beállítása ékezet nélkül is megtalálja a magyar szavakat.], ide: "tet-19")
#regi([20.1], [A csomagoló a mellékelt program neve mögött a célhármast keresi.], ide: "tet-20")
#regi([20.2], [Az ikonról indított program macOS-en és Linuxon nem a terminál elérési útját kapja.], ide: "tet-20")
#regi([20.3], [A magból indított programra a jogosítvány hatóköre nem vonatkozik.], ide: "tet-20")
#regi([21.1], [A saját hivatkozást bárki elküldheti, tartalma nem megbízható.], ide: "tet-21")
#regi([21.2], [Windowson és Linuxon a hivatkozás új folyamat parancssorában érkezik, macOS-en eseményként.], ide: "tet-21")
#regi([21.3], [A #kod("single-", "instance") bővítményt elsőként kell bejegyezni.], ide: "tet-21")
#regi([22.1], [Egy üres Tauri-program ezen a gépen, a sablon beállításaival 4,03 megabájt, a legkisebb beállítással 2,44.], ide: "tet-22")
#regi([22.2], [Az #kod("opt-", "level = \"z\"") a Cédula adatbázis-műveleteit negyven-ötven százalékkal lassította a hármashoz képest.], ide: "tet-22")
#regi([23.1], [Az AppImage magában viszi a webmotort, ezért hetven megabájt körül kezdődik.], ide: "tet-23")
#regi([23.2], [A Linuxra szánt csomagot a legrégebbi támogatott rendszeren kell fordítani.], ide: "tet-23")
#regi([23.3], [A Tauri a magyar NSIS-szövegeket nem adja, azokat neked kell mellékelned.], ide: "tet-23")
#regi([24.1], [A macOS 15 óta a hitelesítetlen program indításához a rendszerbeállításokba kell menni.], ide: "tet-24")
#regi([24.2], [A frissítő aláírása nem kapcsolható ki, és független a rendszer aláírásától.], ide: "tet-24")
#regi([24.3], [A 2026. március 1. után kiadott kódaláíró tanúsítvány legfeljebb 460 napig érvényes.], ide: "tet-24")
#regi([25.1], [A frissítő jegyzéke nincs aláírva, csak a csomag.], ide: "tet-25")
#regi([25.2], [Alapbeállítással egy régi, verzió nélkül aláírt csomag nagyobb szám alatt átjut.], ide: "tet-25")
#regi([25.3], [A #kod("require", "Signed", "Version") ezt kizárja.], ide: "tet-25")
#regi([25.4], [Az elveszett titkos kulcs nem pótolható.], ide: "tet-25")
#regi([26.1], [A GitHub-címke átírható, a kivonat nem, ezért a kiadó kellékeket kivonatra kell rögzíteni.], ide: "tet-26")
#regi([26.2], [Az #kod("npm ci") és a #kod("--locked") a zárolt változatokat telepíti.], ide: "tet-26")
#regi([26.3], [Egy karbantartott Tauri-program függőségei közt is lehet ismert hiba: a könyv mintaprogramjában kettő volt.], ide: "tet-26")
#regi([27.1], [Telefonon a programod könyvtár, a rendszer natív alkalmazása tölti be.], ide: "tet-27")
#regi([27.2], [A harminc hivatalos bővítményből kilenc csak asztalon működik.], ide: "tet-27")
#regi([27.3], [Androidon a hívás adata mindig a lassabb, szöveges úton megy.], ide: "tet-27")
#regi([28.1], [A bővítmény parancsai alapból tiltottak, a saját parancsok alapból szabadok.], ide: "tet-28")
#regi([28.2], [A hatókört a Tauri beolvassa, de érvényesíteni a bővítmény dolga.], ide: "tet-28")
#regi([28.3], [Az egy parancs mellé írt hatókör a többi parancsra nem érvényes.], ide: "tet-28")
#regi([29.1], [A parancsok, a jogosítványok és a hibaválaszok ablak nélkül, a valódi beállításokkal próbálhatók.], ide: "tet-29")
#regi([29.2], [macOS-en a beágyazott webnézethez nincs gyári vezérlő, a WebdriverIO a programba tett kiszolgálóval oldja meg.], ide: "tet-29")
#regi([30.1], [A naplóbővítmény alapszintje kiadásban is #kod("Trace").], ide: "tet-30")
#regi([30.2], [A kiadott programban a kapu csak a tiltás tényét írja ki, az okát nem.], ide: "tet-30")
#regi([30.3], [A #kod("panic = \"abort\"") mellett az első pánik az egész programot leállítja.], ide: "tet-30")
#regi([31.1], [A #kod("tauri migrate") a beállításokat, az importokat és a bővítményeket átírja, a Rust-kód átnevezett függvényeit nem.], ide: "tet-31")
#regi([31.2], [Az átállított jogosítvány bővebb lehet, mint a régi engedélylista volt.], ide: "tet-31")
#regi([31.3], [Windowson a lap eredete a kettes változatban megváltozott.], ide: "tet-31")
#regi([34.1], [A Tauri 3 alfa állapotú, és mellékelt Chromiummal is működhet.], ide: "tet-34")
#regi([34.2], [A kettes bővítmények a hármason nem jegyezhetők be.], ide: "tet-34")
#regi([34.3], [Éles programhoz a csapat 2026 végén is a kettest ajánlja.], ide: "tet-34")
#block(above: 7mm, below: 3mm, sticky: true, fill: rez, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Valószínű])
#regi([1.5], [Üres lapnál a memóriaelőny az Electronnal szemben kisebb, mint a lemezen: ezen a gépen másfélszeres, nem hatvanszoros.], ide: "tet-1")
#regi([2.4], [A rendszer böngészőjére épülő megoldások hátránya nem a méret vagy a sebesség, hanem az, hogy a motor változata kicsúszik a fejlesztő kezéből.], ide: "tet-2")
#regi([3.5], [Ha a felület a két évvel ezelőtti Safariban működik, a másik kettőben is működni fog.], ide: "tet-3")
#regi([4.5], [A generált sablon biztonsági beállításait a többség nem írja át: 32 átnézett programból 18-⁠ban maradt #kod("null") a tartalombiztonsági szabályzat.], ide: "tet-4")
#regi([5.4], [A beállítófájl hibáinak nagy részét a séma már a szerkesztőben megmutatja, ezért az első sorát nem érdemes kitörölni.], ide: "tet-5")
#regi([6.4], [Az Electron egységes motorja bonyolult felületnél többet ér, mint a kisebb csomag.], ide: "tet-6")
#regi([6.5], [A Tauri mellett a legerősebb érv nem a sebesség, hanem az ablakonként szabályozott jog.], ide: "tet-6")
#regi([7.5], [A belső hiba szövegét nem szabad a felületnek továbbadni, mert útvonalat és nevet szivárogtat.], ide: "tet-7")
#regi([8.4], [Az aszinkron parancs többletköltsége a gyakorlatban nem számít, ezért alapesetnek ez a jobb.], ide: "tet-8")
#regi([8.5], [Állapotból egyetlen saját szerkezetet érdemes letenni.], ide: "tet-8")
#regi([9.4], [Az eseményben ne utazzon adat, csak az, hogy mi változott.], ide: "tet-9")
#regi([9.5], [A fontos dolgot előbb az állapotba kell tenni, és csak utána szólni.], ide: "tet-9")
#regi([10.4], [A hívások száma ritkán számít, az adat alakja szinte mindig.], ide: "tet-10")
#regi([10.5], [Ha egy program lassú a hídon, először a #kod("Vec<u8>") típusokat érdemes megkeresni benne.], ide: "tet-10")
#regi([11.4], [Húsz-harminc parancs alatt elég egy kézzel írt hídfájl és két próba.], ide: "tet-11")
#regi([11.5], [Fölötte megéri a generált hívófájl.], ide: "tet-11")
#regi([12.4], [A legtöbb feltört Tauri-program nem a keret hibája miatt lesz sebezhető, hanem a felület tisztítatlan tartalma és a laza beállítás miatt.], ide: "tet-12")
#regi([13.5], [Engedélyekből felépíteni a jogosítványt biztonságosabb, mint egy bő készletből tiltásokkal faragni.], ide: "tet-13")
#regi([14.4], [A szigorú szabályzat, a navigáció tiltása és az ablakonkénti jogosítvány együtt a legtöbb programnak elég, elkülönítés nélkül is.], ide: "tet-14")
#regi([15.4], [A hibák négy fajtába sorolhatók: tág minta, eltévesztett eredet, megjósolható azonosító és kiszivárgó titok.], ide: "tet-15")
#regi([15.5], [A saját programodban is ezeket érdemes keresni.], ide: "tet-15")
#regi([16.4], [A saját címsor többe kerül, mint amennyit hoz.], ide: "tet-16")
#regi([16.5], [A legtöbb programnak elég az #kod("Overlay") vagy a rendszeré.], ide: "tet-16")
#regi([17.4], [A tálcaikon ne legyen az egyetlen út a programhoz, mert Linuxon nem biztos, hogy látszik.], ide: "tet-17")
#regi([18.4], [Ha a mag végzi a fájlkezelést, és a felület csak kér, a bejutott kód zsákmánya jóval kisebb.], ide: "tet-18")
#regi([19.4], [Ha a felület nem ír SQL-t, a bejutott kód csak azt teheti az adattal, amit a parancsok.], ide: "tet-19")
#regi([19.5], [Ez a legtöbb programnál megéri a pár óra többletmunkát.], ide: "tet-19")
#regi([20.4], [A soronkénti JSON és a bemenet végén kilépő segéd a legtöbb esetben elég, saját hálózati kapcsolat nélkül.], ide: "tet-20")
#regi([21.4], [Hivatkozásból csak olyan művelet induljon, amelyet a felhasználó a képernyőn lát és ő fejez be.], ide: "tet-21")
#regi([22.3], [A legtöbb programnak az #kod("\"s\"") a jó középút: ötödével kisebb program, és a tízszázalékos lassulást senki nem veszi észre.], ide: "tet-22")
#regi([23.4], [A legtöbb Windows-programnak a felhasználó mappájába telepítő #kod("-setup.exe") és a letöltős WebView2 a jó választás.], ide: "tet-23")
#regi([24.4], [Aki pénzt kér a programért, annak a macOS-hitelesítés és a Windows-aláírás ára megtérül abból, akit a figyelmeztetés nem riaszt el.], ide: "tet-24")
#regi([25.5], [A csendes, naponta egyszeri ellenőrzés és a fokozatos kiengedés több bajt előz meg, mint bármilyen utólagos javítás.], ide: "tet-25")
#regi([26.4], [A kiadás és a próba szétválasztása külön jogokkal olcsó, és a legtöbb véletlen kiszivárgást megfogja.], ide: "tet-26")
#regi([27.4], [Meglévő asztali programhoz a mobil változat olcsó második termék.], ide: "tet-27")
#regi([27.5], [Új, elsősorban mobil programhoz nem a Tauri a kézenfekvő választás.], ide: "tet-27")
#regi([28.4], [A kényes kód bővítménybe költöztetése akkor is megéri, ha senki más nem fogja használni.], ide: "tet-28")
#regi([29.3], [A parancs és a kapu együttes próbája adja a legtöbbet a ráfordított percekért.], ide: "tet-29")
#regi([30.4], [Aki előbb mér, többnyire máshol javít, mint ahol eredetileg akart.], ide: "tet-30")
#regi([31.4], [Ha a felület hívásai egyetlen modulban vannak, a keretrendszer cseréje napok kérdése, nem hónapoké.], ide: "tet-31")
#regi([34.4], [A következő évek legtöbb Tauri-programja a rendszer böngészőjén marad, mert a méret a fő érv mellette.], ide: "tet-34")
#block(above: 7mm, below: 3mm, sticky: true, fill: rozsda, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Nyitott])
#regi([1.6], [Meddig marad előny, hogy a böngészőt más frissíti?], ide: "tet-1")
#regi([1.7], [Mi történik azokkal a gépekkel, amelyeket a gyártójuk már nem frissít?], ide: "tet-1")
#regi([2.5], [Fennmarad-⁠e a két út közötti különbség, ha a hármas kiadásban a saját böngésző is választható?], ide: "tet-2")
#regi([3.6], [Mennyi ideig kap még új WebKitet egy átlagos linuxos gép?], ide: "tet-3")
#regi([3.7], [Megszűnik-⁠e valaha a gyorsított rajzolás hibája NVIDIA-kártyán?], ide: "tet-3")
#regi([4.6], [Mikor lesz a sablonban valódi szabályzat a #kod("null") helyén?], ide: "tet-4")
#regi([5.5], [Áttér-⁠e a keret valaha olyan alapértékekre, amelyekhez a biztonságos beállítás kevesebb sorból áll, mint a laza?], ide: "tet-5")
#regi([6.6], [Más gépen, más rendszeren mennyire térnek el ezek az arányok? Windowson a két motor ugyanaz a Chromium, ott a memóriaelőny kisebb is lehet.], ide: "tet-6")
#regi([7.6], [Lesz-⁠e a névegyezésnek fordításkor ellenőrzött változata a keretben, külső csomag nélkül?], ide: "tet-7")
#regi([8.6], [Kap-⁠e a keret olyan ellenőrzést, amely már fordításkor észreveszi a hiányzó állapotot?], ide: "tet-8")
#regi([9.6], [Kap-⁠e az esemény valaha név szerinti jogot, úgy, ahogyan a parancs?], ide: "tet-9")
#regi([10.6], [Windowson, a másik motorral, mekkorák ugyanezek az arányok?], ide: "tet-10")
#regi([11.6], [Mikor lesz a #kod("tauri-specta") kettes változatából stabil kiadás?], ide: "tet-11")
#regi([12.5], [Mennyire jellemzők ma, a kettes változatban, a túl tág jogosítványok? Széles körű felmérést nem találtam róla.], ide: "tet-12")
#regi([13.6], [Miért nyitott alapból a saját parancs? A 3.0 alfájában is az, bár ott már egyetlen engedély is lefedheti az összeset. Ez a végleges kiadásig még változhat.], ide: "tet-13")
#regi([14.5], [Bekerül-⁠e a navigáció tiltása a sablonba vagy a szabályzat leírásába?], ide: "tet-14")
#regi([15.6], [Lesz-⁠e a keretben olyan eszköz, amely a fölösleges engedélyt magától megmutatja?], ide: "tet-15")
#regi([16.6], [Mikor lehet rejtve induló ablakkal minden rendszeren villanásmentes a nyitás? Windowson és Linuxon ezt nem tudtam kipróbálni.], ide: "tet-16")
#regi([17.5], [Meddig marad a tálcaikon a linuxos asztalok alapértelmezett részén kívül?], ide: "tet-17")
#regi([18.5], [A mobil rendszereken az útvonal helyett tartalomcím jön.], ide: "tet-18")
#regi([18.6], [Mennyire marad közös a fájlkezelő kód a telefonra is szánt programokban?], ide: "tet-18")
#regi([19.6], [Hogyan lehetne magyar ragozást kezelni a beépített keresőben, külső szótár nélkül?], ide: "tet-19")
#regi([20.5], [Mikor lesz a mellékelt programok aláírása minden rendszeren a csomagoló dolga?], ide: "tet-20")
#regi([21.5], [Elterjed-⁠e az asztali programoknál az ellenőrzött, webcímhez kötött hivatkozás, ahogyan a telefonokon már szokás?], ide: "tet-21")
#regi([22.4], [Meddig csökkenthető a kibontott sablonok mennyisége? A hármas változat típustörölt futtatója épp ezt ígéri.], ide: "tet-22")
#regi([23.5], [Mikor lesz a WebKitGTK olyan könnyen mellékelhető, hogy az AppImage ne hízzon a sokszorosára?], ide: "tet-23")
#regi([24.5], [Lesz-⁠e olyan aláírás, amelyet magyar magánszemély is megfizethetően, felhőből kap Windowsra?], ide: "tet-24")
#regi([25.6], [Mikor kerül a jegyzék is aláírás alá, hogy a frissítés visszatartását is észre lehessen venni?], ide: "tet-25")
#regi([26.5], [Mikor lesz a Rust-csomagoknál is bizonyítható, hogy a letöltött kód a látható forrásból készült?], ide: "tet-26")
#regi([27.6], [Elkészül-⁠e valaha a teljes bővítménykészlet mobilra, vagy marad a közösségé?], ide: "tet-27")
#regi([28.5], [Hogyan lehetne fordításkor észrevenni, ha egy parancs a hatókörét nem ellenőrzi?], ide: "tet-28")
#regi([29.4], [Hogyan lehet a három motor rajzolási eltéréseit géppel, megbízhatóan észrevenni?], ide: "tet-29")
#regi([30.5], [Hogyan lehet a felhasználó gépén történt lassulásról tudomást szerezni úgy, hogy közben nem figyeljük meg őt?], ide: "tet-30")
#regi([31.5], [Mennyire lesz sima az út kettesről hármasra? Az átállító parancs ezt 2026 decemberében még nem tudja.], ide: "tet-31")
#regi([34.5], [Az öt kérdés, amelyet ez a fejezet feltett.], ide: "tet-34")
#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "H", ide: "fug-H")
#regi([1], [Apache Cordova: #emph[Goodbye PhoneGap.] 2020. augusztus 14. #link("https://cordova.apache.org/announcements/2020/08/14/goodbye-phonegap.html")[https:\/​\/​cordova.apache.org\/​announcements\/​2020\/​08\/​14\/​goodbye-phonegap.html]], cimke: "f1")
#regi([2], [Apple: #emph[Updates to runtime protection in macOS Sequoia.] 2024. augusztus 6. #link("https://developer.apple.com/news/?id=saqachfa")[https:\/​\/​developer.apple.com\/​news\/​?id=saqachfa]], cimke: "f2")
#regi([3], [Bernstein, D. J. – Duif, N. – Lange, T. – Schwabe, P. – Yang, B.-Y.: High-Speed High-Security Signatures. #emph[Journal of Cryptographic Engineering], 2 (2012) 2, 77–89. #link("https://doi.org/10.1007/s13389-012-0027-1")[doi~10\.1007\/​s13389-012-0027-1]], cimke: "f3")
#regi([4], [Bishop Fox: #emph[Beyond Electron. Attacking Alternative Desktop Application Frameworks.] #link("https://bishopfox.com/blog/beyond-electron-attacking-alternative-desktop-application-frameworks")[https:\/​\/​bishopfox.com\/​blog\/​beyond-electron-attacking-alternative-desktop-application-frameworks]], cimke: "f4")
#regi([5], [CA\/Browser Forum: #emph[Ballot CSC-31. Maximum Validity Reduction.] 2025. november 17. #link("https://cabforum.org/2025/11/17/ballot-csc-31-⁠maximum-validity-reduction")[https:\/​\/​cabforum.org\/​2025\/​11\/​17\/​ballot-csc-31-⁠maximum-validity-reduction]], cimke: "f5")
#regi([6], [Cappos, J. – Samuel, J. – Baker, S. – Hartman, J. H.: A Look in the Mirror. Attacks on Package Managers. #emph[ACM CCS], 2008, 565–574. #link("https://doi.org/10.1145/1455770.1455841")[doi~10\.1145\/​1455770.1455841]], cimke: "f6")
#regi([7], [CISA: #emph[Supply Chain Compromise of Third-Party tj-actions\/changed-files.] 2025. március 18. #link("https://www.cisa.gov/news-events/alerts/2025/03/18/supply-chain-compromise-third-party-github-action-cve-2025-30066")[https:\/​\/​www.cisa.gov\/​news-events\/​alerts\/​2025\/​03\/​18\/​supply-chain-compromise-third-party-github-action-cve-2025-30066]], cimke: "f7")
#regi([8], [CrabNebula: #emph[A New Star Forge Emerges.] #link("https://dev.to/crabnebula/crabnebula-a-new-star-forge-emerges-1b14")[https:\/​\/​dev.to\/​crabnebula\/​crabnebula-a-new-star-forge-emerges-1b14]], cimke: "f8")
#regi([9], [crates.io: a #kod("tauri") csomag kiadásai, a feltöltés napjával. #link("https://crates.io/crates/tauri/versions")[https:\/​\/​crates.io\/​crates\/​tauri\/​versions]], cimke: "f9")
#regi([10], [Electron: #emph[10 years of Electron.] #link("https://electronjs.org/blog/10-⁠years-of-electron")[https:\/​\/​electronjs.org\/​blog\/​10-⁠years-of-electron]], cimke: "f10")
#regi([11], [Hoffman, P. – Snell, J.: #emph[JSON Merge Patch.] RFC 7396, 2014. október. #link("https://www.rfc-editor.org/rfc/rfc7396")[https:\/​\/​www.rfc-editor.org\/​rfc\/​rfc7396]], cimke: "f11")
#regi([12], [Microsoft Edge: #emph[WebView2 general availability.] 2020. október 19. #link("https://blogs.windows.com/msedgedev/2020/10/19/edge-webview2-⁠general-availability/")[https:\/​\/​blogs.windows.com\/​msedgedev\/​2020\/​10\/​19\/​edge-webview2-⁠general-availability\/]], cimke: "f12")
#regi([13], [Microsoft: #emph[Introduction to HTML Applications (HTAs).] #link("https://learn.microsoft.com/en-us/previous-versions//ms536471(v=vs.85)")[https:\/​\/​learn.microsoft.com\/​en-us\/​previous-versions\/​\/​ms536471(v=vs.85)]], cimke: "f13")
#regi([14], [Microsoft: #emph[Quickstart. Set up Artifact Signing.] #link("https://learn.microsoft.com/en-us/azure/artifact-signing/quickstart")[https:\/​\/​learn.microsoft.com\/​en-us\/​azure\/​artifact-signing\/​quickstart]], cimke: "f14")
#regi([15], [Miller, R. B.: Response Time in Man-Computer Conversational Transactions. #emph[AFIPS Fall Joint Computer Conference], 1968, 267–277. #link("https://doi.org/10.1145/1476589.1476628")[doi~10\.1145\/​1476589.1476628]], cimke: "f15")
#regi([16], [Mozilla: #emph[Browser Compatibility Data.] #link("https://github.com/mdn/browser-compat-data")[https:\/​\/​github.com\/​mdn\/​browser-compat-data]], cimke: "f16")
#regi([17], [Nielsen, J.: #emph[Response Times. The 3 Important Limits.] Nielsen Norman Group. #link("https://www.nngroup.com/articles/response-times-3-⁠important-limits/")[https:\/​\/​www.nngroup.com\/​articles\/​response-times-3-⁠important-limits\/]], cimke: "f17")
#regi([18], [Ohm, M. – Plate, H. – Sykosch, A. – Meier, M.: Backstabber’s Knife Collection. A Review of Open Source Software Supply Chain Attacks. #emph[DIMVA], 2020, 23–43. #link("https://doi.org/10.1007/978-3-030-52683-2_2")[doi~10\.1007\/​978-3-030-52683-2\_2]], cimke: "f18")
#regi([19], [Radically Open Security: #emph[Penetration Test Report. Tauri v2.] Amszterdam, 2024. #link("https://github.com/tauri-apps/tauri/tree/dev/audits")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​tree\/​dev\/​audits]], cimke: "f19")
#regi([20], [Saltzer, J. H. – Schroeder, M. D.: The Protection of Information in Computer Systems. #emph[Proceedings of the IEEE], 63 (1975) 9, 1278–1308. #link("https://doi.org/10.1109/proc.1975.9939")[doi~10\.1109\/​proc.1975.9939]], cimke: "f20")
#regi([21], [Samuel, J. – Mathewson, N. – Cappos, J. – Dingledine, R.: Survivable Key Compromise in Software Update Systems. #emph[ACM CCS], 2010, 61–72. #link("https://doi.org/10.1145/1866307.1866315")[doi~10\.1145\/​1866307.1866315]], cimke: "f21")
#regi([22], [Tauri 2.13.1, forráskód: #kod("crates/", "tauri/", "src/", "app.", "rs"), a #kod("setup") függvény. #link("https://github.com/tauri-apps/tauri")[https:\/​\/​github.com\/​tauri-apps\/​tauri]], cimke: "f22")
#regi([23], [Tauri 2.13.1, forráskód: #kod("crates/", "tauri/", "src/", "webview/", "webview_", "window.", "rs"), a #kod("Webview", "Window", "Builder") leírása. #link("https://github.com/tauri-apps/tauri")[https:\/​\/​github.com\/​tauri-apps\/​tauri]], cimke: "f23")
#regi([24], [Tauri v2, leírás: #emph[App Size.] #link("https://v2.tauri.app/concept/size/")[https:\/​\/​v2.tauri.app\/​concept\/​size\/]], cimke: "f24")
#regi([25], [Tauri v2, leírás: #emph[AppImage.] #link("https://v2.tauri.app/distribute/appimage/")[https:\/​\/​v2.tauri.app\/​distribute\/​appimage\/]], cimke: "f25")
#regi([26], [Tauri v2, leírás: #emph[Calling the Frontend from Rust.] #link("https://v2.tauri.app/develop/calling-frontend/")[https:\/​\/​v2.tauri.app\/​develop\/​calling-frontend\/]], cimke: "f26")
#regi([27], [Tauri v2, leírás: #emph[Capabilities.] #link("https://v2.tauri.app/security/capabilities/")[https:\/​\/​v2.tauri.app\/​security\/​capabilities\/]], cimke: "f27")
#regi([28], [Tauri v2, leírás: #emph[Command Scopes.] #link("https://v2.tauri.app/security/scope/")[https:\/​\/​v2.tauri.app\/​security\/​scope\/]], cimke: "f28")
#regi([29], [Tauri v2, leírás: #emph[Configuration Files.] #link("https://v2.tauri.app/develop/configuration-files/")[https:\/​\/​v2.tauri.app\/​develop\/​configuration-files\/]], cimke: "f29")
#regi([30], [Tauri v2, leírás: #emph[Configuration.] #link("https://v2.tauri.app/reference/config/")[https:\/​\/​v2.tauri.app\/​reference\/​config\/]], cimke: "f30")
#regi([31], [Tauri v2, leírás: #emph[Content Security Policy (CSP).] #link("https://v2.tauri.app/security/csp/")[https:\/​\/​v2.tauri.app\/​security\/​csp\/]], cimke: "f31")
#regi([32], [Tauri v2, leírás: #emph[Deep Linking.] #link("https://v2.tauri.app/plugin/deep-linking/")[https:\/​\/​v2.tauri.app\/​plugin\/​deep-linking\/]], cimke: "f32")
#regi([33], [Tauri v2, leírás: #emph[Google Play.] #link("https://v2.tauri.app/distribute/google-play/")[https:\/​\/​v2.tauri.app\/​distribute\/​google-play\/]], cimke: "f33")
#regi([34], [Tauri v2, leírás: #emph[HTTP Client.] #link("https://v2.tauri.app/plugin/http-client/")[https:\/​\/​v2.tauri.app\/​plugin\/​http-client\/]], cimke: "f34")
#regi([35], [Tauri v2, leírás: #emph[Linux Graphics.] #link("https://v2.tauri.app/develop/debug/linux-graphics/")[https:\/​\/​v2.tauri.app\/​develop\/​debug\/​linux-graphics\/]], cimke: "f35")
#regi([36], [Tauri v2, leírás: #emph[macOS Application Bundle.] #link("https://v2.tauri.app/distribute/macos-application-bundle/")[https:\/​\/​v2.tauri.app\/​distribute\/​macos-application-bundle\/]], cimke: "f36")
#regi([37], [Tauri v2, leírás: #emph[macOS Code Signing.] #link("https://v2.tauri.app/distribute/sign/macos/")[https:\/​\/​v2.tauri.app\/​distribute\/​sign\/​macos\/]], cimke: "f37")
#regi([38], [Tauri v2, leírás: #emph[Plugin Development.] #link("https://v2.tauri.app/develop/plugins/")[https:\/​\/​v2.tauri.app\/​develop\/​plugins\/]], cimke: "f38")
#regi([39], [Tauri v2, leírás: #emph[Prerequisites.] #link("https://v2.tauri.app/start/prerequisites/")[https:\/​\/​v2.tauri.app\/​start\/​prerequisites\/]], cimke: "f39")
#regi([40], [Tauri v2, leírás: #emph[Process Model.] #link("https://v2.tauri.app/concept/process-model/")[https:\/​\/​v2.tauri.app\/​concept\/​process-model\/]], cimke: "f40")
#regi([41], [Tauri v2, leírás: #emph[Security.] #link("https://v2.tauri.app/security/")[https:\/​\/​v2.tauri.app\/​security\/]], cimke: "f41")
#regi([42], [Tauri v2, leírás: #emph[State Management.] #link("https://v2.tauri.app/develop/state-management/")[https:\/​\/​v2.tauri.app\/​develop\/​state-management\/]], cimke: "f42")
#regi([43], [Tauri v2, leírás: #emph[Tauri Architecture.] #link("https://v2.tauri.app/concept/architecture/")[https:\/​\/​v2.tauri.app\/​concept\/​architecture\/]], cimke: "f43")
#regi([44], [Tauri v2, leírás: #emph[Trademark Guidelines.] #link("https://v2.tauri.app/about/trademark/")[https:\/​\/​v2.tauri.app\/​about\/​trademark\/]], cimke: "f44")
#regi([45], [Tauri v2, leírás: #emph[Updater.] #link("https://v2.tauri.app/plugin/updater/")[https:\/​\/​v2.tauri.app\/​plugin\/​updater\/]], cimke: "f45")
#regi([46], [Tauri v2, leírás: #emph[Upgrade from Tauri 1.0.] #link("https://v2.tauri.app/start/migrate/from-tauri-1/")[https:\/​\/​v2.tauri.app\/​start\/​migrate\/​from-tauri-1\/]], cimke: "f46")
#regi([47], [Tauri v2, leírás: #emph[WebDriver.] #link("https://v2.tauri.app/develop/tests/webdriver/")[https:\/​\/​v2.tauri.app\/​develop\/​tests\/​webdriver\/]], cimke: "f47")
#regi([48], [Tauri v2, leírás: #emph[Webview Versions.] #link("https://v2.tauri.app/reference/webview-versions/")[https:\/​\/​v2.tauri.app\/​reference\/​webview-versions\/]], cimke: "f48")
#regi([49], [Tauri v2, leírás: #emph[What is Tauri?] #link("https://v2.tauri.app/start/")[https:\/​\/​v2.tauri.app\/​start\/]], cimke: "f49")
#regi([50], [Tauri v2, leírás: #emph[Window Customization.] #link("https://v2.tauri.app/learn/window-customization/")[https:\/​\/​v2.tauri.app\/​learn\/​window-customization\/]], cimke: "f50")
#regi([51], [Tauri v2, leírás: #emph[Window Menu.] #link("https://v2.tauri.app/learn/window-menu/")[https:\/​\/​v2.tauri.app\/​learn\/​window-menu\/]], cimke: "f51")
#regi([52], [Tauri v2, leírás: #emph[Windows Code Signing.] #link("https://v2.tauri.app/distribute/sign/windows/")[https:\/​\/​v2.tauri.app\/​distribute\/​sign\/​windows\/]], cimke: "f52")
#regi([53], [Tauri v2, leírás: #emph[Windows Installer.] #link("https://v2.tauri.app/distribute/windows-installer/")[https:\/​\/​v2.tauri.app\/​distribute\/​windows-installer\/]], cimke: "f53")
#regi([54], [Tauri v3 (alfa), leírás: #emph[Upgrade to Tauri 3.0 Alpha] és #emph[Chromium Embedded Framework.] #link("https://v3.tauri.app/start/migrate/from-tauri-2/")[https:\/​\/​v3.tauri.app\/​start\/​migrate\/​from-tauri-2\/]], cimke: "f54")
#regi([55], [Tauri, biztonsági közlemény: #emph[iFrames Bypass Origin Checks for Tauri API Access Control.] 2024. május 23. #link("https://github.com/tauri-apps/tauri/security/advisories/GHSA-57fm-592m-34r7")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​security\/​advisories\/​GHSA-57fm-592m-34r7]], cimke: "f55")
#regi([56], [Tauri, biztonsági közlemény: #emph[Improper Default FS Permission Hardening.] 2026. augusztus 31. #link("https://github.com/tauri-apps/plugins-workspace/security/advisories/GHSA-9g54-6x48-9vpw")[https:\/​\/​github.com\/​tauri-apps\/​plugins-workspace\/​security\/​advisories\/​GHSA-9g54-6x48-9vpw]], cimke: "f56")
#regi([57], [Tauri, biztonsági közlemény: #emph[Improper Scope Validation in the open Endpoint of tauri-plugin-shell.] 2025. április 2. #link("https://github.com/tauri-apps/plugins-workspace/security/advisories/GHSA-c9pr-q8gx-3mgp")[https:\/​\/​github.com\/​tauri-apps\/​plugins-workspace\/​security\/​advisories\/​GHSA-c9pr-q8gx-3mgp]], cimke: "f57")
#regi([58], [Tauri, biztonsági közlemény: #emph[Improper Tauri IPC Access Control for Fetch Command.] 2026. szeptember 26. #link("https://github.com/tauri-apps/tauri/security/advisories/GHSA-w28w-mhc8-⁠qvjv")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​security\/​advisories\/​GHSA-w28w-mhc8-⁠qvjv]], cimke: "f58")
#regi([59], [Tauri, biztonsági közlemény: #emph[Open Redirect Possibly Exposes IPC to External Sites.] 2023. május 3. #link("https://github.com/tauri-apps/tauri/security/advisories/GHSA-4wm2-⁠cwcf-wwvp")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​security\/​advisories\/​GHSA-4wm2-⁠cwcf-wwvp]], cimke: "f59")
#regi([60], [Tauri, biztonsági közlemény: #emph[Origin Confusion Allows Remote Pages to Invoke Local-Only IPC Commands.] 2026. május 6. #link("https://github.com/tauri-apps/tauri/security/advisories/GHSA-7gmj-67g7-⁠phm9")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​security\/​advisories\/​GHSA-7gmj-67g7-⁠phm9]], cimke: "f60")
#regi([61], [Tauri, biztonsági közlemény: #emph[Regression on Filesystem Scope Checks for Dotfiles on Linux and macOS.] 2023. június 21. #link("https://github.com/tauri-apps/tauri/security/advisories/GHSA-wmff-grcw-jcfm")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​security\/​advisories\/​GHSA-wmff-grcw-jcfm]], cimke: "f61")
#regi([62], [Tauri, biztonsági közlemény: #emph[The Filesystem Scope Glob Pattern is too Permissive.] 2022. december 22. #link("https://github.com/tauri-apps/tauri/security/advisories/GHSA-6mv3-⁠wm7j-h4w5")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​security\/​advisories\/​GHSA-6mv3-⁠wm7j-h4w5]], cimke: "f62")
#regi([63], [Tauri, biztonsági közlemény: #emph[Updater Private Keys Possibly Leaked via Vite Environment Variables.] 2023. október 19. #link("https://github.com/tauri-apps/tauri/security/advisories/GHSA-2rcp-jvr4-⁠r259")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​security\/​advisories\/​GHSA-2rcp-jvr4-⁠r259]], cimke: "f63")
#regi([64], [Tauri, közlemény: #emph[Announcing Tauri 2.12.] 2026. szeptember 26. #link("https://v2.tauri.app/blog/tauri-2.12/")[https:\/​\/​v2.tauri.app\/​blog\/​tauri-2.12\/]], cimke: "f64")
#regi([65], [Tauri, közlemény: #emph[Announcing Tauri 2.13.] 2026. december 7. #link("https://v2.tauri.app/blog/tauri-2.13/")[https:\/​\/​v2.tauri.app\/​blog\/​tauri-2.13\/]], cimke: "f65")
#regi([66], [Tauri, közlemény: #emph[Experimental Tauri Verso Integration.] 2025. március 17. #link("https://v2.tauri.app/blog/tauri-verso-integration/")[https:\/​\/​v2.tauri.app\/​blog\/​tauri-verso-integration\/]], cimke: "f66")
#regi([67], [Tauri, közlemény: #emph[Rust Security Advisory CVE-2024-24576.] 2024. április 10. #link("https://v2.tauri.app/blog/cve-2024-24576/")[https:\/​\/​v2.tauri.app\/​blog\/​cve-2024-24576\/]], cimke: "f67")
#regi([68], [Tauri, közlemény: #emph[Tauri 1.0 Release.] 2022. június 19. #link("https://v2.tauri.app/blog/tauri-1-0/")[https:\/​\/​v2.tauri.app\/​blog\/​tauri-1-0\/]], cimke: "f68")
#regi([69], [Tauri, közlemény: #emph[Tauri 2.0 Release Candidate.] 2024. augusztus 1. #link("https://v2.tauri.app/blog/tauri-2-0-0-⁠release-candidate/")[https:\/​\/​v2.tauri.app\/​blog\/​tauri-2-0-0-⁠release-candidate\/]], cimke: "f69")
#regi([70], [Tauri, közlemény: #emph[Tauri 2.0 Stable Release.] 2024. október 2. #link("https://v2.tauri.app/blog/tauri-20/")[https:\/​\/​v2.tauri.app\/​blog\/​tauri-20\/]], cimke: "f70")
#regi([71], [Tauri, közlemény: #emph[Tauri Programme Turns 1 and Board Elections.] 2022. július 12. #link("https://v2.tauri.app/blog/tauri-programme-turns-1-⁠and-board-elections/")[https:\/​\/​v2.tauri.app\/​blog\/​tauri-programme-turns-1-⁠and-board-elections\/]], cimke: "f71")
#regi([72], [Tauri: a #kod("tauri") csomag változásnaplója (CHANGELOG). #link("https://github.com/tauri-apps/tauri/blob/dev/crates/tauri/CHANGELOG.md")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​blob\/​dev\/​crates\/​tauri\/​CHANGELOG.md]], cimke: "f72")
#regi([73], [Tauri: a bemutatkozó lap (#kod("README.md")) változatai, 2019–2022. #link("https://github.com/tauri-apps/tauri/commits/dev/README.md")[https:\/​\/​github.com\/​tauri-apps\/​tauri\/​commits\/​dev\/​README.md]], cimke: "f73")
#regi([74], [Tauri: a hivatalos leírás tára, nyelvenként egy mappával. #link("https://github.com/tauri-apps/tauri-docs")[https:\/​\/​github.com\/​tauri-apps\/​tauri-docs]], cimke: "f74")
#regi([75], [Tauri: #emph[Branding and Rebranding.] 2019. szeptember 14. #link("https://dev.to/tauri/branding-and-rebranding-1mmo")[https:\/​\/​dev.to\/​tauri\/​branding-and-rebranding-1mmo]], cimke: "f75")
#regi([76], [Thompson, C.: How Rust went from a side project to the world’s most-loved programming language. #emph[MIT Technology Review], 2023. február 14. #link("https://www.technologyreview.com/2023/02/14/1067869/rust-worlds-fastest-growing-programming-language/")[https:\/​\/​www.technologyreview.com\/​2023\/​02\/​14\/​1067869\/​rust-worlds-fastest-growing-programming-language\/]], cimke: "f76")
#regi([77], [Thompson, K.: Reflections on Trusting Trust. #emph[Communications of the ACM], 27 (1984) 8, 761–763. #link("https://doi.org/10.1145/358198.358210")[doi~10\.1145\/​358198.358210]], cimke: "f77")
#regi([78], [Verso: a lezárt tár ismertetője. #link("https://github.com/versotile-org/verso")[https:\/​\/​github.com\/​versotile-org\/​verso]], cimke: "f78")
#regi([79], [WebKit: #emph[Tracking Prevention in WebKit.] #link("https://webkit.org/tracking-prevention/")[https:\/​\/​webkit.org\/​tracking-prevention\/]], cimke: "f79")
#regi([80], [Weichselbaum, L. – Spagnuolo, M. – Lekies, S. – Janc, A.: CSP Is Dead, Long Live CSP! On the Insecurity of Whitelists and the Future of Content Security Policy. #emph[ACM CCS], 2016, 1376–1387. #link("https://doi.org/10.1145/2976749.2978363")[doi~10\.1145\/​2976749.2978363]], cimke: "f80")
#regi([81], [Zhao, Ch.: #emph[The Evolution of Electron.] NodeFest, 2016. #link("https://speakerdeck.com/zcbenz/evolution-of-electron-nodefest-2016")[https:\/​\/​speakerdeck.com\/​zcbenz\/​evolution-of-electron-nodefest-2016]], cimke: "f81")
== Amit még érdemes elolvasni
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Nichols, C. – Klabnik, S. és mtsai: #emph[The Rust Programming Language.] A nyelv ingyenes, hivatalos tankönyve. Az első tíz fejezete elég ahhoz, hogy a Cédula magját olvasni tudd. #link("https://doc.rust-lang.org/book/")[https:\/​\/​doc.rust-lang.org\/​book\/]])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Card, S. K. – Robertson, G. G. – Mackinlay, J. D.: The Information Visualizer, an Information Workspace. #emph[ACM CHI], 1991, 181–186. #link("https://doi.org/10.1145/108844.108874")[doi~10\.1145\/​108844.108874]. A három válaszidő-határ, amelyre a harmincadik fejezet épül.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Dennis, J. B. – Van Horn, E. C.: Programming Semantics for Multiprogrammed Computations. #emph[Communications of the ACM], 9 (1966) 3, 143–155. #link("https://doi.org/10.1145/365230.365252")[doi~10\.1145\/​365230.365252]. Itt szerepel először a capability szó abban az értelemben, ahogyan a Tauri használja.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Reis, Ch. – Barth, A. – Pizano, C.: Browser Security. Lessons from Google Chrome. #emph[Communications of the ACM], 52 (2009) 8, 45–49. #link("https://doi.org/10.1145/1536616.1536634")[doi~10\.1145\/​1536616.1536634]. Miért külön folyamat a lap.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Xu, H. és mtsai: Memory-Safety Challenge Considered Solved? An In-Depth Study with All Rust CVEs. #emph[ACM TOSEM], 31 (2022) 1. #link("https://doi.org/10.1145/3466642")[doi~10\.1145\/​3466642]. Mit véd meg a Rust, és mit nem.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Georgiev, M. – Jana, S. – Shmatikov, V.: Breaking and Fixing Origin-Based Access Control in Hybrid Web\/Mobile Application Frameworks. #emph[NDSS], 2014. #link("https://doi.org/10.14722/ndss.2014.23323")[doi~10\.14722\/​ndss.2014.23323]. Ugyanaz a hiba tíz évvel korábban, telefonon.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Luhmann, N.: Kommunikation mit Zettelkästen. #emph[Öffentliche Meinung und sozialer Wandel], 1981, 222–228. #link("https://doi.org/10.1007/978-3-322-87749-9_19")[doi~10\.1007\/​978-3-322-87749-9\_19]. Aki a Cédula után az igazi cédulákról is olvasna.])))
#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók, a cím a kép saját oldalára visz. A többi ábra ehhez a könyvhöz készült.], jel: "I", ide: "fug-I")
#regi([1.1], [#link("https://commons.wikimedia.org/wiki/File:Kew_Gardens_Palm_House,_London_-_July_2009.jpg")[#emph[Kew Gardens Palm House, London - July 2009]], Diliff, CC BY-SA 3.0.], ide: "kep-1.1")
#regi([1.3], [#link("https://commons.wikimedia.org/wiki/File:Palms_in_Palm_House_atrium.jpg")[#emph[Palms in Palm House atrium]], Daniel Case, CC BY-SA 3.0.], ide: "kep-1.3")
#regi([2.1], [#link("https://commons.wikimedia.org/wiki/File:First_Web_Server.jpg")[#emph[First Web Server]], Coolcaesar, CC BY-SA 3.0.], ide: "kep-2.1")
#regi([2.2], [#link("https://commons.wikimedia.org/wiki/File:Hyades_cluster.jpg")[#emph[Hyades cluster]], NASA, ESA, and STScI, CC BY 4.0.], ide: "kep-2.2")
#regi([2.3], [#link("https://commons.wikimedia.org/wiki/File:Sidney_Hall_-_Urania%27s_Mirror_-_Taurus.jpg")[#emph[Sidney Hall - Urania’s Mirror - Taurus]], Sidney Hall \/ Adam Cuerden, közkincs.], ide: "kep-2.3")
#regi([3.1], [#link("https://commons.wikimedia.org/wiki/File:Brooklyn_Glass_(32606)a.jpg")[#emph[Brooklyn Glass (32606)a]], Rhododendrites, CC BY-SA 4.0.], ide: "kep-3.1")
#regi([6.2], [#link("https://commons.wikimedia.org/wiki/File:Alte_Dezimalwaage.JPG")[#emph[Alte Dezimalwaage]], Hawobo, CC BY-SA 3.0 de.], ide: "kep-6.2")
#regi([7.2], [#link("https://commons.wikimedia.org/wiki/File:Morsetaste.jpg")[#emph[Morsetaste]], Hp.Baumeler, CC BY-SA 4.0.], ide: "kep-7.2")
#regi([7.3], [#link("https://commons.wikimedia.org/wiki/File:Prague_main_post_office.JPG")[#emph[Prague main post office]], Diligent, közkincs.], ide: "kep-7.3")
#regi([9.1], [#link("https://commons.wikimedia.org/wiki/File:Microcosm_of_London_Plate_063_-_The_Post_Office.jpg")[#emph[Microcosm of London Plate 063 - The Post Office]], Thomas Rowlandson és Augustus Charles Pugin nyomán, közkincs.], ide: "kep-9.1")
#regi([9.2], [#link("https://commons.wikimedia.org/wiki/File:Offutt_Air_Force_Base_operator.jpg")[#emph[Offutt Air Force Base operator]], az Egyesült Államok légiereje, közkincs.], ide: "kep-9.2")
#regi([10.2], [#link("https://commons.wikimedia.org/wiki/File:Cahors_pont_Valentre_vgen.jpg")[#emph[Cahors pont Valentre vgen]], Accrochoc, CC BY-SA 3.0.], ide: "kep-10.2")
#regi([10.3], [#link("https://commons.wikimedia.org/wiki/File:Umgeni_River_Bridge_Load_Test.jpg")[#emph[Umgeni River Bridge Load Test]], ismeretlen szerző, közkincs.], ide: "kep-10.3")
#regi([10.5], [#link("https://commons.wikimedia.org/wiki/File:Louis_Moinet%27s_%22Compteur_de_Tierces%22.jpg")[#emph[Louis Moinet’s "Compteur de Tierces"]], LouisMoinet, CC BY-SA 3.0.], ide: "kep-10.5")
#regi([11.1], [#link("https://commons.wikimedia.org/wiki/File:Alan_ILO_1927_195A.jpg")[#emph[Alan ILO 1927 195A]], International Labour Organisation, közkincs.], ide: "kep-11.1")
#regi([12.1], [#link("https://commons.wikimedia.org/wiki/File:Monmouth_-_Monnow_Bridge.jpg")[#emph[Monmouth - Monnow Bridge]], Bob Crowther, CC BY 2.0.], ide: "kep-12.1")
#regi([12.3], [#link("https://commons.wikimedia.org/wiki/File:WinonaSavingsBankVault.JPG")[#emph[WinonaSavingsBankVault]], Jonathunder, CC BY-SA 3.0.], ide: "kep-12.3")
#regi([13.1], [#link("https://commons.wikimedia.org/wiki/File:Arabic_papyrus_with_an_exit_permit,_dated_January_24,_722_CE,_pointing_to_the_regulation_of_travel_activities._From_Hermopolis_Magna,_Egypt.jpg")[#emph[Arabic papyrus with an exit permit, dated January 24, 722 CE, pointing to the regulation of travel activities. From Hermopolis Magna, Egypt]], Osama Shukir Muhammed Amin FRCP(Glasg), közkincs.], ide: "kep-13.1")
#regi([13.3], [#link("https://commons.wikimedia.org/wiki/File:First_Japanese_passport_1866.jpg")[#emph[First Japanese passport 1866]], World Imaging, CC BY-SA 3.0.], ide: "kep-13.3")
#regi([14.1], [#link("https://commons.wikimedia.org/wiki/File:NYCS_museum_turnstiles.jpg")[#emph[NYCS museum turnstiles]], Russell Bernice, CC BY 2.0.], ide: "kep-14.1")
#regi([14.2], [#link("https://commons.wikimedia.org/wiki/File:STS-103_closing_the_airlock.jpg")[#emph[STS-103 closing the airlock]], NASA, közkincs.], ide: "kep-14.2")
#regi([15.1], [#link("https://commons.wikimedia.org/wiki/File:Fiat_500_Crash_Test_(Torino_Museo_Nazionale_Automobile_).jpg")[#emph[Fiat 500 Crash Test (Torino Museo Nazionale Automobile )]], Pava, CC BY-SA 3.0 it.], ide: "kep-15.1")
#regi([15.3], [#link("https://commons.wikimedia.org/wiki/File:Double_slip_at_Munich_central.jpg")[#emph[Double slip at Munich central]], Björn Laczay aka dustpuppy, CC BY 2.0.], ide: "kep-15.3")
#regi([18.1], [#link("https://commons.wikimedia.org/wiki/File:Old_kardex_file_cabinet.jpg")[#emph[Old kardex file cabinet]], Pete Birkinshaw, CC BY 2.0.], ide: "kep-18.1")
#regi([19.1], [#link("https://commons.wikimedia.org/wiki/File:Houghton_GC6.P6904.689d_-_Placcius,_154.jpg")[#emph[Houghton GC6.P6904.689d - Placcius, 154]], Vincent Placcius (author), közkincs.], ide: "kep-19.1")
#regi([19.3], [#link("https://commons.wikimedia.org/wiki/File:Card_Division_of_the_Library_of_Congress_3c18631u_original.jpg")[#emph[Card Division of the Library of Congress 3c18631u original]], ismeretlen szerző, közkincs.], ide: "kep-19.3")
#regi([19.4], [#link("https://commons.wikimedia.org/wiki/File:Mundaneum_Tir%C3%A4ng_Karteikaarten.jpg")[#emph[Mundaneum Tiräng Karteikaarten]], Zinneke, CC BY-SA 3.0.], ide: "kep-19.4")
#regi([20.1], [#link("https://commons.wikimedia.org/wiki/File:NSU_601_OSL_Steib.jpg")[#emph[NSU 601 OSL Steib]], J.-H. Janßen, CC0, közkincsnek ajánlva.], ide: "kep-20.1")
#regi([22.1], [#link("https://commons.wikimedia.org/wiki/File:Gussmetallschmelze.jpg")[#emph[Gussmetallschmelze]], H005, közkincs.], ide: "kep-22.1")
#regi([22.3], [#link("https://commons.wikimedia.org/wiki/File:8-inch_floppy_disk_-_IZOT,_Bulgaria.jpg")[#emph[8-inch floppy disk - IZOT, Bulgaria]], Vassia Atanassova - Spiritia, CC BY-SA 4.0.], ide: "kep-22.3")
#regi([22.5], [#link("https://commons.wikimedia.org/wiki/File:A_Foundryman,_Daniel_Albert_Wehrschmidt,_1899.jpg")[#emph[A Foundryman, Daniel Albert Wehrschmidt, 1899]], Daniel A. Wehrschmidt, közkincs.], ide: "kep-22.5")
#regi([23.1], [#link("https://commons.wikimedia.org/wiki/File:Line3174_-_Shipping_Containers_at_the_terminal_at_Port_Elizabeth,_New_Jersey_-_NOAA.jpg")[#emph[Line3174 - Shipping Containers at the terminal at Port Elizabeth, New Jersey - NOAA]], Captain Albert E. Theberge, NOAA Corps (ret.), közkincs.], ide: "kep-23.1")
#regi([23.2], [#link("https://commons.wikimedia.org/wiki/File:MAERSK_MC_KINNEY_M%C3%96LLER_%26_MARSEILLE_MAERSK_(48694054418).jpg")[#emph[MAERSK MC KINNEY MÖLLER & MARSEILLE MAERSK (48694054418)]], kees torn, CC BY-SA 2.0.], ide: "kep-23.2")
#regi([24.1], [#link("https://commons.wikimedia.org/wiki/File:Cylinder_seal_Shamash_Louvre_AO9132.jpg")[#emph[Cylinder seal Shamash Louvre AO9132]], ismeretlen szerző, közkincs.], ide: "kep-24.1")
#regi([24.3], [#link("https://commons.wikimedia.org/wiki/File:Sealing_wax_on_letters.jpg")[#emph[Sealing wax on letters]], Simon A. Eugster, CC BY-SA 3.0.], ide: "kep-24.3")
#regi([25.1], [#link("https://commons.wikimedia.org/wiki/File:%27Lucky_Lady_II%22_being_refuelled_by_B-29M_45-21708_061215-F-1234S-002.jpg")[#emph[‘Lucky Lady II" being refuelled by B-29M 45-21708 061215-F-1234S-002]], az Egyesült Államok légiereje, közkincs.], ide: "kep-25.1")
#regi([26.1], [#link("https://commons.wikimedia.org/wiki/File:Ford_assembly_line_-_1913_(restored).jpg")[#emph[Ford assembly line - 1913 (restored)]], ismeretlen szerző, közkincs.], ide: "kep-26.1")
#regi([26.3], [#link("https://commons.wikimedia.org/wiki/File:Intermodal_train_01.jpg")[#emph[Intermodal train 01]], Wikideas1, CC0, közkincsnek ajánlva.], ide: "kep-26.3")
#regi([27.1], [#link("https://commons.wikimedia.org/wiki/File:HTC_Dream_flipside.jpg")[#emph[HTC Dream flipside]], Marcus Sümnick, CC BY 3.0.], ide: "kep-27.1")
#regi([28.1], [#link("https://commons.wikimedia.org/wiki/File:Glazier_tools.JPG")[#emph[Glazier tools]], Hans Bernhard (Schnobby), CC BY-SA 3.0.], ide: "kep-28.1")
#regi([29.1], [#link("https://commons.wikimedia.org/wiki/File:Mary_Jackson_in_a_wind_tunnel_with_a_model_at_NASA_Langley.jpg")[#emph[Mary Jackson in a wind tunnel with a model at NASA Langley]], Adam Cuerden, közkincs.], ide: "kep-29.1")
#regi([30.1], [#link("https://commons.wikimedia.org/wiki/File:First_Computer_Bug,_1947.jpg")[#emph[First Computer Bug, 1947]], Naval Surface Warfare Center, Dahlgren, közkincs.], ide: "kep-30.1")
#regi([31.1], [#link("https://commons.wikimedia.org/wiki/File:Belleview-Biltmore-Hotel-Relocation.jpg")[#emph[Belleview-Biltmore-Hotel-Relocation]], Wolfe House & Building Movers, CC BY-SA 3.0.], ide: "kep-31.1")
#regi([31.2], [#link("https://commons.wikimedia.org/wiki/File:Hydrolic_dollies_relocate_house_in_Newark,_Delaware.jpg")[#emph[Hydrolic dollies relocate house in Newark, Delaware]], Wolfe House & Building Movers, CC BY-SA 1.0.], ide: "kep-31.2")
#regi([34.1], [#link("https://commons.wikimedia.org/wiki/File:Europa_Point_Lighthouse.jpg")[#emph[Europa Point Lighthouse]], Einaz80, CC BY-SA 4.0.], ide: "kep-34.1")
#tabla([Az ábrák adatai], ([ábra], [adat], [forrás és licenc],), (([első előzék: a Bika csillagképe], [csillagok helye, fényessége, színe, távolsága], [Bright Star Catalogue, 5. kiadás (Hoffleit és Warren, 1991); Hipparcos-katalógus (ESA, 1997). Nyilvános kutatási adat.],), ([hátsó előzék és a 22. fejezet összetétel-ábrája], [a Cédula gépi kódja csomagonként], [saját mérés, cargo-bloat 0.12.1],), ([kiadások és közlemények (2., 15. fejezet)], [a kiadások napja, a közlemények napja és súlya], [crates.io, GitHub Security Advisories. Nyilvános adat.],), ([bővítmények (27. fejezet)], [melyik rendszeren mit tud], [a hivatalos bővítmények adatlapja, tauri-apps\/plugins-workspace, MIT vagy Apache 2.0],), ([sebesség, méret, memória, szálak], [a könyv mérései], [saját mérés, F függelék],),), (32.10, 31.61, 62.29,), egyben: true)

== Licencek
CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk. A licencek szövege: creativecommons.org\/licenses.
#nagycim("Név- és tárgymutató", none, jel: "J", ide: "fug-J")
#mutato(([Ablakcímke #link((page: 87, x: 0pt, y: 0pt))[87], #link((page: 105, x: 0pt, y: 0pt))[105–106], #link((page: 215, x: 0pt, y: 0pt))[215]], [Ablaknyitás, lefagyás #link((page: 104, x: 0pt, y: 0pt))[104], #link((page: 112, x: 0pt, y: 0pt))[112], #link((page: 191, x: 0pt, y: 0pt))[191]], [Ad hoc aláírás #link((page: 150, x: 0pt, y: 0pt))[150]], [Adatbázis #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 45, x: 0pt, y: 0pt))[45], #link((page: 119, x: 0pt, y: 0pt))[119–121], #link((page: 124, x: 0pt, y: 0pt))[124–125], #link((page: 201, x: 0pt, y: 0pt))[201–202]], [Aláírás #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 149, x: 0pt, y: 0pt))[149–154], #link((page: 157, x: 0pt, y: 0pt))[157–158]], [Alapjogok (default) #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 27, x: 0pt, y: 0pt))[27], #link((page: 33, x: 0pt, y: 0pt))[33], #link((page: 71, x: 0pt, y: 0pt))[71], #link((page: 82, x: 0pt, y: 0pt))[82], #link((page: 86, x: 0pt, y: 0pt))[86], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 196, x: 0pt, y: 0pt))[196]], [Állapot #link((page: 41, x: 0pt, y: 0pt))[41], #link((page: 43, x: 0pt, y: 0pt))[43], #link((page: 46, x: 0pt, y: 0pt))[46], #link((page: 49, x: 0pt, y: 0pt))[49], #link((page: 51, x: 0pt, y: 0pt))[51–53], #link((page: 56, x: 0pt, y: 0pt))[56–57]], [Android #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 169, x: 0pt, y: 0pt))[169], #link((page: 171, x: 0pt, y: 0pt))[171–173], #link((page: 210, x: 0pt, y: 0pt))[210]], [App Store #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 145, x: 0pt, y: 0pt))[145]], [AppImage #link((page: 144, x: 0pt, y: 0pt))[144–145], #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 152, x: 0pt, y: 0pt))[152]], [AppManifest #link((page: 81, x: 0pt, y: 0pt))[81], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 205, x: 0pt, y: 0pt))[205]], [Artifact Signing #link((page: 151, x: 0pt, y: 0pt))[151]], [Árva folyamat #link((page: 129, x: 0pt, y: 0pt))[129]], [Asset protokoll #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 65, x: 0pt, y: 0pt))[65], #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 172, x: 0pt, y: 0pt))[172]], [Átállás #link((page: 58, x: 0pt, y: 0pt))[58], #link((page: 168, x: 0pt, y: 0pt))[168], #link((page: 195, x: 0pt, y: 0pt))[195–197], #link((page: 199, x: 0pt, y: 0pt))[199], #link((page: 209, x: 0pt, y: 0pt))[209], #link((page: 217, x: 0pt, y: 0pt))[217]], [Berners-Lee, Tim #link((page: 17, x: 0pt, y: 0pt))[17]], [Bishop Fox #link((page: 77, x: 0pt, y: 0pt))[77]], [Bővítmény #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 97, x: 0pt, y: 0pt))[97], #link((page: 134, x: 0pt, y: 0pt))[134], #link((page: 175, x: 0pt, y: 0pt))[175], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 217, x: 0pt, y: 0pt))[217]], [cargo audit #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 165, x: 0pt, y: 0pt))[165–166]], [cargo deny #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 219, x: 0pt, y: 0pt))[219]], [Cédula (mintaprogram) #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 49, x: 0pt, y: 0pt))[49], #link((page: 63, x: 0pt, y: 0pt))[63], #link((page: 70, x: 0pt, y: 0pt))[70], #link((page: 86, x: 0pt, y: 0pt))[86], #link((page: 103, x: 0pt, y: 0pt))[103], #link((page: 109, x: 0pt, y: 0pt))[109], #link((page: 140, x: 0pt, y: 0pt))[140], #link((page: 150, x: 0pt, y: 0pt))[150]], [CEF #link((page: 209, x: 0pt, y: 0pt))[209]], [Célhármas #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 215, x: 0pt, y: 0pt))[215], #link((page: 218, x: 0pt, y: 0pt))[218]], [Chromium #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 22, x: 0pt, y: 0pt))[22–23], #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 207, x: 0pt, y: 0pt))[207], #link((page: 209, x: 0pt, y: 0pt))[209]], [Cordova, PhoneGap #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 212, x: 0pt, y: 0pt))[212]], [CORS #link((page: 131, x: 0pt, y: 0pt))[131], #link((page: 207, x: 0pt, y: 0pt))[207]], [CrabNebula #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 212, x: 0pt, y: 0pt))[212]], [Csatorna #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 15, x: 0pt, y: 0pt))[15], #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 54, x: 0pt, y: 0pt))[54–55], #link((page: 58, x: 0pt, y: 0pt))[58–59], #link((page: 65, x: 0pt, y: 0pt))[65], #link((page: 186, x: 0pt, y: 0pt))[186]], [Csomagoló #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 25, x: 0pt, y: 0pt))[25–28], #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 127, x: 0pt, y: 0pt))[127], #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 146, x: 0pt, y: 0pt))[146]], [DMG #link((page: 145, x: 0pt, y: 0pt))[145–146], #link((page: 218, x: 0pt, y: 0pt))[218]], [Ed25519 #link((page: 158, x: 0pt, y: 0pt))[158]], [Egy példány #link((page: 134, x: 0pt, y: 0pt))[134–135], #link((page: 223, x: 0pt, y: 0pt))[223]], [Ékezet nélküli keresés #link((page: 121, x: 0pt, y: 0pt))[121–122], #link((page: 125, x: 0pt, y: 0pt))[125]], [Electron #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 35, x: 0pt, y: 0pt))[35–37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 66, x: 0pt, y: 0pt))[66], #link((page: 139, x: 0pt, y: 0pt))[139], #link((page: 198, x: 0pt, y: 0pt))[198], #link((page: 226, x: 0pt, y: 0pt))[226]], [Elkülönítés #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 64, x: 0pt, y: 0pt))[64–66], #link((page: 93, x: 0pt, y: 0pt))[93–95], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 215, x: 0pt, y: 0pt))[215]], [Elnavigálás #link((page: 91, x: 0pt, y: 0pt))[91–92], #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 98, x: 0pt, y: 0pt))[98], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 192, x: 0pt, y: 0pt))[192], #link((page: 206, x: 0pt, y: 0pt))[206]], [Engedélykészlet #link((page: 80, x: 0pt, y: 0pt))[80], #link((page: 215, x: 0pt, y: 0pt))[215]], [Eredet #link((page: 22, x: 0pt, y: 0pt))[22–23], #link((page: 47, x: 0pt, y: 0pt))[47], #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 199, x: 0pt, y: 0pt))[199–201], #link((page: 206, x: 0pt, y: 0pt))[206], #link((page: 215, x: 0pt, y: 0pt))[215]], [Esemény #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 54, x: 0pt, y: 0pt))[54–55], #link((page: 57, x: 0pt, y: 0pt))[57–58], #link((page: 60, x: 0pt, y: 0pt))[60], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 112, x: 0pt, y: 0pt))[112]], [Fájlhatókör #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 196, x: 0pt, y: 0pt))[196], #link((page: 213, x: 0pt, y: 0pt))[213]], [Fehér villanás #link((page: 107, x: 0pt, y: 0pt))[107–108]], [Fő szál #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 46, x: 0pt, y: 0pt))[46], #link((page: 48, x: 0pt, y: 0pt))[48–49], #link((page: 51, x: 0pt, y: 0pt))[51–53], #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 118, x: 0pt, y: 0pt))[118]], [Fokozatos kiengedés #link((page: 159, x: 0pt, y: 0pt))[159–160], #link((page: 204, x: 0pt, y: 0pt))[204]], [Folyamat #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 36, x: 0pt, y: 0pt))[36–37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 198, x: 0pt, y: 0pt))[198], #link((page: 226, x: 0pt, y: 0pt))[226]], [freezePrototype #link((page: 94, x: 0pt, y: 0pt))[94]], [Frissítő #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 150, x: 0pt, y: 0pt))[150], #link((page: 152, x: 0pt, y: 0pt))[152], #link((page: 155, x: 0pt, y: 0pt))[155], #link((page: 158, x: 0pt, y: 0pt))[158], #link((page: 160, x: 0pt, y: 0pt))[160], #link((page: 215, x: 0pt, y: 0pt))[215]], [FTS5 #link((page: 122, x: 0pt, y: 0pt))[122], #link((page: 125, x: 0pt, y: 0pt))[125]], [Gatekeeper #link((page: 151, x: 0pt, y: 0pt))[151]], [glibc #link((page: 146, x: 0pt, y: 0pt))[146]], [Hatókör #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 97, x: 0pt, y: 0pt))[97], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 114, x: 0pt, y: 0pt))[114], #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 131, x: 0pt, y: 0pt))[131], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 180, x: 0pt, y: 0pt))[180–181]], [Hibatípus #link((page: 45, x: 0pt, y: 0pt))[45], #link((page: 71, x: 0pt, y: 0pt))[71]], [Híd #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 63, x: 0pt, y: 0pt))[63–64], #link((page: 75, x: 0pt, y: 0pt))[75], #link((page: 193, x: 0pt, y: 0pt))[193], #link((page: 211, x: 0pt, y: 0pt))[211]], [Hitelesítés (notarization) #link((page: 151, x: 0pt, y: 0pt))[151–152], #link((page: 154, x: 0pt, y: 0pt))[154], #link((page: 210, x: 0pt, y: 0pt))[210], #link((page: 215, x: 0pt, y: 0pt))[215], #link((page: 218, x: 0pt, y: 0pt))[218]], [Hívókulcs #link((page: 41, x: 0pt, y: 0pt))[41], #link((page: 47, x: 0pt, y: 0pt))[47], #link((page: 98, x: 0pt, y: 0pt))[98], #link((page: 214, x: 0pt, y: 0pt))[214]], [Hoare, Graydon #link((page: 17, x: 0pt, y: 0pt))[17]], [HTA #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 212, x: 0pt, y: 0pt))[212]], [Hyadok #link((page: 17, x: 0pt, y: 0pt))[17–18], #link((page: 204, x: 0pt, y: 0pt))[204]], [iframe #link((page: 97, x: 0pt, y: 0pt))[97]], [iOS #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 169, x: 0pt, y: 0pt))[169], #link((page: 171, x: 0pt, y: 0pt))[171–173], #link((page: 210, x: 0pt, y: 0pt))[210]], [Jackson, Mary #link((page: 182, x: 0pt, y: 0pt))[182]], [Jegyzék #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 156, x: 0pt, y: 0pt))[156–160], #link((page: 200, x: 0pt, y: 0pt))[200], #link((page: 210, x: 0pt, y: 0pt))[210], #link((page: 215, x: 0pt, y: 0pt))[215]], [Jogosítvány #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 80, x: 0pt, y: 0pt))[80], #link((page: 87, x: 0pt, y: 0pt))[87–88], #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 114, x: 0pt, y: 0pt))[114], #link((page: 129, x: 0pt, y: 0pt))[129], #link((page: 177, x: 0pt, y: 0pt))[177]], [JSON Merge Patch #link((page: 34, x: 0pt, y: 0pt))[34]], [Kapu #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 81, x: 0pt, y: 0pt))[81], #link((page: 83, x: 0pt, y: 0pt))[83–84], #link((page: 91, x: 0pt, y: 0pt))[91], #link((page: 172, x: 0pt, y: 0pt))[172], #link((page: 211, x: 0pt, y: 0pt))[211], #link((page: 215, x: 0pt, y: 0pt))[215]], [Kardex #link((page: 115, x: 0pt, y: 0pt))[115]], [Képpont, logikai és fizikai #link((page: 106, x: 0pt, y: 0pt))[106]], [Kódaláíró tanúsítvány #link((page: 154, x: 0pt, y: 0pt))[154], #link((page: 213, x: 0pt, y: 0pt))[213]], [Kulcstár #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 198, x: 0pt, y: 0pt))[198], #link((page: 201, x: 0pt, y: 0pt))[201]], [Legkisebb jogosultság #link((page: 77, x: 0pt, y: 0pt))[77]], [Lépcsők, adatbázis #link((page: 120, x: 0pt, y: 0pt))[120–123], #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 202, x: 0pt, y: 0pt))[202]], [Lezárt változatok (--locked) #link((page: 27, x: 0pt, y: 0pt))[27], #link((page: 162, x: 0pt, y: 0pt))[162–163], #link((page: 167, x: 0pt, y: 0pt))[167], #link((page: 219, x: 0pt, y: 0pt))[219]], [Linux #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 111, x: 0pt, y: 0pt))[111–112], #link((page: 145, x: 0pt, y: 0pt))[145–146], #link((page: 148, x: 0pt, y: 0pt))[148]], [localhost bővítmény #link((page: 206, x: 0pt, y: 0pt))[206]], [macOS #link((page: 20, x: 0pt, y: 0pt))[20–23], #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 112, x: 0pt, y: 0pt))[112], #link((page: 145, x: 0pt, y: 0pt))[145]], [Magyar telepítő #link((page: 147, x: 0pt, y: 0pt))[147–148]], [Mellékelt program #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 126, x: 0pt, y: 0pt))[126–127], #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 170, x: 0pt, y: 0pt))[170], #link((page: 198, x: 0pt, y: 0pt))[198], #link((page: 207, x: 0pt, y: 0pt))[207], #link((page: 215, x: 0pt, y: 0pt))[215]], [Memóriaigény #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 226, x: 0pt, y: 0pt))[226–227]], [Menü #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 52, x: 0pt, y: 0pt))[52], #link((page: 54, x: 0pt, y: 0pt))[54], #link((page: 108, x: 0pt, y: 0pt))[108–113]], [minisign #link((page: 158, x: 0pt, y: 0pt))[158]], [mockIPC #link((page: 69, x: 0pt, y: 0pt))[69], #link((page: 183, x: 0pt, y: 0pt))[183], #link((page: 186, x: 0pt, y: 0pt))[186]], [Moinet, Louis #link((page: 66, x: 0pt, y: 0pt))[66]], [Mundaneum, Otlet #link((page: 124, x: 0pt, y: 0pt))[124]], [Napló #link((page: 45, x: 0pt, y: 0pt))[45], #link((page: 92, x: 0pt, y: 0pt))[92], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 133, x: 0pt, y: 0pt))[133], #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 164, x: 0pt, y: 0pt))[164], #link((page: 190, x: 0pt, y: 0pt))[190], #link((page: 192, x: 0pt, y: 0pt))[192], #link((page: 194, x: 0pt, y: 0pt))[194]], [Navigációs őr #link((page: 91, x: 0pt, y: 0pt))[91], #link((page: 134, x: 0pt, y: 0pt))[134], #link((page: 177, x: 0pt, y: 0pt))[177]], [NLnet #link((page: 19, x: 0pt, y: 0pt))[19]], [Node #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 29, x: 0pt, y: 0pt))[29], #link((page: 36, x: 0pt, y: 0pt))[36–38], #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 198, x: 0pt, y: 0pt))[198], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 226, x: 0pt, y: 0pt))[226]], [NSIS #link((page: 145, x: 0pt, y: 0pt))[145], #link((page: 147, x: 0pt, y: 0pt))[147–148]], [NVIDIA #link((page: 22, x: 0pt, y: 0pt))[22–23], #link((page: 191, x: 0pt, y: 0pt))[191], #link((page: 218, x: 0pt, y: 0pt))[218]], [NW.js, node-webkit #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 212, x: 0pt, y: 0pt))[212]], [Nyers bájt #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 54, x: 0pt, y: 0pt))[54], #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 65, x: 0pt, y: 0pt))[65–66], #link((page: 70, x: 0pt, y: 0pt))[70], #link((page: 193, x: 0pt, y: 0pt))[193], #link((page: 206, x: 0pt, y: 0pt))[206], #link((page: 227, x: 0pt, y: 0pt))[227]], [Pánik #link((page: 192, x: 0pt, y: 0pt))[192], #link((page: 194, x: 0pt, y: 0pt))[194]], [Párbeszédablak #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 21, x: 0pt, y: 0pt))[21], #link((page: 49, x: 0pt, y: 0pt))[49], #link((page: 51, x: 0pt, y: 0pt))[51], #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 115, x: 0pt, y: 0pt))[115–116], #link((page: 118, x: 0pt, y: 0pt))[118]], [persisted-scope #link((page: 116, x: 0pt, y: 0pt))[116]], [Placcius, Vincent #link((page: 119, x: 0pt, y: 0pt))[119]], [Próba, ablak nélkül #link((page: 47, x: 0pt, y: 0pt))[47], #link((page: 59, x: 0pt, y: 0pt))[59], #link((page: 69, x: 0pt, y: 0pt))[69], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 183, x: 0pt, y: 0pt))[183–185], #link((page: 189, x: 0pt, y: 0pt))[189]], [Radically Open Security #link((page: 19, x: 0pt, y: 0pt))[19]], [Reguláris kifejezés #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 140, x: 0pt, y: 0pt))[140]], [remove#h(.001pt);Unused#h(.001pt);Commands #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 138, x: 0pt, y: 0pt))[138], #link((page: 226, x: 0pt, y: 0pt))[226]], [require#h(.001pt);Signed#h(.001pt);Version #link((page: 157, x: 0pt, y: 0pt))[157–158], #link((page: 160, x: 0pt, y: 0pt))[160], #link((page: 206, x: 0pt, y: 0pt))[206]], [Rust-kiadás (MSRV) #link((page: 25, x: 0pt, y: 0pt))[25]], [Saját hivatkozás #link((page: 56, x: 0pt, y: 0pt))[56], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 132, x: 0pt, y: 0pt))[132–133], #link((page: 135, x: 0pt, y: 0pt))[135], #link((page: 145, x: 0pt, y: 0pt))[145], #link((page: 215, x: 0pt, y: 0pt))[215]], [Saját parancsok nyitottsága #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 80, x: 0pt, y: 0pt))[80], #link((page: 181, x: 0pt, y: 0pt))[181]], [Saltzer, Jerome #link((page: 77, x: 0pt, y: 0pt))[77]], [Séma, beállítófájl #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 120, x: 0pt, y: 0pt))[120]], [serde #link((page: 59, x: 0pt, y: 0pt))[59], #link((page: 71, x: 0pt, y: 0pt))[71]], [Servo #link((page: 209, x: 0pt, y: 0pt))[209]], [SmartScreen #link((page: 151, x: 0pt, y: 0pt))[151]], [SQLite #link((page: 119, x: 0pt, y: 0pt))[119], #link((page: 122, x: 0pt, y: 0pt))[122], #link((page: 124, x: 0pt, y: 0pt))[124–125], #link((page: 140, x: 0pt, y: 0pt))[140–141], #link((page: 165, x: 0pt, y: 0pt))[165], #link((page: 207, x: 0pt, y: 0pt))[207]], [Szabályzat (CSP) #link((page: 27, x: 0pt, y: 0pt))[27], #link((page: 29, x: 0pt, y: 0pt))[29], #link((page: 89, x: 0pt, y: 0pt))[89–92], #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 191, x: 0pt, y: 0pt))[191], #link((page: 206, x: 0pt, y: 0pt))[206]], [Szál #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 46, x: 0pt, y: 0pt))[46], #link((page: 48, x: 0pt, y: 0pt))[48–49], #link((page: 51, x: 0pt, y: 0pt))[51–53], #link((page: 116, x: 0pt, y: 0pt))[116]], [Szimbolikus hivatkozás #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 213, x: 0pt, y: 0pt))[213]], [Tálcaikon #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 52, x: 0pt, y: 0pt))[52], #link((page: 111, x: 0pt, y: 0pt))[111–113], #link((page: 170, x: 0pt, y: 0pt))[170], #link((page: 195, x: 0pt, y: 0pt))[195–196], #link((page: 201, x: 0pt, y: 0pt))[201]], [TAO #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 214, x: 0pt, y: 0pt))[214]], [Tauri 3 #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 88, x: 0pt, y: 0pt))[88], #link((page: 140, x: 0pt, y: 0pt))[140], #link((page: 143, x: 0pt, y: 0pt))[143], #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 208, x: 0pt, y: 0pt))[208–210]], [tauri-specta #link((page: 70, x: 0pt, y: 0pt))[70], #link((page: 72, x: 0pt, y: 0pt))[72]], [Telepítőkészlet #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 27, x: 0pt, y: 0pt))[27], #link((page: 142, x: 0pt, y: 0pt))[142], #link((page: 146, x: 0pt, y: 0pt))[146–148], #link((page: 210, x: 0pt, y: 0pt))[210]], [Théta Tauri #link((page: 17, x: 0pt, y: 0pt))[17–18], #link((page: 204, x: 0pt, y: 0pt))[204]], [Thompson, Ken #link((page: 153, x: 0pt, y: 0pt))[153]], [Tiltás (deny) #link((page: 81, x: 0pt, y: 0pt))[81], #link((page: 83, x: 0pt, y: 0pt))[83–84], #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 206, x: 0pt, y: 0pt))[206], #link((page: 219, x: 0pt, y: 0pt))[219]], [Típusok generálása #link((page: 70, x: 0pt, y: 0pt))[70]], [tj-actions #link((page: 213, x: 0pt, y: 0pt))[213]], [TypeScript #link((page: 67, x: 0pt, y: 0pt))[67–68], #link((page: 71, x: 0pt, y: 0pt))[71]], [VACUUM INTO #link((page: 124, x: 0pt, y: 0pt))[124], #link((page: 207, x: 0pt, y: 0pt))[207]], [Védjegy #link((page: 19, x: 0pt, y: 0pt))[19]], [Verso #link((page: 209, x: 0pt, y: 0pt))[209], #link((page: 212, x: 0pt, y: 0pt))[212]], [Vite #link((page: 23, x: 0pt, y: 0pt))[23], #link((page: 98, x: 0pt, y: 0pt))[98], #link((page: 213, x: 0pt, y: 0pt))[213]], [WebDriver #link((page: 183, x: 0pt, y: 0pt))[183], #link((page: 187, x: 0pt, y: 0pt))[187]], [WebKitGTK #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 162, x: 0pt, y: 0pt))[162–163], #link((page: 191, x: 0pt, y: 0pt))[191]], [WebView2 #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 146, x: 0pt, y: 0pt))[146–148], #link((page: 212, x: 0pt, y: 0pt))[212]], [Windows 7 #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 213, x: 0pt, y: 0pt))[213]], [withGlobalTauri #link((page: 26, x: 0pt, y: 0pt))[26–28], #link((page: 219, x: 0pt, y: 0pt))[219]], [WRY #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 17, x: 0pt, y: 0pt))[17], #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 214, x: 0pt, y: 0pt))[214]], [XSS, bejutott kód #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 75, x: 0pt, y: 0pt))[75], #link((page: 77, x: 0pt, y: 0pt))[77–78], #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 92, x: 0pt, y: 0pt))[92–93], #link((page: 100, x: 0pt, y: 0pt))[100]], [Zár (Mutex) #link((page: 49, x: 0pt, y: 0pt))[49–52], #link((page: 59, x: 0pt, y: 0pt))[59], #link((page: 186, x: 0pt, y: 0pt))[186], #link((page: 216, x: 0pt, y: 0pt))[216]],))
#pagebreak()
#csendes
#v(1fr)
#align(center)[#kor(0, uveg, d: 5mm) #h(3mm) #kor(1, rez, d: 5mm) #h(3mm) #kor(2, rozsda, d: 5mm)
#v(2mm)
#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. A kapu marad.]]
#v(1fr)