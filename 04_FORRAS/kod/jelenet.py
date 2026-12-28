"""A könyv visszatérő képe síkban: üvegház, vasház, köztük híd és kapuőrház. A borító, a sávok és a rajzok közös elemei."""

import math


def uveghaz(s, x, y, w, vaz, uveg, op=1.0, lw=0.35, fok=8):
    """Pálmaház: hordóboltozat két vállal. (x, y) a bal alsó sarok, w a szélesség; a magasság 0,62 w."""
    q = w / 22
    s.rect(x, y - 1.2 * q, w, 1.2 * q, vaz)
    fal, r = y - 5.2 * q, w * 0.29
    k = x + w / 2
    # alsó hajó és a középső kupola
    d = f"M{x + 0.6 * q:.3f} {y - 1.2 * q:.3f}V{fal:.3f}Q{x + 0.9 * q:.3f} {fal - 2.6 * q:.3f} {k - r * 0.86:.3f} {fal - 3.0 * q:.3f}V{fal - 4.2 * q:.3f}C{k - r * 0.86:.3f} {fal - 9.6 * q:.3f} {k + r * 0.86:.3f} {fal - 9.6 * q:.3f} {k + r * 0.86:.3f} {fal - 4.2 * q:.3f}V{fal - 3.0 * q:.3f}Q{x + w - 0.9 * q:.3f} {fal - 2.6 * q:.3f} {x + w - 0.6 * q:.3f} {fal:.3f}V{y - 1.2 * q:.3f}Z"
    s.path(d, uveg, vaz, lw * 1.25, op=op)
    for i in range(1, fok * 2):
        a = x + w * i / (fok * 2)
        u = (a - x) / w
        if abs(a - k) < r * 0.84:
            z = (a - k) / (r * 0.86)
            fent = fal - 4.2 * q - 4.05 * q * math.sqrt(max(0, 1 - abs(z) ** 2.4))
        else:
            v = min(u, 1 - u) / 0.25
            fent = fal - 3.0 * q * min(1, max(0, 0.32 + 0.72 * v) ** 0.6)
        s.line(a, y - 1.2 * q, a, fent, vaz, lw * 0.62)
    for h in (y - 3.2 * q, fal):
        s.line(x + 0.6 * q, h, x + w - 0.6 * q, h, vaz, lw * 0.62)
    s.line(k - r * 0.86, fal - 3.0 * q, k + r * 0.86, fal - 3.0 * q, vaz, lw)
    s.line(k, fal - 8.25 * q, k, fal - 10.4 * q, vaz, lw)
    s.circ(k, fal - 10.7 * q, 0.42 * q, vaz)


def vashaz(s, x, y, w, test, vonal, feny, fust=None, lw=0.35, ajto=None):
    """Hullámlemezből épült műhely kéménnyel. (x, y) a bal alsó sarok; a magasság 0,6 w."""
    q = w / 22
    fal, ger = y - 7.2 * q, y - 11.6 * q
    s.rect(x + 16.2 * q, y - 17 * q, 2.6 * q, 9 * q, test, vonal, lw)
    s.rect(x + 15.7 * q, y - 17.7 * q, 3.6 * q, 1.0 * q, test, vonal, lw)
    if fust:
        for i in range(4):
            s.circ(x + 17.6 * q + i * 1.9 * q, y - 19.2 * q - i * 1.15 * q, (0.75 + 0.35 * i) * q, fust, op=round(0.62 - i * 0.12, 2))
    s.poly([(x - 0.8 * q, fal), (x + 2.6 * q, ger), (x + w - 2.6 * q, ger), (x + w + 0.8 * q, fal)], test, vonal, lw * 1.2)
    s.rect(x, fal, w, 7.2 * q, test, vonal, lw * 1.2)
    n = 26
    for i in range(1, n):
        a = x + w * i / n
        s.line(a, fal, a, y, vonal, lw * 0.5, op=0.65)
        b = x + 2.6 * q + (w - 5.2 * q) * i / n
        s.line(a, fal, b, ger, vonal, lw * 0.5, op=0.5)
    s.rect(x + 3.4 * q, y - 5 * q, 3.2 * q, 2.6 * q, feny, vonal, lw)
    s.line(x + 5 * q, y - 5 * q, x + 5 * q, y - 2.4 * q, vonal, lw * 0.7)
    s.rect(x + 10 * q, y - 5.4 * q, 4.2 * q, 5.4 * q, ajto or vonal, vonal, lw)
    s.line(x + 12.1 * q, y - 5.4 * q, x + 12.1 * q, y, vonal, lw * 0.7)


def bitek(n, k=6):
    return [n >> (k - 1 - i) & 1 for i in range(k)]


