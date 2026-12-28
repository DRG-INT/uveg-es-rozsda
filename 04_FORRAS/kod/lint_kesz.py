"""A kész PDF és HTML ellenőrzése: terjedelem, betűk, hiányzó jelek, kilógás, tiltott szavak, hivatkozások."""

import collections
import html.parser
import os
import re
import sys

import pymupdf

from lint_szoveg import TILTOTT
from tordel import FNEV, GY

MM = 72 / 25.4
K = GY + "/00_KESZ_KONYV/"
hiba = []


JELOLES = re.compile(r"\{[A-Z]+|\[@|\*\*|~~~|`|(?<!%)[^\W\d]'")


def szoveges(p):
    """Az oldal szövege a kódbetűs részek nélkül."""
    return " ".join(s["text"] for b in p.get_text("dict")["blocks"] for q in b.get("lines", ()) for s in q["spans"] if "Mono" not in s["font"])


def pdf(f, w, h, tol, ig):
    d = pymupdf.open(f)
    nev = os.path.basename(f)
    if not tol <= len(d) <= ig:
        hiba.append(f"{nev}: {len(d)} oldal")
    betuk = set()
    for i, p in enumerate(d, 1):
        if abs(p.rect.width / MM - w) > 0.2 or abs(p.rect.height / MM - h) > 0.2:
            hiba.append(f"{nev} {i}. oldal: rossz méret {p.rect.width / MM:.1f} x {p.rect.height / MM:.1f}")
        t = p.get_text()
        if TILTOTT.search(t):
            hiba.append(f"{nev} {i}: tiltott szó: {TILTOTT.search(t)[0]}")
        if re.search("[\ufffd\x00]", t):
            hiba.append(f"{nev} {i}: hiányzó betűjel")
        if m := JELOLES.search(szoveges(p)):
            hiba.append(f"{nev} {i}: feldolgozatlan jelölés: {m[0]}")
        for x in p.get_fonts():
            betuk.add(x[3].split("+")[-1])
            if x[1] == "n/a":
                hiba.append(f"{nev} {i}: nem beágyazott betű {x[3]}")
        if w == 170 and 4 < i <= len(d) - 4 and t.strip():
            for b in p.get_text("blocks"):
                if b[6] == 0 and (b[0] < 14 * MM or b[2] > (w - 14) * MM or b[1] < 8 * MM or b[3] > (h - 8) * MM):
                    hiba.append(f"{nev} {i}: margón kívüli szöveg: {b[4][:40]!r}")
        for l in p.get_links():
            if l["kind"] == pymupdf.LINK_GOTO and not 0 <= l["page"] < len(d):
                hiba.append(f"{nev} {i}: rossz belső hivatkozás")
    if TILTOTT.search(str(d.metadata)) or (d.get_xml_metadata() and TILTOTT.search(d.get_xml_metadata())):
        hiba.append(f"{nev}: tiltott szó a metaadatokban")
    print(f"{nev}: {len(d)} oldal, betűk: {', '.join(sorted(betuk))}, {os.path.getsize(f) / 1e6:.1f} MB, szerző: {d.metadata['author']}")


class E(html.parser.HTMLParser):
    URES = {"meta", "img", "br", "wbr", "hr", "link", "input", "circle", "rect", "path"}

    def __init__(s):
        super().__init__()
        s.v, s.id, s.hr, s.img, s.sz = [], collections.Counter(), set(), 0, []

    def handle_starttag(s, t, a):
        a = dict(a)
        if t not in s.URES:
            s.v.append(t)
        if a.get("id"):
            s.id[a["id"]] += 1
        if (a.get("href") or "").startswith("#"):
            s.hr.add(a["href"][1:])
        for k in ("src", "href"):
            if t != "a" and (a.get(k) or "data:")[:5] != "data:":
                hiba.append(f"HTML: külső erőforrás {a[k][:60]}")
        if t == "img":
            s.img += 1
            if "alt" not in a:
                hiba.append("HTML: kép alt nélkül")

    def handle_startendtag(s, t, a):
        pass

    def handle_endtag(s, t):
        if not s.v or s.v.pop() != t:
            hiba.append(f"HTML: rosszul zárt elem </{t}> {s.getpos()}")

    def handle_data(s, d):
        if s.v and not {"style", "script", "pre", "code"} & set(s.v):
            s.sz.append(d)


def htm(f):
    with open(f, encoding="utf-8") as h:
        t = h.read()
    e = E()
    e.feed(t)
    sz = " ".join(e.sz)
    hiba.extend(f"HTML: nincs ilyen horgony: {x}" for x in e.hr - set(e.id))
    hiba.extend(f"HTML: ismétlődő azonosító: {k}" for k, n in e.id.items() if n > 1)
    if m := TILTOTT.search(re.sub(r"base64,[A-Za-z0-9+/=]+", "", t)):
        hiba.append(f"HTML: tiltott szó {m[0]}")
    if m := JELOLES.search(sz):
        hiba.append(f"HTML: feldolgozatlan jelölés: {sz[max(0, m.start() - 30) : m.end() + 30]}")
    print(f"HTML: {len(sz.split())} szó, {e.img} kép, {len(e.hr)} belső cél, {len(t) / 1e6:.1f} MB")


pdf(K + FNEV + ".pdf", 170, 240, 132, 441)
pdf(K + FNEV + "_nyomdai_belivek.pdf", 176, 246, 132, 441)
for x in sorted(os.listdir(GY + "/01_BORITO_ELOZEK")):
    if x.endswith(".pdf"):
        d = pymupdf.open(GY + "/01_BORITO_ELOZEK/" + x)
        print(x, f"{d[0].rect.width / MM:.1f} x {d[0].rect.height / MM:.1f} mm", len(d), "oldal")
htm(K + FNEV + ".html")
print(*hiba, sep="\n")
print("hiba:", len(hiba))
sys.exit(bool(hiba))
