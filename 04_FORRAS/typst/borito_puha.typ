#set page(width: 361.5mm, height: 246mm, margin: 0mm, fill: rgb("#17202e"))
#set document(title: "Üveg és rozsda, borító", author: "Lizicska Péter Pál")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("#fcfaf5"), hyphenate: false)
#set par(justify: false)
#place(top + left, dx: -34.5mm, dy: -18mm, image("/01_BORITO_ELOZEK/borito_korkep.jpg", width: 414mm, height: 282mm))
#place(top + left, dx: -34.5mm, dy: -18mm, image("/01_BORITO_ELOZEK/borito_csillagok.svg", width: 414mm, height: 282mm))
#place(top + left, rect(width: 188.5mm, height: 246mm, fill: gradient.linear((rgb("#0d1626e0"), 0%), (rgb("#0d1626dc"), 66%), (rgb("#0d1626b0"), 84%), (rgb("#0d162690"), 100%), angle: 90deg)))
#place(top + left, dx: 204.5mm, dy: 18mm, text(size: 14pt, weight: 500)[Lizicska Péter Pál])
#place(top + left, dx: 203.5mm, dy: 33mm, par(leading: 5.4mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 64pt, weight: 800)[Üveg \ és rozsda]))
#place(top + left, dx: 204.5mm, dy: 82mm, text(size: 16pt, weight: 500)[Könyv a Tauri v2-ről])
#place(top + left, dx: 21mm, dy: 27mm, block(width: 132.0mm)[
  #text(size: 21pt, weight: 800, fill: rgb("#d9a93a").lighten(20%))[Két ház, egy híd, egy kapu.]
  #v(5mm)
  #set text(font: "Konyv Serif", size: 11pt)
  #set par(leading: 0.74em, spacing: 1.2em)
  Az egyik ház üvegből van. Világos, könnyű átrendezni, és aki elég kitartó, belát rajta. A másik vasból: ott vannak a fájlok, a kulcsok és a nehéz munka. A kettőt egyetlen híd köti össze, a híd közepén kapu áll. Így épül föl minden Tauri-program.

A könyv ezt a hidat és ezt a kaput járja végig egy valódi, elejétől a végéig megírt programon. Közben mér: mekkora, mennyi memóriát kér, mennyibe kerül egy hívás, és mi történik, ha idegen kód kerül az üvegházba.

Harmincnégy fejezet hat részben, a végükön számozott tételek: mi biztos, mi valószínű, mi nyitott. Jogosultságok, adatbázis, csomagolás, aláírás, frissítés, tesztelés, átállás a v1-ről, tizenkét feladat és húsz tévhit.
])
#place(top + left, dx: 21mm, dy: 185mm, text(size: 11pt, weight: 500)[A kapu ablakai számolnak. Meddig?])
#place(top + left, dx: 21mm, dy: 196mm, image("/01_BORITO_ELOZEK/sav.svg", width: 132.0mm))
#place(top + left, dx: 21mm, dy: 221mm, text(size: 10pt)[Rust #h(3mm) TypeScript #h(3mm) macOS, Windows, Linux #h(3mm) Minősítés: doktrína])
#place(top + left, dx: 173mm, dy: 0mm, box(width: 15.5mm, height: 246mm, align(center + horizon, rotate(90deg, reflow: true, box(width: 206mm)[#set align(horizon)
#text(size: 17.0pt, weight: 800)[Üveg és rozsda] #h(1fr) #text(size: 12.0pt)[Lizicska Péter Pál]]))))
