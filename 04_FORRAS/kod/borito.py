"""Borítók (puha, keménytáblás), előzékek, részelválasztó és fejezetsávok. borito.py [oldalszám]"""

import io
import itertools
import math
import os
import re
import sys

import numpy as np
import typst
from PIL import Image

import csillag
from elemzo import ALCIM, CIM, RESZEK, SZERZO
from jelenet import jelenet
from svg import PAPIR, REZ, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
KI = GY + "/01_BORITO_ELOZEK"
KEP = GY + "/03_KEPEK_RENDEREK/kesz"
PAPIRVASTAG = 0.12  # mm egy lapra, 115 g-os matt műnyomó
NF = 34
RSZIN = ["#0b6570", "#a8401a", "#7d5a0e", "#2b4f8c", "#456128", "#17202e"]
HAT = [
    "Az egyik ház üvegből van. Világos, könnyű átrendezni, és aki elég kitartó, belát rajta. A másik vasból: ott vannak a fájlok, a kulcsok és a nehéz munka. A kettőt egyetlen híd köti össze, a híd közepén kapu áll. Így épül föl minden Tauri-program.",
    "A könyv ezt a hidat és ezt a kaput járja végig egy valódi, elejétől a végéig megírt programon. Közben mér: mekkora, mennyi memóriát kér, mennyibe kerül egy hívás, és mi történik, ha idegen kód kerül az üvegházba.",
    "Harmincnégy fejezet hat részben, a végükön számozott tételek: mi biztos, mi valószínű, mi nyitott. Jogosultságok, adatbázis, csomagolás, aláírás, frissítés, tesztelés, átállás a v1-ről, tizenkét feladat és húsz tévhit.",
]
# hátsó előzék: a crate-ek családjai; a sorrend a színezésé
CSALAD = (
    ("a Cédula saját kódja", r"cedula", "#e0b04a", "#2b1208"),
    ("a Tauri és a testvérei", r"tauri|tao$|wry|muda|tray_icon|window_vibrancy|rfd|global_hotkey|softbuffer|keyboard_types|dpi$|objc2|cocoa|core_|block2|dispatch", "#c4541f", "#fff3ea"),
    ("a Rust alapkönyvtára", r"std$|core$|alloc$|compiler_builtins|panic_|addr2line|gimli|rustc_demangle", "#8f3a16", "#ffe6d8"),
    ("mások crate-jei", r".", "#6a2a12", "#ffd9c4"),
    ("ismeretlen eredetű", r"\[Unknown\]", "#451c0e", "#e9b9a0"),
)


def savok():
    """Fejezetenként egy sáv: a nap végigmegy az égen, a kapuház ablakai a fejezet számát mutatják kettes számrendszerben."""
    os.makedirs(KI + "/sav", exist_ok=True)
    for i in range(1, NF + 1):
        c = RSZIN[max(k for k, x in enumerate(RESZEK) if x[2] <= i)]
        s = S(176, 58, c)
        s.kivag(0, 0, 176, 58)
        jelenet(s, c, i, 64, 176, 36, 47, 58, nap=0.02 + 0.95 * (i - 1) / (NF - 1))
        s.vege()
        s.ment(f"{KI}/sav/fej_{i:02d}.svg")


def minta():
    """Részelválasztó: a két ház anyaga, üvegosztás és hullámlemez, halványan."""
    s = S(176, 246)
    s.kivag(0, 0, 176, 246)
    v = "#fcfaf5"
    for i in range(23):
        s.line(i * 8, 0, i * 8, 62, v, 0.3, op=0.2)
    for i in range(6):
        s.line(0, 2 + i * 12, 176, 2 + i * 12, v, 0.3, op=0.2)
    for i in range(89):
        s.line(i * 2, 186, i * 2, 246, v, 0.55 if i % 4 else 0.9, op=0.16)
    s.line(0, 186, 176, 186, v, 0.7, op=0.3)
    s.vege()
    s.ment(KI + "/minta_resz.svg")


