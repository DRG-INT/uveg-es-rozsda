"""A teljes könyv elkészítése egy paranccsal: ábrák, borító, előzék, PDF-ek, HTML.
epit.py          minden
epit.py gyors    az ábrák újrarajzolása nélkül"""

import os
import subprocess
import sys

import pymupdf

import borito
import tordel

GY = tordel.GY
KESZ = GY + "/00_KESZ_KONYV"
MM = 72 / 25.4
META = {"title": tordel.CIM, "author": tordel.SZERZO, "subject": tordel.ALCIM, "keywords": "Tauri, Rust, TypeScript, asztali program, webnézet, jogosultság", "creator": "", "producer": ""}


def vagott(cel, forras, oldal, x, y, w, h):
    """Egy oldal kivágata (mm) új oldalként."""
    p = cel.new_page(width=w * MM, height=h * MM)
    p.show_pdf_page(p.rect, forras, oldal, clip=pymupdf.Rect(x * MM, y * MM, (x + w) * MM, (y + h) * MM))


def ures(d):
    """Üres lap a dokumentum végére, az első oldal méretében."""
    d.new_page(width=d[0].rect.width, height=d[0].rect.height)


def olvaso():
    """Olvasó-PDF. A belívre épül, így a belső ugrások megmaradnak.
    Az előzék belső lapja üres: kétoldalas nézetben a páratlan oldal jobbra esik, mint a könyvben."""
    d = pymupdf.open(GY + "/04_FORRAS/typst/belso.pdf")
    toc = d.get_toc()
    for p in d:
        p.set_cropbox(pymupdf.Rect(3 * MM, 3 * MM, 173 * MM, 243 * MM))
    if len(d) % 2:
        ures(d)
    n = len(d)
    elol, hatul = pymupdf.open(), pymupdf.open()
    with pymupdf.open(borito.KI + "/borito_puha.pdf") as b, pymupdf.open(borito.KI + "/elozek_elso.pdf") as e, pymupdf.open(borito.KI + "/elozek_hatso.pdf") as f:
        W = b[0].rect.width / MM
        vagott(elol, b, 0, W - 173, 3, 170, 240)
        vagott(elol, e, 0, 3, 3, 170, 240)
        vagott(elol, e, 0, 173, 3, 170, 240)
        ures(elol)
        vagott(hatul, f, 0, 3, 3, 170, 240)
        vagott(hatul, f, 0, 173, 3, 170, 240)
        vagott(hatul, b, 0, 3, 3, 170, 240)
        ures(hatul)
        hatul.move_page(3, 0)
    d.insert_pdf(elol, start_at=0)
    d.insert_pdf(hatul)
    d.set_toc([[1, "Borító", 1]] + [[max(1, s if i else 1), c, p + 4] for i, (s, c, p) in enumerate(toc)])
    d.set_page_labels(
        [{"startpage": 0, "prefix": "B", "style": "D", "firstpagenum": 1}, {"startpage": 4, "style": "D", "firstpagenum": 1}, {"startpage": 4 + n, "prefix": "H", "style": "D", "firstpagenum": 1}]
    )
    d.set_metadata(META)
    d.save(KESZ + f"/{tordel.FNEV}.pdf", garbage=3, deflate=True)


def nyomdai():
    d = pymupdf.open(GY + "/04_FORRAS/typst/belso.pdf")
    while len(d) % 8:  # üres oldalak, hogy a terjedelem ívekre osztható legyen
        ures(d)
    for p in d:
        p.set_trimbox(pymupdf.Rect(3 * MM, 3 * MM, 173 * MM, 243 * MM))
    d.set_metadata(META)
    d.save(KESZ + f"/{tordel.FNEV}_nyomdai_belivek.pdf", garbage=3, deflate=True)


def fut(*L):
    for f in L:
        subprocess.run([sys.executable, os.path.join(tordel.ITT, f)], check=True, stdout=subprocess.DEVNULL)


def main():
    os.makedirs(KESZ, exist_ok=True)
    if len(sys.argv) < 2:
        fut("utomunka.py", "rajz.py", "levag.py")
        borito.minta()  # a részek és a fejezetek fejléce a belívhez kell
        borito.savok()
        fut("illeszt.py")
    n = tordel.pdf()
    borito.main(-(-n // 8) * 8)  # a nyomdai terjedelemhez
    olvaso()
    nyomdai()
    tordel.fhtml()
    print("HIÁNYZÓ KÉPEK:", len(tordel.HIANY))
    sys.exit(bool(tordel.HIANY))


if __name__ == "__main__":
    main()