def hid(s, x1, x2, y, viz, ko, vonal, feny, sotet, szam, lw=0.35, q=1.0):
    """Négyíves kőhíd x1 és x2 között; y a pálya szintje, viz a vízszint. A közepén kapuőrház, hat ablakkal: a világító egy, a sötét nulla."""
    w, k = x2 - x1, (x1 + x2) / 2
    s.rect(x1, y, w, 2.2 * q, ko, vonal, lw)
    n = 4
    ny = (w - (n + 1) * 1.9 * q) / n
    d = f"M{x1:.3f} {y + 2.2 * q:.3f}H{x2:.3f}V{viz:.3f}"
    for i in reversed(range(n)):
        a = x1 + 1.9 * q + i * (ny + 1.9 * q)
        h = min(viz - y - 3.6 * q, ny * 0.62)
        d += f"H{a + ny:.3f}V{viz - 0.01:.3f}C{a + ny:.3f} {viz - h * 1.32:.3f} {a:.3f} {viz - h * 1.32:.3f} {a:.3f} {viz:.3f}"
    s.path(d + f"H{x1:.3f}Z", ko, vonal, lw)
    # pártázat a korláton
    for i in range(int(w / (2.1 * q))):
        s.rect(x1 + 0.5 * q + i * 2.1 * q, y - 0.95 * q, 1.1 * q, 0.95 * q, ko, vonal, lw * 0.6)
    b, m = 15.6 * q, 13.6 * q
    s.rect(k - b / 2, y - m, b, m + 2.2 * q, ko, vonal, lw * 1.2)
    s.rect(k - b / 2 - 0.9 * q, y - m - 1.3 * q, b + 1.8 * q, 1.3 * q, ko, vonal, lw)
    s.poly([(k - b / 2 - 1.5 * q, y - m - 1.3 * q), (k - 3.4 * q, y - m - 7.2 * q), (k + 3.4 * q, y - m - 7.2 * q), (k + b / 2 + 1.5 * q, y - m - 1.3 * q)], sotet, vonal, lw * 1.2)
    s.line(k - 3.4 * q, y - m - 7.2 * q, k - 3.4 * q, y - m - 9 * q, vonal, lw)
    s.line(k + 3.4 * q, y - m - 7.2 * q, k + 3.4 * q, y - m - 9 * q, vonal, lw)
    a, h, koz = 1.45 * q, 2.7 * q, 2.3 * q
    x0 = k - (6 * a + 5 * (koz - a)) / 2
    for i, e in enumerate(bitek(szam)):
        ax = x0 + i * koz
        ay = y - m + 3.2 * q
        s.path(f"M{ax:.3f} {ay + h:.3f}V{ay + a / 2:.3f}A{a / 2:.3f} {a / 2:.3f} 0 0 1 {ax + a:.3f} {ay + a / 2:.3f}V{ay + h:.3f}Z", feny if e else sotet, vonal, lw * 0.8)
    s.path(f"M{k - 2.1 * q:.3f} {y:.3f}V{y - 3.2 * q:.3f}A{2.1 * q:.3f} {2.1 * q:.3f} 0 0 1 {k + 2.1 * q:.3f} {y - 3.2 * q:.3f}V{y:.3f}Z", sotet, vonal, lw)
    for i in range(1, 4):
        s.line(k - 2.1 * q + i * 1.05 * q, y - 0.2 * q, k - 2.1 * q + i * 1.05 * q, y - 4.6 * q, vonal, lw * 0.6)


def sziget(s, x1, x2, y, viz, szin, mag=5):
    """Sziklás part lépcsős éle; y a fennsík, viz a vízszint."""
    w = x2 - x1
    P = [(x1, viz)]
    L = (0.0, 0.05, 0.09, 0.14)
    for i, a in enumerate(L):
        f = viz - (viz - y) * (0.42 + 0.58 * i / (len(L) - 1)) + 0.5 * math.sin(mag + i * 2.1)
        P += [(x1 + w * a, f if i < 3 else y)]
    for i, a in reversed(list(enumerate(L))):
        f = viz - (viz - y) * (0.36 + 0.64 * i / (len(L) - 1)) + 0.5 * math.sin(mag * 2 + i * 1.7)
        P += [(x2 - w * a, f if i < 3 else y)]
    s.poly([*P, (x2, viz)], szin)


def hullam(s, x1, x2, y, szin, lw=0.3, sorok=3, op=0.8, mag=1):
    for j in range(sorok):
        k = (mag * 7 + j * 11) % 13
        x = x1 + k
        while x < x2 - 6:
            h = 4 + (k * 5 + int(x)) % 9
            s.path(f"M{x:.2f} {y + j * 2.6:.2f}q{h / 4:.2f} -0.7 {h / 2:.2f} 0t{h / 2:.2f} 0", None, szin, lw, op=op)
            k = (k * 5 + 3) % 17
            x += h + 5 + k


def kever(a, b, t):
    """Két szín keveréke: t = 0 az első, 1 a második."""
    A, B = ([int(h[i : i + 2], 16) for i in (1, 3, 5)] for h in (a, b))
    return "#" + "".join(f"{round(p + (q - p) * t):02x}" for p, q in zip(A, B, strict=True))


def jelenet(s, c, szam, x0, x1, pal, viz, also, q=1.0, lw=0.3, nap=None, fust=True):
    """A teljes kép x0 és x1 között, egyetlen alapszínből. A hídnak a szélesség harminckét százaléka jut."""
    vil, sot, mely = kever(c, "#fcfaf5", 0.86), kever(c, "#0b1017", 0.45), kever(c, "#0b1017", 0.28)
    w = x1 - x0
    if nap is not None:
        s.circ(x0 + w * nap, pal - 8 * q - 21 * q * math.sin(math.pi * nap), 3.1 * q, "#f2cf73")
    s.rect(0, viz, s.w, also - viz, mely)
    h1, h2 = x0 + w * 0.315, x1 - w * 0.315
    sziget(s, x0, h1 + 4 * q, pal, viz + 0.02, sot)
    sziget(s, h2 - 4 * q, x1, pal, viz + 0.02, sot, 9)
    uveghaz(s, x0 + w * 0.045, pal, 22 * q, vil, kever(c, "#bfeceb", 0.55), 0.96, lw)
    vashaz(s, x1 - w * 0.045 - 20 * q, pal, 20 * q, "#b5481d" if c != "#a8401a" else "#7a2a0c", kever(vil, "#f6ddcf", 0.6), "#f7d98a", vil if fust else None, lw, sot)
    hid(s, h1, h2, pal, viz, vil, sot, "#f7c948", sot, szam, lw, q)
    hullam(s, x0 - 4, x1, viz + 2.6 * q, vil, lw * 0.9, 3, 0.5, 1 + szam % 7)