def negyzetes(L, x, y, w, h):
    """Területarányos felosztás, a lehető legnégyzetesebb mezőkkel. L: [(méret, adat)] csökkenő sorrendben."""
    ki, osszes = [], sum(m for m, _ in L)
    L = [(m * w * h / osszes, a) for m, a in L]
    while L:
        r, e = min(w, h), 1

        def rossz(n, r=r, L=L):
            t = sum(m for m, _ in L[:n])
            return max(max(r * r * m / t / t, t * t / r / r / m) for m, _ in L[:n])

        while e < len(L) and rossz(e + 1) <= rossz(e):
            e += 1
        t = sum(m for m, _ in L[:e])
        v, p = t / r, 0.0
        for m, a in L[:e]:
            q = m / v
            ki.append((x, y + p, v, q, a) if w >= h else (x + p, y, q, v, a))
            p += q
        if w >= h:
            x, w = x + v, w - v
        else:
            y, h = y + v, h - v
        L = L[e:]
    return ki


def crateok():
    """A Cédula gépi kódja crate-enként, a cargo-bloat becslése szerint: [(KiB, név)]"""
    ki, egyseg = [], {"B": 1 / 1024, "KiB": 1.0, "MiB": 1024.0}
    with open(GY + "/05_KUTATAS/adat/m23_bloat.txt", encoding="utf-8") as f:
        for q in f:
            m = re.match(r"\s*[\d.]+%\s+[\d.]+%\s+([\d.]+)(B|KiB|MiB) (\S+)$", q)
            if m and m[3] != ".text":
                ki.append((float(m[1]) * egyseg[m[2]], m[3]))
    return sorted(ki, key=lambda a: -a[0])


def elozek():
    """Első előzék: a Bika csillagképe. Egy név hiányzik róla."""
    csillag.terkep().ment(KI + "/elozek_elso.svg")


def tordelt(nev, k):
    """A név legföljebb k sorban, az aláhúzásoknál törve, a leghosszabb sor a lehető legrövidebb."""
    r = re.findall(r"[^_]+_?", nev)
    if k == 1 or len(r) < k:
        return [nev]
    jo = [nev]
    for v in itertools.combinations(range(1, len(r)), k - 1):
        p = [0, *v, len(r)]
        q = ["".join(r[a:b]) for a, b in itertools.pairwise(p)]
        if max(map(len, q)) < max(map(len, jo)):
            jo = q
    return jo


def felir(s, nev, meret, x, y, w, h, nagy, szin):
    """Crate neve és mérete egy mezőbe: a lehető legnagyobb betűvel, de legföljebb a mezőhöz illővel."""
    sz = max(5.2, nagy)
    while sz >= 5.2:
        for k in (1, 2, 3):
            L = tordelt(nev, k)
            mag = len(L) * sz * 0.4
            if max(s.szel(q, sz, "KB") for q in L) < w and mag + 1 < h:
                for i, q in enumerate(L):
                    s.txt(x, y + 0.7 + sz * 0.27 + i * sz * 0.4, q, sz, "KB", szin=szin)
                kis = max(5.0, sz * 0.72)
                if mag + kis * 0.4 + 1 < h and s.szel(meret, kis, "K") < w:
                    s.txt(x, y + 0.9 + mag - sz * 0.1 + kis * 0.31, meret, kis, "K", szin=szin)
                return
        sz *= 0.93


