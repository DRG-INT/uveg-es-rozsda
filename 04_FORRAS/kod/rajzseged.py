"""Közös rajzelemek: dobozok, sorok, számozott gombok, kapu. Minden méret milliméter, a betű pontban."""

import math

from svg import HREZ, HUVEG, PAPIR, REZ, SREZ, SROZSDA, SUVEG, SZURKE, TINTA


def doboz(s, x, y, w, h, fill, cim, test="", csz=9.6, tsz=8, szin=TINTA, cszin=None, st=None, pad=2.6, r=0.8, lw=0.35, f="B"):
    """Címkés doboz tördelt szöveggel; visszaadja az utolsó sor alját."""
    s.rect(x, y, w, h, fill, st, lw, r)
    yy = y + pad + csz * 0.27
    if cim:
        yy = s.tor(x + pad, yy, cim, w - 2 * pad, csz, f, szin=cszin or szin) + 0.5
    if test:
        yy = s.tor(x + pad, yy, test, w - 2 * pad, tsz, "R", szin=szin)
    if yy - tsz * 0.35 > y + h + 0.3:
        print("TÚLLÓG a doboz szövege:", cim, round(yy - y - h, 1))
    return yy


def kozep(s, x, y, w, h, fill, L, sz=8.4, f="B", szin=TINTA, st=None, r=0.8, lw=0.35, sk=1.22):
    """Doboz, benne középre zárt sorok; egy sor lehet (szöveg, méret, betű, szín) is."""
    s.rect(x, y, w, h, fill, st, lw, r)
    L = [q if isinstance(q, tuple) else (q, sz, f, szin) for q in L]
    m = [q[1] * 25.4 / 72 * sk for q in L]
    yy = y + (h - sum(m)) / 2
    for q, a in zip(L, m, strict=True):
        s.txt(x + w / 2, yy + a * 0.76, q[0], q[1], q[2], "c", q[3])
        if s.szel(q[0], q[1], q[2]) > w - 1.6:
            print("SZÉLES a dobozhoz:", q[0], round(s.szel(q[0], q[1], q[2]) - w, 1))
        yy += a


def sorok(s, x, y, L, sz=8, f="R", al="l", szin=TINTA, sk=1.24, halo=None):
    for i, q in enumerate(L):
        s.txt(x, y + i * sz * 25.4 / 72 * sk, q, sz, f, al, szin, halo=halo)
    return y + len(L) * sz * 25.4 / 72 * sk


def gomb(s, x, y, n, szin=TINTA, r=2.5, sz=8.6):
    s.circ(x, y, r, szin)
    s.txt(x, y + sz * 0.122, str(n), sz, "B", "c", PAPIR)


def pipa(s, x, y, szin=SUVEG, m=1.0, lw=0.6):
    s.poly([(x - 1.3 * m, y), (x - 0.35 * m, y + 1.0 * m), (x + 1.4 * m, y - 1.2 * m)], None, szin, lw, False)


def iksz(s, x, y, szin=SROZSDA, m=1.0, lw=0.6):
    s.line(x - m, y - m, x + m, y + m, szin, lw)
    s.line(x - m, y + m, x + m, y - m, szin, lw)


def kapu(s, x, y, w, h, fill=HREZ, st=REZ, lw=0.6, racs=3):
    """Boltíves kapu; (x, y) a bal alsó sarok."""
    r = w / 2
    s.path(f"M{x:.2f} {y:.2f}V{y - h + r:.2f}A{r:.2f} {r:.2f} 0 0 1 {x + w:.2f} {y - h + r:.2f}V{y:.2f}Z", fill, st, lw)
    for i in range(1, racs + 1):
        a = x + w * i / (racs + 1)
        f = y - h + r - math.sqrt(max(0, r * r - (a - x - r) ** 2))
        s.line(a, y, a, f, st, lw * 0.55)


def jelmagy(s, x, y, L, sz=8, koz=4.5, negyzet=False):
    """Vízszintes jelmagyarázat: (szín, felirat) párok."""
    for c, t in L:
        if negyzet:
            s.rect(x, y - 2.1, 3.2, 2.4, c, r=0.3)
            x += 4.4
        else:
            s.circ(x + 1.2, y - 0.95, 1.2, c)
            x += 3.6
        x += s.txt(x, y, t, sz) + koz
    return x


SZEREP = {"lap": (HUVEG, SUVEG), "kapu": (HREZ, SREZ), "szurke": ("#ece8de", SZURKE)}
