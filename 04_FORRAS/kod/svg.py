"""Rajzeszköz: milliméteres SVG, a feliratok körvonallá alakítva, így betű nélkül is ugyanúgy látszanak."""

import math
import os

from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.ttLib import TTFont

B = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../betuk")
# ábraszínek: egymástól színtévesztő szemmel is elválnak; az S-betűsek feliratnak valók, a H-betűsek háttérnek
UVEG, ROZSDA, REZ, TENGER = "#14808d", "#c4541f", "#d9a93a", "#33589c"
SUVEG, SROZSDA, SREZ = "#0b6570", "#a8401a", "#7d5a0e"
HUVEG, HROZSDA, HREZ, HTENGER = "#d5e8e9", "#f6ddcf", "#f7e9c8", "#dee5f2"
TINTA, PAPIR, SZURKE, HOMOK, KO = "#17202e", "#fcfaf5", "#5c636f", "#ece8de", "#c7c2b4"
BETUK = {
    "R": "RecursiveSans-Regular",
    "B": "RecursiveSans-Bold",
    "I": "RecursiveSans-Italic",
    "X": "RecursiveSans-ExtraBold",
    "S": "KonyvSerif-Regular",
    "SB": "KonyvSerif-Bold",
    "SI": "KonyvSerif-Italic",
    "K": "RecursiveMono-Regular",
    "KB": "RecursiveMono-Bold",
}
_F = {}


def betu(n):
    if n not in _F:
        f = TTFont(f"{B}/{BETUK[n]}.ttf")
        _F[n] = (f.getGlyphSet(), f.getBestCmap(), f["head"].unitsPerEm, f["hmtx"])
    return _F[n]


def n2(x):
    return f"{x:.3f}".rstrip("0").rstrip(".")