def elozek2():
    """Hátsó előzék: a lefordított Cédula belseje, crate-enként egy mező, a mérettel arányos területtel."""
    C = crateok()
    s = S(346, 246, "#2b1208")
    cs = [[] for _ in CSALAD]
    for m, n in C:
        i = 4 if n == "[Unknown]" else next(i for i, a in enumerate(CSALAD) if re.match(a[1], n))
        cs[i].append((m, n))
    L = sorted(((sum(m for m, _ in c), i) for i, c in enumerate(cs)), reverse=True)
    for x, y, w, h, i in negyzetes(L, 0, 0, 346, 226):
        for a, b, c, d, n in negyzetes(cs[i], x, y, w, h):
            s.rect(a + 0.22, b + 0.22, max(0.05, c - 0.44), max(0.05, d - 0.44), CSALAD[i][2])
            nev = {"[Unknown]": "ismeretlen", "cedula_lib": "cedula"}.get(n, n)
            m = next(q for q, k in C if k == n)
            bal, fel = a + max(1.2, 6 - a), b + max(0, 5 - b)
            jobb = a + c if a > 173 or a + c < 166 else 166
            if a < 173 < a + c and a > 150:
                bal, jobb = 180, a + c
            felir(s, nev, f"{m:.0f} KiB", bal, fel, min(jobb, 340) - bal - 1, b + d - fel, min(30, 0.27 * math.sqrt(c * d)), CSALAD[i][3])
    ossz = sum(m for m, _ in C)
    s.txt(8, 234.2, "A Cédula belseje", 17, "X", szin="#fff3ea")
    s.txt(8, 240, f"{len(C)} crate, {ossz:.0f} KiB gépi kód a cargo-bloat becslése szerint. A terület a mérettel arányos.", 9.5, "R", szin="#f3cdb8")
    x = 184
    for i, (n, _, c, _) in enumerate(CSALAD):
        u, v = x + (i % 3) * 52, 233.6 + (i // 3) * 6.4
        s.rect(u, v - 2.9, 3.6, 3.6, c, "#f3cdb8", 0.15)
        s.txt(u + 5.2, v, n, 9.5, "R", szin="#fff3ea")
    s.ment(KI + "/elozek_hatso.svg")


def sav():
    """Hátlapi sáv: a harmincnégy fejezet kapuja egymás mellett. Fent a harminckettes, lent az egyes ablak."""
    s = S(132, 17)
    for i in range(1, NF + 1):
        for k in range(6):
            be = i >> (5 - k) & 1
            s.rect((i - 1) * 3.93, k * 2.95, 2.2, 2.2, REZ if be else "#fcfaf5", r=0.25, op=1 if be else 0.16)
    s.ment(KI + "/sav.svg")


# ---------- borítókép: a hátlap és a címlap egyetlen körképe, 396 × 246 mm, a széleken tükrözött ráhagyással ----------
# a szerző, a cím két sora és az alcím helye a körképen, a puha és a keménytáblás kötéshez együtt
FELIRAT = ((237, 30.5, 290, 42.5), (237, 41, 300, 74), (237, 66.5, 353, 90), (237, 95, 303, 107))


def egvetulet(dx, dy):
    """A címlap képének bal felső sarkához mérve; a Hyadok a cím mellett, a Plejádok a jobb felső sarokban."""
    return csillag.vetulet(68.0, 17.0, 3.4, dx + 124, dy + 44)


def korkep():
    """borito_korkep.jpg: 414 × 282 mm. A címlap képe a 220. milliméternél kezdődik, fönt, lent és jobbra 18 mm ráhagyás van."""
    b, c = (np.asarray(Image.open(f"{KEP}/{n}.jpg").convert("RGB")) for n in ("hatkep", "boritokep"))
    k = np.concatenate((b, c), axis=1)
    Image.fromarray(np.pad(k, ((180, 180), (0, 180), (0, 0)), mode="reflect")).save(KI + "/borito_korkep.jpg", quality=90)
    csillag.egbolt(414, 282, 18 + 129, egvetulet(220, 18), FELIRAT).ment(KI + "/borito_csillagok.svg")


def csillagoskep():
    """A címlap képe a csillagokkal, szöveg nélkül, a képernyős változathoz."""
    csillag.egbolt(176, 246, 129, egvetulet(0, 0)).ment(KI + "/borito_eg.svg")
    p = f"{GY}/04_FORRAS/typst/borito_eg.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(
            '#set page(width: 176mm, height: 246mm, margin: 0mm)\n#place(image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 176mm))\n#place(image("/01_BORITO_ELOZEK/borito_eg.svg", width: 176mm))\n'
        )
    k = Image.open(io.BytesIO(typst.compile(p, root=GY, format="png", ppi=254))).convert("RGB")
    k.save(KI + "/boritokep_csillagokkal.jpg", quality=90)


def ty(t):
    return t.replace("'", "’")


