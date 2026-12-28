#0|Hogyan olvasd ezt a könyvet|

A borítón két sziget áll a tengerben. Az egyiken üvegház, a másikon rozsdavörös vasház. Híd köti össze őket, és a híd közepén kapu van. Így épül föl egy Tauri-program. Az üvegház a felület: világos, könnyen átrendezhető, és aki elég kitartó, belát rajta. A vasház a mag: ott vannak a fájlok, a kulcsok és a nehéz munka. Ami az egyikből a másikba jut, annak a hídon kell átmennie, és a kapuban igazolnia kell, hogy szabad neki.

A könyv erről a hídról és erről a kapuról szól. A Tauri többi része, az ablak, a menü, a telepítő, könnyen megtanulható a leírásból. Aki viszont nem érti a hidat, annak lassú lesz a programja, aki nem érti a kaput, annak pedig nyitott.

Annak készült, aki programozott már valamiben, és asztali programot akar írni. Webfejlesztőnek, aki még nem írt Rustot. Rustban otthonos embernek, aki felületet keres. És annak, aki örökölt egy Tauri-programot, és tudnia kell, mit vett át. A Rust nyelvet a könyv nem tanítja meg elölről, de a részletek logikája a nyelv ismerete nélkül is követhető.

Hat részből áll. Az első az alapoké: mi ez, honnan jött, mikor érdemes választani és mikor nem. A második a hídé, a harmadik a kapué. A negyedik az asztal: ablak, menü, fájl, adatbázis. Az ötödik a kikötő, vagyis minden, ami a kész program és a felhasználó gépe között történik. A hatodik a műhely: mobil, bővítmény, tesztelés, átállás, feladatok, tévhitek. A függelékben időrend, fogalomtár, parancslista, kitölthető ellenőrző lapok és a mérések táblázatai vannak.

## Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

**Biztos**, amit a forráskód, a hivatalos leírás vagy megismételhető próba igazol.

**Valószínű**, amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

**Nyitott**, amiről vita van, vagy amiről nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak. A számozott tételek a függelékben egy helyen is megvannak.

## A kód

A könyvben álló programrészletek valódi, lefordított és lefuttatott forrásfájlokból valók. A legtöbb egyetlen programból, a *Cédulából*. Ez egy kis jegyzetkezelő: keres, címkéz, adatbázisba ment, fájlból behoz, segédprogramot hív, és saját hivatkozásra is megnyílik. Ezerötszáz sor Rust, négyszáz sor TypeScript, a próbákkal együtt. A teljes forrása a könyv példamappájában van. Ami benne magyarul van elnevezve, az a miénk, ami angolul, az a Taurié vagy a nyelvé. Így első látásra elválik, mi szabad választás és mi kötött név.

## A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026. december 28. A sebesség és a memória mindig legalább három futás középértéke. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.

## Amit nem próbáltam ki

Windowson, Linuxon és telefonon nem futtattam programot ehhez a könyvhöz. Ami ezekről szerepel, az a hivatalos leírásból, a forráskódból vagy mások jelentéséből való.

## Rejtett dolgok

Két feladvány nincs kiírva sehol. A fejezetek élén álló kis híd kapujában ablakok világítanak, de nem mindig ugyanazok. Az első előzék csillagtérképéről pedig hiányzik egy név. A megoldásuk a harminckettedik fejezetben van, de érdemes előbb rájuk nézni.

## A változatról

A könyv a Tauri 2.13.1-es kiadásáról szól. A keret él: a 2.0 óta átlagosan kéthavonta jön új kiadás, és már készül a hármas. Az alapelvek valószínűleg sokáig igazak maradnak, egy kapcsoló neve nem biztos. Ha a könyv és a fordító vitatkozik, a fordítónak van igaza.
