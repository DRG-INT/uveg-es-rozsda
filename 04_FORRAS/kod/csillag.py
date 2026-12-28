"""A Bika és környéke: csillagok helye, fényessége és színe a Yale-féle katalógusból, a Hyadok távolsága a Hipparcosból."""

import csv
import gzip
import math
import os

from svg import S

ADAT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/adat/csillag")
GOROG = dict(zip("Alp Bet Gam Del Eps Zet Eta The Iot Kap Lam Mu Nu Xi Omi Pi Rho Sig Tau Ups Phi Chi Psi Ome".split(), "αβγδεζηθικλμνξοπρστυφχψω", strict=True))
FELSO = {"1": "¹", "2": "²", "3": "³"}
EG, RACS, FELIRAT = "#101c31", "#2a3d5c", "#c9d4e4"


def katalogus():
    """(rektaszcenzió fok, deklináció fok, fényesség, B–V, betű, csillagkép)"""
    ki = []
    with gzip.open(f"{ADAT}/bsc5.dat.gz", "rt", encoding="latin-1") as f:
        for q in f:
            try:
                ra = (int(q[75:77]) + int(q[77:79]) / 60 + float(q[79:83]) / 3600) * 15
                de = (-1 if q[83] == "-" else 1) * (int(q[84:86]) + int(q[86:88]) / 60 + int(q[88:90]) / 3600)
                ki.append((ra, de, float(q[102:107]), float(q[109:114].strip() or 0), q[7:11].strip(), q[11:14].strip()))
            except ValueError:
                continue
    return ki


def hyadok():
    """A halmaz távolságában álló csillagok: 20–24 ezred ívmásodperc parallaxis, 42–50 parszek."""
    with open(f"{ADAT}/hip_bika.csv", encoding="utf-8") as f:
        return [(float(r["ra"]), float(r["de"])) for r in csv.DictReader(f) if r["plx"] and 20 <= float(r["plx"]) <= 24 and math.hypot((float(r["ra"]) - 67) * 0.96, float(r["de"]) - 16) < 9]


def vetulet(ra0, de0, k, x0, y0):
    """Sztereografikus vetület; k: milliméter fokonként, kelet balra."""
    a0, d0 = math.radians(ra0), math.radians(de0)

    def f(ra, de):
        a, d = math.radians(ra) - a0, math.radians(de)
        n = 1 + math.sin(d0) * math.sin(d) + math.cos(d0) * math.cos(d) * math.cos(a)
        m = 2 * math.degrees(1) * k / n
        return x0 - m * math.cos(d) * math.sin(a), y0 - m * (math.cos(d0) * math.sin(d) - math.sin(d0) * math.cos(d) * math.cos(a))

    return f


def szine(bv):
    """A B–V színindexből képernyőszín, a valóságosnál kicsit telítettebben."""
    L = ((-0.3, (176, 203, 255)), (0.0, (214, 228, 255)), (0.4, (255, 250, 240)), (0.8, (255, 231, 190)), (1.2, (255, 206, 146)), (1.7, (255, 172, 112)))
    if bv <= L[0][0]:
        c = L[0][1]
    elif bv >= L[-1][0]:
        c = L[-1][1]
    else:
        i = next(i for i in range(len(L) - 1) if L[i][0] <= bv <= L[i + 1][0])
        t = (bv - L[i][0]) / (L[i + 1][0] - L[i][0])
        c = [p + (q - p) * t for p, q in zip(L[i][1], L[i + 1][1], strict=True)]
    return "#" + "".join(f"{round(v):02x}" for v in c)


def sugar(m, alap=0.24, sz=0.42):
    return alap + sz * max(0, 6.4 - m) ** 1.28 / 3.2