class S:
    """y lefelé nő, egység: mm, betűméret: pont."""

    def __init__(s, w, h, hatter=None):
        s.w, s.h, s.o, s.d, s.k = w, h, [], [], 0
        s.g = {}  # betűforma → (azonosító, körvonal); minden forma egyszer kerül a fájlba
        if hatter:
            s.rect(0, 0, w, h, hatter)

    def _a(s, fill, st, lw, dash, op):
        a = f' fill="{fill or "none"}"'
        if st:
            a += f' stroke="{st}" stroke-width="{n2(lw)}" stroke-linejoin="round" stroke-linecap="round"'
        if dash:
            a += f' stroke-dasharray="{dash}"'
        if op != 1:
            a += f' opacity="{op}"'
        return a

    def rect(s, x, y, w, h, fill=None, st=None, lw=0.25, r=0, dash=None, op=1):
        s.o.append(f'<rect x="{n2(x)}" y="{n2(y)}" width="{n2(w)}" height="{n2(h)}" rx="{n2(r)}"{s._a(fill, st, lw, dash, op)}/>')

    def circ(s, x, y, r, fill=None, st=None, lw=0.25, dash=None, op=1, ry=None):
        s.o.append(f'<ellipse cx="{n2(x)}" cy="{n2(y)}" rx="{n2(r)}" ry="{n2(ry or r)}"{s._a(fill, st, lw, dash, op)}/>')

    def line(s, x1, y1, x2, y2, st=TINTA, lw=0.25, dash=None, op=1):
        s.o.append(f'<path d="M{n2(x1)} {n2(y1)}L{n2(x2)} {n2(y2)}"{s._a(None, st, lw, dash, op)}/>')

    def poly(s, p, fill=None, st=None, lw=0.25, zar=True, dash=None, op=1):
        s.path("M" + "L".join(f"{n2(a)} {n2(b)}" for a, b in p) + ("Z" if zar else ""), fill, st, lw, dash, op)

    def path(s, d, fill=None, st=None, lw=0.25, dash=None, op=1):
        s.o.append(f'<path d="{d}"{s._a(fill, st, lw, dash, op)}/>')

    def nyil(s, x1, y1, x2, y2, st=TINTA, lw=0.4, hd=2.0, dash=None):
        a = math.atan2(y2 - y1, x2 - x1)
        s.line(x1, y1, x2 - hd * 0.7 * math.cos(a), y2 - hd * 0.7 * math.sin(a), st, lw, dash)
        s.poly([(x2, y2)] + [(x2 - hd * math.cos(a + d), y2 - hd * math.sin(a + d)) for d in (0.42, -0.42)], st)

    def iv(s, x1, y1, x2, y2, haj, st=TINTA, lw=0.4, hd=2.0, dash=None):
        mx, my = (x1 + x2) / 2 - (y2 - y1) * haj, (y1 + y2) / 2 + (x2 - x1) * haj
        a = math.atan2(y2 - my, x2 - mx)
        s.path(f"M{n2(x1)} {n2(y1)}Q{n2(mx)} {n2(my)} {n2(x2 - hd * 0.7 * math.cos(a))} {n2(y2 - hd * 0.7 * math.sin(a))}", None, st, lw, dash)
        if hd:
            s.poly([(x2, y2)] + [(x2 - hd * math.cos(a + d), y2 - hd * math.sin(a + d)) for d in (0.42, -0.42)], st)

    def szel(s, t, sz, f="R"):
        _, cm, u, hm = betu(f)
        return sum(hm[cm.get(ord(c), ".notdef")][0] for c in t.replace("'", "’")) / u * sz * 25.4 / 72

    def txt(s, x, y, t, sz=8.5, f="R", al="l", szin=TINTA, rot=0, halo=None):
        t = t.replace("'", "’")
        gs, cm, u, hm = betu(f)
        k = sz * 25.4 / 72 / u
        w = s.szel(t, sz, f)
        x0 = x - (w if al == "r" else w / 2 if al == "c" else 0)
        ax, d = 0, ""
        for c in t:
            g = cm.get(ord(c), ".notdef")
            i = s.forma(f, g, gs)
            if i:
                d += f'<use href="#{i}" x="{ax}"/>'
            ax += hm[g][0]
        r = f"rotate({n2(rot)} {n2(x)} {n2(y)})" if rot else ""
        if d:
            r += f"translate({n2(x0)} {n2(y)})scale({k:.7f} {-k:.7f})"
            if halo:
                s.o.append(f'<g fill="{halo}" stroke="{halo}" stroke-width="{0.9 / k:.0f}" stroke-linejoin="round" transform="{r}">{d}</g>')
            s.o.append(f'<g fill="{szin}" transform="{r}">{d}</g>')
            s.d.append((x0, y - sz * 0.27, x0 + w, y + sz * 0.08, t, rot))
        return w

    def forma(s, f, g, gs):
        """A betűforma azonosítója ebben a rajzban; az üres formának (szóköz) nincs."""
        if (f, g) not in s.g:
            pen = SVGPathPen(gs, ntos=n2)
            gs[g].draw(pen)
            d = pen.getCommands()
            s.g[f, g] = (f"b{len(s.g)}" if d else None, d)
        return s.g[f, g][0]

    def tor(s, x, y, t, mw, sz=8.5, f="R", al="l", szin=TINTA, sk=1.22):
        sor, L = "", []
        for w in t.split(" "):
            if sor and s.szel(sor + " " + w, sz, f) > mw:
                L.append(sor)
                sor = w
            else:
                sor = (sor + " " + w).strip()
        L.append(sor)
        for i, q in enumerate(L):
            s.txt(x, y + i * sz * 25.4 / 72 * sk, q, sz, f, al, szin)
        return y + len(L) * sz * 25.4 / 72 * sk

    def kivag(s, x, y, w, h):
        s.k += 1
        s.o.append(f'<clipPath id="k{s.k}"><rect x="{x}" y="{y}" width="{w}" height="{h}"/></clipPath><g clip-path="url(#k{s.k})">')

    def vege(s):
        s.o.append("</g>")

    def formak(s):
        L = [f'<path id="{i}" d="{d}"/>' for i, d in s.g.values() if i]
        return "<defs>" + "".join(L) + "</defs>" if L else ""

    def ment(s, p):
        for a in s.d:
            if not a[5] and (a[0] < -0.2 or a[2] > s.w + 0.2 or a[1] < -0.2 or a[3] > s.h + 0.2):
                print("KILOG", os.path.basename(p), a[4], [round(q, 1) for q in a[:4]])
        for i, a in enumerate(s.d):
            for b in s.d[i + 1 :]:
                if not a[5] and not b[5] and min(a[2], b[2]) - max(a[0], b[0]) > 0.4 and min(a[3], b[3]) - max(a[1], b[1]) > 0.7:
                    print("FED", os.path.basename(p), "|", a[4], "|", b[4])
        with open(p, "w") as f:
            f.write(f'<svg xmlns="http://www.w3.org/2000/svg" width="{n2(s.w)}mm" height="{n2(s.h)}mm" viewBox="0 0 {n2(s.w)} {n2(s.h)}">' + s.formak() + "".join(s.o) + "</svg>")
