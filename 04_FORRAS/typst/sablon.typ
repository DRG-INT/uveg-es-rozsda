// Üveg és rozsda: könyvsablon. Vágott méret 170 × 240 mm, körben 3 mm kifutó.
#let uveg = rgb("#0b6570")
#let rozsda = rgb("#a8401a")
#let rez = rgb("#7d5a0e")
#let tenger = rgb("#2b4f8c")
#let moha = rgb("#456128")
#let tinta = rgb("#17202e")
#let papir = rgb("#fcfaf5")
#let szurke = rgb("#5c636f")
#let homok = rgb("#e8e4da")
#let sans = "Recursive Sans"
#let mono = "Recursive Mono"
#let csendes = [#metadata("x")<csendes>]
#let SZ = 126mm

#let konyv(cim: "", szerzo: "", body) = {
  set document(title: cim, author: szerzo, keywords: ("Tauri", "Tauri v2", "Rust", "asztali program", "webnézet", "jogosultság"))
  set page(width: 176mm, height: 246mm, margin: (inside: 27mm, outside: 23mm, top: 26mm, bottom: 25mm), binding: left,
    header-ascent: 8mm, footer-descent: 8mm,
    header: context {
      let p = here().page()
      if query(<csendes>).any(e => e.location().page() == p) { return }
      set text(font: sans, size: 8pt, fill: szurke)
      let a = query(<fejcim>).filter(e => e.location().page() <= p)
      let q = if a.len() > 0 { a.last().value } else { "" }
      if calc.even(p) { [#cim #h(1fr)] } else { [#h(1fr) #q] }
    },
    footer: context {
      let p = here().page()
      if query(<csendes>).any(e => e.location().page() == p) { return }
      set text(font: mono, size: 8.6pt, weight: 700, fill: tinta)
      if calc.even(p) { [#p #h(1fr)] } else { [#h(1fr) #p] }
    })
  set text(font: "Konyv Serif", size: 10pt, lang: "hu", fill: tinta, hyphenate: true, number-type: "lining", costs: (widow: 500%, orphan: 500%, hyphenation: 120%))
  set smartquote(enabled: false)
  set par(justify: true, leading: 0.76em, spacing: 0.76em, first-line-indent: (amount: 5mm, all: false))
  show heading: set text(font: sans, hyphenate: false)
  show heading.where(level: 1): it => it.body
  show heading.where(level: 2): it => block(above: 2em, below: 0.9em, sticky: true, text(size: 13pt, weight: 700, fill: rozsda, it.body))
  body
}

// tételjelek: teli, fél és üres kör
#let kor(k, c, d: 3.4mm) = box(width: d, height: d, baseline: 12%, {
  place(top + left, circle(radius: d / 2 - .3mm, stroke: .6mm + c, fill: if k == 0 { c } else { none }))
  if k == 1 { place(top + left, dx: .15mm, dy: .15mm, box(width: d / 2 - .3mm, height: d - .3mm, clip: true, circle(radius: d / 2 - .3mm, fill: c))) }
})
// soron belüli kód; a darabok határán törhet a sor, és a másolt szövegbe nem kerül semmi
// a darabok között törhet a sor; a nulla közt a szedőprogram eldobná, ezért hajszálnyi
#let kod(..s) = text(font: mono, size: .9em, hyphenate: false, ligatures: false, s.pos().join(h(.001pt)))
// kódszínek: kulcsszó, szöveg, megjegyzés, szám, típus, függvény, attribútum
#let ksz = (k: rozsda, s: uveg, c: szurke, n: rez, t: tenger, f: tinta, a: rgb("#6b3f86"))
#let kszt = (k: rgb("#8fd3cf"))
// egy kódsor: a hosszú sor a saját behúzásánál beljebb folytatódik
#let kodsor(q, sotet) = {
  let (be, L) = q
  if L.len() == 0 { return block(height: .72em, spacing: 0mm) }
  block(spacing: 0mm, par(hanging-indent: (be + 3) * .6em, justify: false, leading: .3em, first-line-indent: 0mm, L.map(((o, x)) => {
    let c = (if sotet { kszt } else { ksz }).at(o, default: if sotet { homok } else { tinta })
    text(fill: c, weight: if o == "f" { 700 } else { 400 }, style: if o == "c" { "italic" } else { "normal" }, x)
  }).join()))
}
#let kodlap(cim, magy, ut, sotet, L) = {
  let S = L.map(q => kodsor(q, sotet))
  let fel = calc.min(5, S.len())
  let doboz(tol, ig, r, b) = block(width: 100%, breakable: false, spacing: 0mm, inset: (left: 3mm, right: 1.5mm, top: if tol == 0 { 2.4mm } else { 0mm }, bottom: if ig == S.len() { 2.6mm } else { 0mm }),
    fill: if sotet { tinta } else { homok.lighten(52%) }, radius: r, sticky: b, {
      if tol == 0 and ut != "" { block(below: 1.7mm, text(size: 6.7pt, fill: szurke, ut)) }
      stack(spacing: 1.05mm, ..S.slice(tol, ig))
      if ig < S.len() { v(1.05mm) }
    })
  block(above: 6mm, below: 6mm, width: 100%, {
    block(below: 2mm, sticky: true, { set par(justify: false, leading: .56em, first-line-indent: 0mm); set text(font: sans, size: 8.9pt, hyphenate: false); [*#cim* #if magy != none { magy }] })
    set text(font: mono, size: 7.55pt, hyphenate: false, ligatures: false, top-edge: .78em, bottom-edge: -.24em)
    let n = S.len()
    // legfeljebb húsz sor egyben marad; a hosszabb törhet, de elöl öt, hátul négy sor együtt van
    if n <= 20 { doboz(0, n, 1mm, false) } else {
      doboz(0, 5, (top: 1mm), true)
      for i in range(5, n - 4) { doboz(i, i + 1, 0mm, i == n - 5) }
      doboz(n - 4, n, (bottom: 1mm), false)
    }
  })
}
#let doboz(cim, body) = block(width: 100%, breakable: false, above: 6mm, below: 6mm, stroke: (left: 1.3mm + rozsda), inset: (left: 5mm, right: 2mm, y: 1mm), {
  set par(justify: false, leading: .62em, first-line-indent: 0mm); set text(font: sans, size: 9.6pt, hyphenate: false)
  [#text(weight: 700, fill: rozsda, cim) #h(1.2mm) #body]
})
// fejezetpróbánál (illeszt.py) nincs forrásjegyzék, ott a szám nem visz sehová
#let ugrik = sys.inputs.at("proba", default: "") == ""
#let hiv(..n) = text(font: sans, size: .8em, fill: uveg)[\[#n.pos().map(x => if ugrik { link(label("f" + str(x)), str(x)) } else { str(x) }).join(", ")\]]
// új oldal, ha h magasság már nem fér a lap aljáig
#let kell(h) = context if here().position().y + h > 221mm { colbreak(weak: true) }
#let bal() = if calc.odd(here().page()) { 27mm } else { 23mm }

#let fejezet(n, cim, lead, c: uveg) = {
  pagebreak(weak: true)
  csendes
  [#metadata(cim)<fejcim>]
  context place(top + left, dx: -bal(), dy: -26mm, image("/01_BORITO_ELOZEK/sav/fej_" + (if n < 10 { "0" } else { "" }) + str(n) + ".svg", width: 176mm))
  context place(top + left, dx: 0mm, dy: 7mm, text(font: sans, size: 44pt, weight: 800, fill: papir, top-edge: "cap-height", bottom-edge: "baseline", str(n)))
  v(41mm)
  set par(first-line-indent: 0mm, justify: false, leading: .42em)
  [#heading(level: 1, text(size: if cim.len() > 26 { 21pt } else { 25pt }, weight: 800, cim))#label("fej-" + str(n))]
  v(.5mm)
  block(width: 112mm, { set par(justify: false, leading: .66em); text(size: 11.8pt, style: "italic", fill: szurke, hyphenate: false, lead) })
  v(6.5mm)
}
#let resz(nev, cim, n, c, lista) = page(margin: 0mm, fill: c, header: none, footer: none, {
  csendes
  place(top + left, dx: 0mm, dy: 0mm, image("/01_BORITO_ELOZEK/minta_resz.svg", width: 176mm))
  place(top + left, dx: 27mm, dy: 74mm, block(width: 124mm, {
    set text(fill: papir, font: sans)
    set par(justify: false, first-line-indent: 0mm)
    text(size: 12pt, weight: 700, nev)
    v(-1.5mm)
    [#heading(level: 1, text(size: 44pt, weight: 800, fill: papir, cim))#label("resz-" + str(n))]
    v(5mm)
    set text(size: 11.4pt)
    for (a, b) in lista { block(spacing: 2.7mm, [#box(width: 9mm, text(font: mono, weight: 700, str(a)))#b]) }
  }))
})
#let nagycim(cim, lead, jel: none, ide: none) = {
  pagebreak(weak: true)
  csendes
  [#metadata(cim)<fejcim>]
  v(8mm)
  set par(first-line-indent: 0mm, justify: false)
  if jel != none { text(font: sans, size: 10pt, weight: 700, fill: uveg)[#jel függelék]; v(-1mm) }
  [#heading(level: 1, text(size: 23pt, weight: 800, cim))#label(ide)]
  if lead != none and lead != [] { v(1mm); block(width: 114mm, { set par(justify: false, leading: .64em); text(size: 11pt, style: "italic", fill: szurke, hyphenate: false, lead) }) }
  v(6mm)
}
#let felirat(sz, body) = block(width: 100%, above: 2.4mm, below: 0mm, { set par(justify: false, leading: .56em, first-line-indent: 0mm); set align(left); set text(font: sans, size: 8.6pt, hyphenate: false); [#text(weight: 700, fill: rozsda)[#sz.] #body] })
#let kep(ut, w, sz, body, vag: 0mm) = place(auto, float: true, clearance: 7mm, block(breakable: false, width: 100%, {
  set align(left)
  [#metadata(sz)#label("kep-" + sz)]
  if vag > 0mm { box(width: w, height: vag, clip: true, image(ut, width: w, height: vag, fit: "cover")) } else { image(ut, width: w) }
  felirat(sz, body)
}))
#let kepalvo(ut, w, sz, body) = place(auto, float: true, clearance: 7mm, block(breakable: false, width: 100%, {
  [#metadata(sz)#label("kep-" + sz)]
  grid(columns: (w, 1fr), column-gutter: 5mm, align: bottom, image(ut, width: w), felirat(sz, body))
}))
#let keppar(a, b) = place(auto, float: true, clearance: 7mm, block(breakable: false, width: 100%, grid(columns: (a.at(1), 1fr), column-gutter: 5mm,
  ..(a, b).map(((ut, w, sz, body)) => { set align(left); [#metadata(sz)#label("kep-" + sz)]; image(ut, width: w); felirat(sz, body) }))))
#let tabla(cim, oszl, sorok, ar, meret: 8.7pt, egyben: false, racs: false) = block(width: 100%, breakable: not egyben, above: 6.4mm, below: 6mm, {
  if cim != none { block(above: 0mm, below: 2.6mm, sticky: true, text(font: sans, size: 9.8pt, weight: 700, cim)) }
  set par(justify: false, leading: .52em, first-line-indent: 0mm)
  set text(font: sans, size: meret, hyphenate: false)
  block(above: 2.6mm, below: 0mm, table(columns: ar.map(x => x * 1fr), stroke: if racs { .35pt + homok.darken(18%) } else { none }, inset: (x: 1.7mm, y: 1.35mm), align: left + top,
    fill: (x, y) => if y == 0 { uveg } else if calc.even(y) { homok.lighten(45%) },
    table.header(..oszl.map(x => text(fill: white, weight: 700, x))), ..sorok.flatten()))
})
#let lepesek(cim, L) = block(width: 100%, breakable: false, above: 6mm, below: 6mm, fill: homok.lighten(40%), inset: (x: 5mm, y: 4.5mm), radius: 1mm, {
  set par(justify: false, leading: .58em, first-line-indent: 0mm); set text(font: sans, size: 9.3pt, hyphenate: false)
  text(size: 10.6pt, weight: 700, fill: uveg, cim)
  v(.4mm)
  grid(columns: (7mm, 1fr), row-gutter: 2.3mm, ..L.enumerate().map(((i, x)) => (text(font: mono, weight: 700, fill: uveg, str(i + 1)), x)).flatten())
})
#let biz(..g) = {
  let nev = (("Biztos", uveg), ("Valószínű", rez), ("Nyitott", rozsda))
  block(width: 100%, above: 7mm, below: 0mm, breakable: false, stroke: (top: 1pt + tinta), inset: (top: 3.4mm), {
    set par(justify: false, leading: .58em, first-line-indent: 0mm); set text(font: sans, size: 9.3pt, hyphenate: false)
    [#metadata(none)#label("tet-" + g.pos().flatten().at(0).split(".").at(0))#text(size: 10.8pt, weight: 700)[A fejezet tételei]]
    v(.6mm)
    for (i, t) in g.pos().enumerate() {
      let (n, c) = nev.at(i)
      grid(columns: (25mm, 1fr), column-gutter: 2mm, [#kor(i, c) #h(1mm) #text(weight: 700, fill: c.darken(8%), n)],
        grid(columns: (10.5mm, 1fr), row-gutter: 2mm, ..t.map(((a, b)) => (text(font: mono, size: 8.6pt, weight: 700, fill: c.darken(12%), a), b)).flatten()))
      v(.4mm)
    }
  })
}
#let tevhit(n, a, b) = block(width: 100%, breakable: false, above: 4.6mm, below: 0mm, grid(columns: (9mm, 1fr), column-gutter: 2mm,
  align(left, text(font: mono, weight: 700, size: 12.5pt, fill: rozsda, str(n))), { set par(first-line-indent: 0mm, justify: false); text(font: sans, weight: 700, size: 10.6pt, a); v(-.6mm); b }))
// jegyzéksor; cimke: ide lehet ugrani, ide: a szám erre a helyre visz
#let regi(a, b, cimke: none, ide: none) = block(above: 1.55mm, below: 0mm, { set par(hanging-indent: 9mm, first-line-indent: 0mm, justify: false); set text(size: 8.8pt); [#if cimke != none [#metadata(none)#label(cimke)]#text(font: mono, size: 8.2pt, weight: 700, fill: uveg, if ide != none { link(label(ide))[#a.] } else [#a.]) #h(.6mm) #b] })
// mutató három hasábban; a hátralévő sorok az utolsó oldalon egyforma hasábokba kerülnek
#let mutato(sorok) = {
  let L = sorok.map(x => par(justify: false, hanging-indent: 4mm, first-line-indent: 0mm, leading: .45em, x))
  set text(font: sans, size: 8.9pt, hyphenate: false)
  let w = (SZ - 10mm) / 3
  let r = 1.35mm
  let oszlop(X) = block(width: w, stack(spacing: r, ..X))
  let lap(X, h) = {
    let (ki, k, y) = ((), (), 0mm)
    let i = 0
    while i < X.len() and ki.len() < 3 {
      let m = measure(block(width: w, X.at(i))).height
      if k.len() > 0 and y + m > h { ki.push(k); k = (); y = 0mm } else { k.push(X.at(i)); y += m + r; i += 1 }
    }
    if ki.len() < 3 { ki.push(k) }
    (ki, i)
  }
  let sor(ki) = grid(columns: (w, w, w), column-gutter: 5mm, ..ki.map(oszlop))
  context {
    let (ki, i) = lap(L, 221mm - here().position().y)
    sor(ki)
    if i < L.len() {
      let M = L.slice(i)
      let h = M.map(x => measure(block(width: w, x)).height + r).sum() / 3
      while lap(M, h).at(1) < M.len() { h += 1mm }
      pagebreak()
      sor(lap(M, h).at(0))
    }
  }
}