def terkep():
    """Első előzék, 346 × 246 mm: a Bika csillagképe. A théta Tauri neve szándékosan hiányzik."""
    s = S(346, 246, EG)
    s.kivag(0, 0, 346, 246)
    f = vetulet(73.0, 17.6, 8.6, 179, 125)  # a közepe kicsit jobbra, így a hajtásba nem esik név
    for ra in range(45, 105, 5):
        s.poly([f(ra, d) for d in range(0, 37, 2)], None, RACS, 0.22, False)
    for de in range(0, 36, 5):
        s.poly([f(ra, de) for ra in range(44, 104, 2)], None, RACS, 0.22, False)
    e = math.radians(23.4393)
    P = []
    for lam in range(48, 98, 2):
        la = math.radians(lam)
        P.append(f(math.degrees(math.atan2(math.sin(la) * math.cos(e), math.cos(la))), math.degrees(math.asin(math.sin(e) * math.sin(la)))))
    s.poly(P, None, "#d9a93a", 0.35, False, "2.4 1.8", 0.8)
    K = katalogus()
    B = {(b, c): (ra, de) for ra, de, _, _, b, c in K if b}
    vonal = (("Bet", "Tau Tau", "Eps", "Del1", "Gam", "The2", "Alp", "Zet"), ("Gam", "Lam", "Xi", "Omi"))
    for L in vonal:
        q = [f(*B[(b.split()[0], "Tau")]) for b in L]
        for (x1, y1), (x2, y2) in zip(q, q[1:], strict=False):
            h = math.hypot(x2 - x1, y2 - y1)
            if h > 9:
                u, v = (x2 - x1) / h, (y2 - y1) / h
                s.line(x1 + u * 3.4, y1 + v * 3.4, x2 - u * 3.4, y2 - v * 3.4, "#4f6d97", 0.4)
    for ra, de in hyadok():
        s.circ(*f(ra, de), 1.35, None, "#5fb3b3", 0.22, op=0.75)
    for ra, de, m, bv, _, _ in sorted(K, key=lambda x: -x[2]):
        x, y = f(ra, de) if 40 < ra < 110 and -5 < de < 42 else (-9, -9)
        if -4 < x < 350 and -4 < y < 250:
            r = sugar(m)
            if m < 2:
                s.circ(x, y, r * 1.9, szine(bv), op=0.13)
            s.circ(x, y, r, szine(bv), EG, 0.16)
    hol = {
        "Alp": (-32.6, 6.8, "r"),
        "Bet": (2.6, 0.2, "l"),
        "Gam": (2.0, -1.8, "l"),
        "Del1": (2.2, -2.0, "l"),
        "Del3": (-2.4, -1.4, "r"),
        "Eps": (-2.6, 3.0, "r"),
        "Zet": (0.8, -2.8, "l"),
        "Eta": (0, -2.6, "c"),
        "Kap1": (2.6, 2.6, "l"),
        "Lam": (1.4, -2.0, "l"),
        "Pi": (-1.6, 3.4, "r"),
        "Sig2": (-1.6, 5.6, "r"),
        "Ups": (-2.6, -0.4, "r"),
    }
    for ra, de, _, _, b, c in K:
        if c != "Tau" or not b or b.startswith("The"):
            continue
        g = GOROG.get(b.rstrip("0123456789").strip())
        x, y = f(ra, de)
        if not g or not (4 < x < 342 and 4 < y < 242) or b in ("Kap2", "Sig1", "Del2"):
            continue
        dx, dy, al = hol.get(b, (2.4, 2.4, "l"))
        s.txt(x + dx, y + dy, g + FELSO.get(b[-1], ""), 13, "SI", al, FELIRAT)
    for t, ra, de, dx, dy, al, sz in (
        ("Aldebaran", *B[("Alp", "Tau")], -9.6, 6.8, "r", 12),
        ("Elnath", *B[("Bet", "Tau")], 6.6, 0.2, "l", 12),
        ("Plejádok", 56.75, 24.1, 9.5, -7.5, "l", 13),
        ("Hyadok", 65.2, 14.1, 6, 8, "l", 13),
        ("Betelgeuse", *B[("Alp", "Ori")], 6, 2, "l", 11),
        ("Bellatrix", *B[("Gam", "Ori")], 5, 2, "l", 11),
        ("Capella felé", 79.0, 29.4, 0, 0, "c", 10),
    ):
        x, y = f(ra, de)
        s.txt(x + dx, y + dy, t, sz, "SI" if t.endswith("felé") else "S", al, "#8fa3bf" if t.endswith("felé") else "#eef2f7")
    x, y = f(79.0, 29.4)
    s.nyil(x, y - 5, x - 1.5, y - 12, "#8fa3bf", 0.35, 2)
    x, y = f(95.2, 23.4)
    s.txt(26, y - 4, "a Nap útja", 10, "SI", "l", "#d9a93a")
    # felirat a jobb alsó sarokban, a vágóéltől beljebb
    s.txt(332, 214, "TAURUS", 30, "X", "r", "#eef2f7")
    s.txt(332, 222.5, "a Bika csillagképe", 13, "SI", "r", FELIRAT)
    for i, m in enumerate((1, 2, 3, 4, 5, 6)):
        x = 332 - (5 - i) * 8.5
        s.circ(x, 230.5, sugar(m), "#eef2f7")
        s.txt(x, 237.6, str(m), 8.5, "R", "c", FELIRAT)
    s.txt(332 - 5 * 8.5 - 5, 237.6, "fényesség", 8.5, "R", "r", FELIRAT)
    s.circ(332 - 5 * 8.5 - 34, 236.4, 1.35, None, "#5fb3b3", 0.3)
    s.txt(332 - 5 * 8.5 - 37.5, 237.6, "a Hyadok távolságában, 42–50 parszekre", 8.5, "R", "r", FELIRAT)
    s.vege()
    return s


def egbolt(w, h, also, f, szoveg=()):
    """Ugyanezek a csillagok a borító egére, a látóhatár felé halványodva.
    also: a látóhatár, mm; f: vetület; szoveg: a feliratok téglalapjai, ezek alá nem kerül csillag."""
    s = S(w, h)
    for ra, de, m, bv, _, _ in sorted(katalogus(), key=lambda q: -q[2]):
        if not (ra < 190 or ra > 330) or de < -35 or m > 6:
            continue
        x, y = f(ra, de)
        if -1 < x < w + 1 and -1 < y < also and not any(a < x < c and b < y < d for a, b, c, d in szoveg):
            o = min(1.0, max(0.0, (also - y) / 70)) ** 1.3
            r = 0.1 + 0.15 * max(0, 6.2 - m) ** 1.15 / 2.1
            if m < 1.7:
                s.circ(x, y, r * 2.2, szine(bv), op=round(0.17 * o, 2))
            s.circ(x, y, r, szine(bv), op=round((0.95 if m < 4.6 else 0.6) * o, 2))
    return s


if __name__ == "__main__":
    terkep().ment("/dev/null")
    print(len(katalogus()), "csillag,", len(hyadok()), "a Hyadok távolságában")