def borito(nev, w, h, ger, kif, perem=0.0):
    """w x h: egy tábla mérete, ger: gerinc, kif: kifutó vagy behajtás, perem: a kötés nyílása."""
    W, H = 2 * w + ger + 2 * kif, h + 2 * kif
    ex = kif + w + ger
    kx, ky = (W - 414, 0) if perem else (W - 396, -18)
    t = f"""#set page(width: {W}mm, height: {H}mm, margin: 0mm, fill: rgb("{TINTA}"))
#set document(title: "{CIM}, borító", author: "{SZERZO}")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("{PAPIR}"), hyphenate: false)
#set par(justify: false)
#place(top + left, dx: {kx}mm, dy: {ky}mm, image("/01_BORITO_ELOZEK/borito_korkep.jpg", width: 414mm, height: 282mm))
#place(top + left, dx: {kx}mm, dy: {ky}mm, image("/01_BORITO_ELOZEK/borito_csillagok.svg", width: 414mm, height: 282mm))
#place(top + left, rect(width: {ex}mm, height: {H}mm, fill: gradient.linear((rgb("#0d1626e0"), 0%), (rgb("#0d1626dc"), 66%), (rgb("#0d1626b0"), 84%), (rgb("#0d162690"), 100%), angle: 90deg)))
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 15}mm, text(size: 14pt, weight: 500)[{SZERZO}])
#place(top + left, dx: {ex + perem + 15}mm, dy: {kif + 30}mm, par(leading: 5.4mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 64pt, weight: 800)[{CIM.replace(" és ", " \\ és ")}]))
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 79}mm, text(size: 16pt, weight: 500)[{ALCIM}])
#place(top + left, dx: {kif + 18}mm, dy: {kif + 24}mm, block(width: {w - 38 - perem}mm)[
  #text(size: 21pt, weight: 800, fill: rgb("{REZ}").lighten(20%))[Két ház, egy híd, egy kapu.]
  #v(5mm)
  #set text(font: "Konyv Serif", size: 11pt)
  #set par(leading: 0.74em, spacing: 1.2em)
  {(chr(10) * 2).join(ty(x) for x in HAT)}
])
#place(top + left, dx: {kif + 18}mm, dy: {kif + h - 58}mm, text(size: 11pt, weight: 500)[A kapu ablakai számolnak. Meddig?])
#place(top + left, dx: {kif + 18}mm, dy: {kif + h - 47}mm, image("/01_BORITO_ELOZEK/sav.svg", width: {w - 38 - perem}mm))
#place(top + left, dx: {kif + 18}mm, dy: {kif + h - 22}mm, text(size: 10pt)[Rust #h(3mm) TypeScript #h(3mm) macOS, Windows, Linux #h(3mm) Minősítés: doktrína])
"""
    if ger >= 7:
        t += f"""#place(top + left, dx: {kif + w}mm, dy: 0mm, box(width: {ger}mm, height: {H}mm, align(center + horizon, rotate(90deg, reflow: true, box(width: {h - 34}mm)[#set align(horizon)
#text(size: {min(17, ger * 1.5):.1f}pt, weight: 800)[{CIM}] #h(1fr) #text(size: {min(12, ger):.1f}pt)[{SZERZO}]]))))
"""
    p = f"{GY}/04_FORRAS/typst/{nev}.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=f"{KI}/{nev}.pdf", root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def elozekpdf():
    for n, c in (("elozek_elso", csillag.EG), ("elozek_hatso", "#2b1208")):
        p = f"{GY}/04_FORRAS/typst/{n}.typ"
        with open(p, "w", encoding="utf-8") as f:
            f.write(
                f'#set document(title: "{CIM}, előzék", author: "{SZERZO}")\n#set page(width: 346mm, height: 246mm, margin: 0mm, fill: rgb("{c}"))\n#image("/01_BORITO_ELOZEK/{n}.svg", width: 346mm)\n'
            )
        typst.compile(p, output=f"{KI}/{n}.pdf", root=GY)


def main(n):
    minta()
    sav()
    savok()
    elozek()
    elozek2()
    elozekpdf()
    korkep()
    csillagoskep()
    ger = math.ceil(n / 2 * PAPIRVASTAG * 2) / 2 + 0.5
    borito("borito_puha", 170, 240, ger, 3)
    # keménytáblás: 3 mm-rel nagyobb tábla, 2,5 mm lemez, 8 mm nyílás, 18 mm behajtás
    borito("borito_kemenytablas", 176, 246, ger + 6, 18, 8)
    print("gerinc:", ger, "mm; keménytáblás gerinc:", ger + 6, "mm")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 256)
