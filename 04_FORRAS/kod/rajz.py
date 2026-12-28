"""A könyv rajzai, első fele (1–13. fejezet). rajz.py [név …]; név nélkül mindet elkészíti, a második félét is."""

import datetime as dt
import json
import math
import os
import statistics
import sys

from jelenet import uveghaz, vashaz
from rajzseged import gomb, iksz, jelmagy, kapu, kozep, sorok
from svg import HOMOK, HREZ, HROZSDA, HTENGER, HUVEG, KO, PAPIR, REZ, ROZSDA, SREZ, SROZSDA, SUVEG, SZURKE, TENGER, TINTA, UVEG, S

ITT = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(ITT, "../../02_ILLUSZTRACIOK")
ADAT = os.path.join(ITT, "../../05_KUTATAS/adat")


def adat(nev):
    with open(f"{ADAT}/{nev}", encoding="utf-8") as f:
        return json.load(f) if nev.endswith(".json") else f.read()


def napra(d):
    """Dátum törtévként."""
    a = dt.date.fromisoformat(d)
    e = dt.date(a.year, 1, 1)
    return a.year + (a - e).days / ((dt.date(a.year + 1, 1, 1) - e).days)


# ---------- 1. fejezet ----------
def felepites():
    s = S(126, 86)
    s.rect(0, 62, 126, 24, HOMOK, r=1)
    s.rect(0, 4, 41, 50, HUVEG, UVEG, 0.5, 1)
    s.rect(85, 4, 41, 50, HROZSDA, ROZSDA, 0.5, 1)
    s.txt(3.2, 12, "Webnézet", 12.5, "X", szin=SUVEG)
    s.txt(88.2, 12, "Mag", 12.5, "X", szin=SROZSDA)
    a = s.tor(3.2, 18.6, "A te lapod: HTML, CSS, JavaScript. Külön folyamatban fut, a böngészőmotor rajzolja.", 35.5, 8.4)
    s.tor(3.2, a + 2, "Nem bízunk benne.", 35.5, 8.4, "B")
    a = s.tor(88.2, 18.6, "A te Rust-kódod és a keretrendszer. Övé az ablak, a menü, az állapot.", 35.5, 8.4)
    s.tor(88.2, a + 2, "Megbízunk benne.", 35.5, 8.4, "B")
    # híd és kapu
    s.rect(41, 48, 44, 2.6, KO)
    s.path("M41 50.6H85V54H82A6.2 4.6 0 0 0 69.6 54H56.4A6.2 4.6 0 0 0 44 54H41Z", KO)
    kapu(s, 55, 48, 16, 36)
    uveghaz(s, 22, 52, 16, SUVEG, "#f2fafa", 1, 0.3)
    vashaz(s, 107, 52, 15, "#d98a63", SROZSDA, "#f7e9c8", None, 0.3)
    s.txt(63, 9, "kapu", 9.6, "B", "c", SREZ)
    s.nyil(42.5, 25, 83.6, 25, TINTA, 0.7, 2.8)
    s.nyil(83.5, 39, 42.4, 39, TINTA, 0.7, 2.8)
    s.txt(48, 23, "hívás", 8.6, "B", "c")
    s.txt(78, 37, "válasz", 8.6, "B", "c")
    s.txt(48.4, 37, "esemény", 8.6, "B", "c")
    s.circ(63, 25, 3.1, PAPIR, SREZ, 0.5)
    s.txt(63, 26.3, "?", 10.5, "X", "c", SREZ)
    # a rendszer
    s.txt(63, 70, "a rendszer", 9.6, "B", "c", SZURKE)
    s.txt(3.2, 70, "böngészőmotor", 9.2, "B")
    sorok(s, 3.2, 75, ["WebView2, WKWebView,", "WebKitGTK"], 8.2)
    s.txt(88.2, 70, "a géped", 9.2, "B")
    sorok(s, 88.2, 75, ["fájlok, hálózat, kulcstár,", "más programok"], 8.2)
    s.nyil(20, 55, 20, 65.4, UVEG, 0.6, 2.2)
    s.nyil(105.5, 55, 105.5, 65.4, ROZSDA, 0.6, 2.2)
    return s


# ---------- 2. fejezet ----------
SULY = {"alacsony": KO, "közepes": REZ, "magas": ROZSDA}
KOZLEMENY = [
    ("2022-09-15", "alacsony", "A"),
    ("2022-11-08", "alacsony", "A"),
    ("2022-12-22", "közepes", "A"),
    ("2023-05-03", "közepes", "B"),
    ("2023-06-21", "közepes", "A"),
    ("2023-10-19", "alacsony", "D"),
    ("2024-05-23", "közepes", "B"),
    ("2025-04-02", "magas", "A"),
    ("2026-05-06", "közepes", "B"),
    ("2026-08-31", "alacsony", "A"),
    ("2026-09-26", "magas", "C"),
]


def idovonal():
    s = S(126, 78)
    b, j, e0, e1 = 15, 125, 2019.75, 2027.0

    def x(d):
        return b + (napra(d) - e0) / (e1 - e0) * (j - b)

    sor = {"0": 48, "1": 36, "2": 24, "3": 12}
    for k, y in sor.items():
        s.line(b, y, j, y, KO, 0.25)
        s.txt(0, y + 1.2, f"{k}.x", 9.2, "KB")
    s.txt(0, 61.4, "hibák", 8.6, "B")
    s.line(b, 60, j, 60, KO, 0.25)
    for r in adat("crates_tauri.json"):
        n = r["num"]
        elo = "-" in n
        y = sor[n[0]]
        s.line(x(r["kelt"]), y - (1.9 if elo else 2.6), x(r["kelt"]), y + (1.9 if elo else 2.6), "#8fc1c6" if elo else SUVEG, 0.3 if elo else 0.55)
    for n, d, dy, t, al in (
        ("0", "2019-11-27", -4.2, "az első, 2019. 11. 27.", "l"),
        ("1", "2022-06-16", -4.2, "1.0", "c"),
        ("2", "2024-10-02", -4.2, "2.0", "c"),
        ("2", "2026-11-28", -4.2, "2.13", "r"),
        ("3", "2026-09-13", -4.2, "3.0 alfa", "c"),
    ):
        s.txt(x(d), sor[n] + dy, t, 8.4, "B", al)
        s.line(x(d), sor[n] - 3.6, x(d), sor[n] + 2.6, TINTA, 0.7)
    for d, sl, _ in KOZLEMENY:
        a = x(d)
        s.poly([(a, 57.8), (a + 1.7, 60), (a, 62.2), (a - 1.7, 60)], SULY[sl], TINTA, 0.25)
    for ev in range(2020, 2028):
        a = b + (ev - e0) / (e1 - e0) * (j - b)
        if a <= j + 0.1:
            s.line(a, 65, a, 66.6, SZURKE, 0.3)
        if ev < 2027:
            s.txt(a + (j - b) / (e1 - e0) / 2, 68.4, str(ev), 8, "R", "c", SZURKE)
    s.line(b, 65, j, 65, SZURKE, 0.3)
    a = b
    s.line(a + 0.6, 73.4, a + 0.6, 76.6, SUVEG, 0.7)
    a += 2.4
    a += s.txt(a, 76, "kiadás", 8) + 4
    s.line(a, 73.8, a, 76.2, "#8fc1c6", 0.5)
    a += 1.8
    a += s.txt(a, 76, "előzetes", 8) + 7
    for k, c in SULY.items():
        s.poly([(a + 1.4, 73.4), (a + 2.8, 75), (a + 1.4, 76.6), (a, 75)], c, TINTA, 0.2)
        a += 4
        a += s.txt(a, 76, k, 8) + 4
    return s


# ---------- 3. fejezet ----------
def motorok():
    s = S(126, 67)
    osz = (
        ("Windows", "WebView2", "magától, a", "böngészővel", "együtt", 0),
        ("Android", "Android WebView", "az áruházból,", "mint egy", "alkalmazás", 0),
        ("macOS", "WKWebView", "csak a rend-", "szerrel együtt", "", 1),
        ("iOS", "WKWebView", "csak a rend-", "szerrel együtt", "", 1),
        ("Linux", "WebKitGTK", "a terjesztés", "csomagjaként", "", 1),
    )
    w, k = 23.6, 2.0
    for i, (r, n, *t, m) in enumerate(osz):
        x = i * (w + k)
        h, sz, sot = ((HTENGER, TENGER, "#264578"), (HREZ, REZ, SREZ))[m]
        s.rect(x, 14, w, 53, h, r=1)
        s.rect(x, 14, w, 1.5, sz)
        s.txt(x + w / 2, 22.5, r, 10.4, "X", "c")
        s.line(x + 3, 26, x + w - 3, 26, sz, 0.3)
        s.txt(x + w / 2, 31, "rajzolja", 7.8, "R", "c", SZURKE)
        s.txt(x + w / 2, 36, n if len(n) < 12 else "Android", 8.8, "B", "c", sot)
        if len(n) >= 12:
            s.txt(x + w / 2, 40, "WebView", 8.8, "B", "c", sot)
        s.line(x + 3, 45, x + w - 3, 45, sz, 0.3)
        s.txt(x + w / 2, 50, "frissül", 7.8, "R", "c", SZURKE)
        sorok(s, x + w / 2, 55, [q for q in t if q], 8.4, "R", "c")
    for x0, x1, t, c in ((0, 2 * w + k, "Chromium", TENGER), (2 * (w + k), 126, "WebKit", REZ)):
        s.path(f"M{x0} 12V9.4H{x1}V12", None, c, 0.7)
        s.txt((x0 + x1) / 2, 6.4, t, 11.5, "X", "c", "#264578" if c == TENGER else SREZ)
    return s


# ---------- 5. fejezet ----------
def osszefesules():
    s = S(126, 73)
    w, k = 37.6, 6.6
    ALAP = [
        ("{", 0),
        ('  "version": "1.2.0",', 1),
        ('  "app": {', 0),
        ('    "windows": [{', 2),
        ('      "width": 920,', 2),
        ('      "height": 600', 2),
        ("    }],", 2),
        ('    "trayIcon": {…}', 3),
        ("  }", 0),
        ("}", 0),
    ]
    MAC = [("{", 0), ('  "app": {', 0), ('    "windows": [{', 2), ('      "titleBarStyle":', 2), ('        "Overlay"', 2), ("    }],", 2), ('    "trayIcon": null', 3), ("  }", 0), ("}", 0)]
    ER = [("{", 0), ('  "version": "1.2.0",', 1), ('  "app": {', 0), ('    "windows": [{', 2), ('      "titleBarStyle":', 2), ('        "Overlay"', 2), ("    }]", 2), ("  }", 0), ("}", 0)]
    szin = {0: (None, SZURKE), 1: (HUVEG, SUVEG), 2: (HROZSDA, SROZSDA), 3: ("#e2dfd6", TINTA)}
    for i, (c, L) in enumerate((("tauri.conf.json", ALAP), ("tauri.macos.conf.json", MAC), ("ami érvényes lesz", ER))):
        x = i * (w + k)
        s.txt(x, 3.6, c, 8.8, "B")
        s.rect(x, 6, w, 45, "#ffffff", KO, 0.35, 0.8)
        for j, (t, m) in enumerate(L):
            y = 10.6 + j * 4.2
            h, sz = szin[m]
            if h:
                s.rect(x + 0.6, y - 3.05, w - 1.2, 4.2, h)
            s.txt(x + 1.6, y, t.replace(" ", "\u00a0"), 7.6, "K", szin=sz)
            if i == 0 and m == 3:
                s.line(x + 8, y - 0.9, x + 31.6, y - 0.9, TINTA, 0.4)
        if i:
            s.txt(x - k / 2, 30.5, "+="[i - 1], 15, "X", "c")
    for i, (c, cs, t, q) in enumerate(
        (
            (HUVEG, SUVEG, "objektum", "kulcsonként olvad össze, a többi kulcs marad"),
            (HROZSDA, SROZSDA, "tömb", "egészben cserélődik: a szélesség és a magasság elveszett"),
            ("#e2dfd6", TINTA, "null", "törli a kulcsot, a tálcaikon macOS-en nem lesz"),
        )
    ):
        x = i * (w + k)
        s.rect(x, 55, w, 18, c, r=0.8)
        s.txt(x + 2, 59.8, t, 9.2, "B", szin=cs)
        s.tor(x + 2, 64, q, w - 3.4, 8)
    return s


# ---------- 6. fejezet ----------
def osszevetes():
    s = S(126, 73)
    P = (
        ("Méret", "megabájt", (4.2, None), (266, None), 280, "4,2", "266"),
        ("Indulás a kész lapig", "ezredmásodperc", (326, (309, 337)), (318, (307, 427)), 520, "326", "318"),
        ("Memória, nyugalomban", "megabájt", (62, (61, 64)), (88, None), 96, "62", "88"),
        ("Üres hívás a hídon", "ezredmásodperc", (0.183, None), (0.05, None), 0.2, "0,18", "0,05"),
    )
    for i, (c, e, t, el, m, ft, fe) in enumerate(P):
        x, y = (i % 2) * 65, (i // 2) * 36
        s.txt(x, y + 3.6, c, 9.4, "B")
        s.txt(x, y + 8, e, 8, szin=SZURKE)
        w = 45
        for j, (v, sz, n, f) in enumerate(((t, ROZSDA, "Tauri", ft), (el, TENGER, "Electron", fe))):
            yy = y + 11 + j * 10
            s.rect(x, yy, max(v[0] / m * w, 0.6), 6.4, sz, r=0.5)
            a = v[0] / m * w
            if v[1]:
                p, q = (z / m * w for z in v[1])
                s.line(x + p, yy + 3.2, x + q, yy + 3.2, TINTA, 0.45)
                for z in (p, q):
                    s.line(x + z, yy + 1.9, x + z, yy + 4.5, TINTA, 0.45)
                a = max(a, q)
            b = s.txt(x + a + 1.6, yy + 4.5, f, 9.6, "X")
            s.txt(x + a + 2.8 + b, yy + 4.5, n, 8.2, szin=SZURKE)
    s.txt(0, 72.4, "A vékony vonal a három mérés szélső értékeit köti össze.", 7.8, "I", szin=SZURKE)
    return s


def dontes():
    s = S(126, 104.5)
    K = (
        ("Kell fájl, tálca vagy háttérmunka?", "nem", "telepíthető weboldal", "nincs mit letölteni és frissíteni"),
        ("Több rendszerre készül?", "nem", "natív felület", "SwiftUI, WinUI, GTK"),
        ("Weblapból lesz a felület?", "nem", "Flutter, Qt, egui, Slint", "mindenhol maguk rajzolnak"),
        ("Kész Node-kód a mag?", "igen", "Electron", "átírás nélkül futtatja"),
        ("Pontosan egy motor kell alá?", "igen", "Electron", "a motort te viszed magaddal"),
    )
    for i, (k, v, c, t) in enumerate(K):
        y = i * 18 + 0.3
        s.rect(0.2, y, 62.8, 12, HREZ, REZ, 0.4, 6)
        gomb(s, 6, y + 6, i + 1, SREZ)
        s.txt(11, y + 7.3, k, 8.4, "B")
        s.nyil(63.5, y + 6, 76.4, y + 6, SZURKE, 0.6, 2.2)
        s.txt(69, y + 4.4, v, 8.6, "B", "c", SZURKE)
        s.rect(77, y, 49, 12, HOMOK, r=0.8)
        s.txt(79.4, y + 5, c, 9, "B")
        s.txt(79.4, y + 9.6, t, 7.9, szin=SZURKE)
        s.nyil(31.5, y + 12.4, 31.5, y + 17.6, SUVEG, 0.7, 2.2)
        s.txt(34, y + 16, "igen" if v == "nem" else "nem", 8.6, "B", szin=SUVEG)
    s.rect(0, 90, 63, 14, SUVEG, r=0.8)
    s.txt(31.5, 96.4, "Tauri", 12, "X", "c", PAPIR)
    s.txt(31.5, 101.2, "a rendszer motorja, Rust-mag, kapu", 8, "R", "c", PAPIR)
    return s


# ---------- 7. fejezet ----------
def hivas():
    s = S(126, 122)
    s.rect(0, 0, 126, 24.5, HUVEG, r=1)
    s.rect(0, 28.5, 126, 93.5, HROZSDA, r=1)
    s.txt(118, 5, "a lapon", 9, "B", "r", SUVEG)
    s.txt(118, 33.6, "a magban", 9, "B", "r", SROZSDA)
    L = (
        ("kattintás", "invoke(…)", "te írod", None),
        ("webes kérés", "ipc://localhost/cedula_letrehoz", "", "a szabályzat nem engedi: tartalékút"),
        ("hívókulcs", "ezt a lapot én készítettem elő?", "", "nincs válasz, csak napló"),
        ("eredet", "saját lap vagy idegen cím?", "", "idegen lap: külön jogosítvány kell"),
        ("jog", "ez az ablak hívhatja ezt?", "", "… not allowed on window"),
        ("parancs", "van ilyen nevű?", "", "Command … not found"),
        ("adatok", "olvashatók a várt típussal?", "", "missing required key, invalid type"),
        ("a függvényed", "ellenőriz, dolgozik, válaszol", "te írod", "Err: a saját hibád"),
    )
    Y = [6.5, 17.5, 38, 50, 62, 74, 86, 104]
    for i, ((c, t, te, h), y) in enumerate(zip(L, Y, strict=True)):
        if i < 7:
            s.nyil(8, y + 2.9, 8, Y[i + 1] - 3, TINTA, 0.6, 2.2)
        gomb(s, 8, y, i + 1, TINTA if not te else SREZ, 3, 9.6)
        s.txt(14, y - 0.3, c, 9.6, "X")
        s.txt(14, y + 4, t, 8 if i != 1 else 7.6, "K" if i < 2 else "R")
        if te:
            a = s.szel(c, 9.6, "X")
            s.rect(17 + a, y - 3.4, 13, 4.3, SREZ, r=2)
            s.txt(23.5 + a, y - 0.3, te, 7.8, "B", "c", PAPIR)
        if h:
            s.line(66, y, 73, y, SROZSDA, 0.5, "1.1 0.9")
            iksz(s, 75.4, y, SROZSDA, 1.0, 0.7)
            s.tor(78.6, y + (1.1 if s.szel(h, 8.2) <= 40 else -0.6), h, 40, 8.2, szin=SROZSDA)
    s.path("M8 107.2V113.5Q8 116.5 11 116.5H118.5Q121.5 116.5 121.5 113.5V11.5Q121.5 8.5 118.5 8.5H62", None, UVEG, 0.8)
    s.poly([(59.6, 8.5), (62.6, 7.2), (62.6, 9.8)], UVEG)
    s.txt(14, 114.6, "Ok: az ígéret teljesül. Err: az ígéret elutasít, a lap a catch ágban látja.", 8.2, "B", szin=SUVEG)
    return s


# ---------- 8. fejezet ----------
def szalak():
    s = S(126, 61)
    b, sk = 31, 90 / 850
    for y, h, t, u in ((8, 7, "szinkron", "a főszálon"), (27, 22.6, "aszinkron", "a háttérszálakon")):
        s.txt(0, y + 3.6, t, 9.2, "B")
        s.txt(0, y + 8, u, 8, szin=SZURKE)
        s.rect(b, y - 1, 808 * sk if y < 20 else 205 * sk, h + 2, HROZSDA if y < 20 else HUVEG, r=0.5)
    for i in range(4):
        kozep(s, b + i * 202 * sk, 8, 200 * sk - 0.4, 7, ROZSDA, [str(i + 1)], 9, "B", PAPIR, r=0.5)
        kozep(s, b + 0.6, 27 + i * 5.8, 200 * sk - 0.4, 5, UVEG, [str(i + 1)], 8.6, "B", PAPIR, r=0.5)
    s.txt(b + 808 * sk, 20.6, "808 ms, addig az ablak áll", 8.8, "B", "r", SROZSDA)
    s.txt(b + 205 * sk + 3, 39.4, "205 ms, közben az ablak él", 8.8, "B", szin=SUVEG)
    s.line(b, 53, b + 850 * sk, 53, SZURKE, 0.35)
    for v in range(0, 801, 200):
        s.line(b + v * sk, 53, b + v * sk, 54.6, SZURKE, 0.35)
        s.txt(b + v * sk, 58.6, f"{v} ms" if v in (0, 800) else str(v), 8, "R", "c", SZURKE)
    return s


# ---------- 9. fejezet ----------
def celzas():
    d = adat("m14_celzas.json")
    sor = (
        ("mindenki", "emit(…)"),
        ("labeled a", 'emit_to("a", …)'),
        ("webview_window a", 'webview_window("a")'),
        ("webview a", 'webview("a")'),
        ("window a", 'window("a")'),
        ("app", "app()"),
        ("any", "any()"),
    )
    osz = (("listen", ["glo-", "bális"]), ("webviewWindow", ["ablak", "+ nézet"]), ("webview", ["nézet"]), ("window", ["ablak"]))
    s = S(126, 73)
    b, w, y0, m = 41, 9.8, 22, 7
    s.txt(0, 12.4, "címzés a magban", 8.2, "B")
    s.txt(0, 4.4, "a figyelő fajtája", 8.2, "B", szin=SZURKE)
    for j, a in enumerate(("a", "b")):
        x0 = b + j * 45
        s.rect(x0 + 0.6, 8.6, w - 1.2, 63, HREZ, r=1)
        s.txt(x0 + 2 * w, 4.4, f"„{a}” ablak", 9.6, "X", "c")
        s.line(x0 + 0.6, 6.8, x0 + 4 * w, 6.8, TINTA, 0.5)
        for i, (f, L) in enumerate(osz):
            x = x0 + (i + 0.5) * w
            sorok(s, x, 12.4, L, 7.7, "R" if i else "B", "c", TINTA if i else SREZ)
            for r, (k, _) in enumerate(sor):
                y = y0 + r * m + 2
                if [f, k] in d[a]:
                    s.circ(x, y, 1.9, SUVEG if i else SREZ)
                else:
                    s.circ(x, y, 1.5, None, KO, 0.45)
    for r, (_, t) in enumerate(sor):
        y = y0 + r * m
        s.txt(0, y + 3, t, 7.8, "K")
        s.line(0, y - 1.5, 126, y - 1.5, "#dcd7ca", 0.2)
    return s


# ---------- 10. fejezet ----------
MERET = (1024, 65536, 1048576, 10485760)


def hid(valt, kulcs):
    M = [adat(f"m5_hid_{valt}_{i}.json") for i in (1, 2, 3)]
    ki = []
    for m in MERET:
        q = [z[f"{kulcs}_{m}"] for z in M]
        ki.append(statistics.median(z["kozep"] if isinstance(z, dict) else z for z in q))
    return ki


def tengely(s, x0, y0, w, h, ymin, ymax, felirat=True, xf=("1 KB", "64 KB", "1 MB", "10 MB"), sz=8, xmax=16e6):
    """Log–log rács; visszaadja a két átváltó függvényt."""
    lx0, lx1 = math.log10(700), math.log10(xmax)

    def fx(v):
        return x0 + (math.log10(v) - lx0) / (lx1 - lx0) * w

    def fy(v):
        return y0 + h - (math.log10(v) - math.log10(ymin)) / (math.log10(ymax) - math.log10(ymin)) * h

    v = ymin
    while v <= ymax * 1.01:
        s.line(x0, fy(v), fx(MERET[-1]) + 1.6, fy(v), "#dcd7ca", 0.25)
        if felirat:
            s.txt(x0 - 1.6, fy(v) + 1, f"{v:g}".replace(".", ","), sz, "R", "r", SZURKE)
        v *= 10
    for m, t in zip(MERET, xf, strict=True):
        s.line(fx(m), y0 + h, fx(m), y0 + h + 1.2, SZURKE, 0.3)
        s.txt(fx(m), y0 + h + 4.8, t, sz, "R", "c", SZURKE)
    s.line(x0, y0 + h, x0 + w, y0 + h, SZURKE, 0.35)
    return fx, fy


def gorbe(s, fx, fy, L, szin, lw=0.9, dash=None, r=1.15):
    s.poly([(fx(m), fy(v)) for m, v in zip(MERET, L, strict=True)], None, szin, lw, False, dash)
    for m, v in zip(MERET, L, strict=True):
        s.circ(fx(m), fy(v), r, szin, PAPIR, 0.35)


def hidsebesseg():
    s = S(126, 76)
    s.txt(0, 3.6, "ezredmásodperc", 8, szin=SZURKE)
    fx, fy = tengely(s, 9, 7, 84, 62, 0.1, 1000)
    for k, c, sc, t, u in (("le_json", ROZSDA, SROZSDA, "számtömb", "140 ms"), ("le_szoveg", REZ, SREZ, "szöveg", "18,5 ms"), ("le_nyers", UVEG, SUVEG, "nyers bájt", "3,5 ms")):
        L = hid("alap", k)
        gorbe(s, fx, fy, L, c)
        y = fy(L[-1])
        a = s.txt(fx(MERET[-1]) + 3, y + 0.2, t, 9.2, "B", szin=sc)
        s.txt(fx(MERET[-1]) + 3, y + 4.4, u, 8.4)
        del a
    s.txt(97, 73.8, "az adat mérete", 8, "R", "l", SZURKE)
    return s


def hidvaltozatok():
    s = S(126, 73)
    s.txt(0, 3.4, "ezredmásodperc", 8, szin=SZURKE)
    w, k = 34, 5.6
    for i, (v, c) in enumerate((("alap", "rendes"), ("pm", "tartalék"), ("iz", "elkülönítés"))):
        x0 = 11 + i * (w + k)
        s.txt(x0 + w / 2, 10, c, 9.6, "X", "c")
        fx, fy = tengely(s, x0, 13, w, 48, 0.1, 10000, i == 0, ("1 KB", "", "1 MB", ""), 7.8, 2.4e8)
        for kk, sz, ss in (("fel_nyers", ROZSDA, SROZSDA), ("le_nyers", UVEG, SUVEG)):
            L = hid(v, kk)
            gorbe(s, fx, fy, L, sz, 0.85, None, 1.0)
            y = fy(L[-1]) + 1.1
            if v == "alap":
                y += 1.9 if kk == "fel_nyers" else -1.9
            f = f"{L[-1]:.1f}".replace(".", ",") if L[-1] % 1 and L[-1] < 10 else str(int(L[-1] + 0.5))
            s.txt(fx(MERET[-1]) + 2.4, y, f, 9, "B", "l", ss)
    jelmagy(s, 11, 72, ((ROZSDA, "feltöltés a magba, nyersen"), (UVEG, "letöltés a lapra, nyersen")), 8.2)
    return s


# ---------- 12. fejezet ----------
def hatarok():
    s = S(126, 88)
    cx, cy = 42, 44
    G = (
        (41.5, "#e4f0f0", UVEG, SUVEG, "Az adat adat marad", "Az idegen szöveg betű lesz, nem HTML. Itt áll meg a legtöbb támadás."),
        (32, "#f7e9c8", REZ, SREZ, "A lap szabályzata", "Ha mégis bejut valami, nem tölthet be és nem küldhet el semmit."),
        (22.5, "#f6ddcf", ROZSDA, SROZSDA, "A kapu", "Csak azt hívhatja, amihez ennek az ablaknak joga van."),
        (13, "#dee5f2", TENGER, "#264578", "A parancs maga", "Megnézi az értéket: milyen hosszú, hová mutat, a tiéd-e."),
    )
    for r, h, st, _, _, _ in G:
        s.circ(cx, cy, r, h, st, 0.6)
    s.circ(cx, cy, 5.4, TINTA)
    s.txt(cx, cy + 1.1, "a gép", 7.8, "B", "c", PAPIR)
    # a bejutott kód nyila; mindegyik gyűrűn gyengül
    s.nyil(1.5, 8, 14.2, 19.2, SROZSDA, 1.1, 3.4)
    sorok(s, 0, 3, ["idegen adat"], 8.6, "B", szin=SROZSDA)
    for i, (r, _, st, sc, c, t) in enumerate(G):
        y = 5 + i * 22
        a = [-52, -22, 12, 44][i]
        px, py = cx + r * math.cos(math.radians(a)), cy + r * math.sin(math.radians(a))
        s.line(px, py, 87, y + 1.2, st, 0.45)
        s.circ(px, py, 0.9, st)
        gomb(s, 89.4, y + 1.2, i + 1, sc)
        s.txt(93.4, y + 2.4, c, 9.2, "B", szin=sc)
        s.tor(87.4, y + 7.6, t, 38, 8)
    return s


# ---------- 13. fejezet ----------
def engedelymodell():
    s = S(126, 85)
    K = (
        (0, 0, 126, 85, HUVEG, UVEG, SUVEG, "jogosítvány", "fo"),
        (4, 24, 118, 57, HREZ, REZ, SREZ, "engedélykészlet", "olvasas"),
        (8, 42, 110, 35, HROZSDA, ROZSDA, SROZSDA, "engedély", "allow-cedula-lista"),
    )
    for x, y, w, h, hs, st, sc, c, n in K:
        s.rect(x, y, w, h, hs, st, 0.5, 1)
        a = s.txt(x + 3, y + 5.8, c, 9.8, "X", szin=sc)
        s.txt(x + 5.4 + a, y + 5.8, n, 8.6, "KB")
    s.txt(3, 12, "Melyik ablak kapja, és mit. Itt: ablak", 8.4)
    a = s.szel("Melyik ablak kapja, és mit. Itt: ablak", 8.4)
    s.txt(4.6 + a, 12, "main", 8.4, "KB")
    s.txt(3, 17.4, "Mellette még:", 8.4)
    s.txt(4.6 + s.szel("Mellette még:", 8.4), 17.4, "iras, allow-beallitas-olvas, core:event:allow-listen …", 7.8, "K")
    s.txt(7, 35.6, "Több engedély egy néven. Benne van még:", 8.4)
    s.txt(8.6 + s.szel("Több engedély egy néven. Benne van még:", 8.4), 35.6, "allow-cedula-szoszam …", 7.8, "K")
    s.txt(11, 53.6, "Egy parancs neve, és hogy szabad. Ha van hatóköre, az is ide tartozik.", 8.4)
    s.rect(12, 58, 102, 15, TINTA, r=1)
    s.txt(15, 64, "parancs", 9.8, "X", szin=PAPIR)
    s.txt(17.4 + s.szel("parancs", 9.8, "X"), 64, "cedula_lista", 8.6, "KB", szin="#f2cf73")
    s.txt(15, 69.8, "A Rust-függvény. Magától nem tudja, ki hívja.", 8.4, szin=PAPIR)
    return s


def kapudontes():
    s = S(126, 99.5)
    K = (
        (0.5, ["Bővítményé a parancs, vagy a", "build.rs felsorolja a sajátokat,", "vagy idegen lap hív?"]),
        (26.5, ["Tiltja valami ezt a parancsot", "erről az eredetről?"]),
        (52.5, ["Engedi valami, erre az ablakra", "és erről az eredetről?"]),
        (78.5, ["Illik a kért adat", "a hatókörre?"]),
    )
    for i, (y, L) in enumerate(K):
        kozep(s, 37, y, 52, 15, HREZ, L, 8.2, "B", TINTA, REZ, 7.5, 0.5)
        if i < 3:
            s.nyil(63, y + 15.4, 63, K[i + 1][0] - 0.5, TINTA, 0.7, 2.6)
            s.txt(65.4, y + 21.8, ("igen", "nem", "igen")[i], 8.8, "B")

    def ki(y, bal, v, c, L, jo):
        x = 0 if bal else 97
        hs, st, sc = (HUVEG, UVEG, SUVEG) if jo else (HROZSDA, ROZSDA, SROZSDA)
        if bal:
            s.nyil(36.6, y + 7.5, 29.6, y + 7.5, st, 0.7, 2.4)
            s.txt(33.6, y + 5.4, v, 8.8, "B", "c")
        else:
            s.nyil(89.4, y + 7.5, 96.4, y + 7.5, st, 0.7, 2.4)
            s.txt(92.4, y + 5.4, v, 8.8, "B", "c")
        s.rect(x, y, 29, 20 if len(L) > 2 else 15, hs, st, 0.4, 0.8)
        s.txt(x + 1.8, y + 4.6, c, 9, "X", szin=sc)
        sorok(s, x + 1.8, y + 8.8, L, 7.8)

    ki(0.5, True, "nem", "átmegy", ["jog nélkül is,", "bármelyik ablakból"], True)
    ki(26.5, False, "igen", "megáll", ["minden ablakban,", "nem csak ebben"], False)
    ki(52.5, True, "nem", "megáll", ["nincs hozzá", "jogosítvány"], False)
    ki(78.5, True, "nem", "megáll", ["ezt már a parancs", "maga nézi, nem", "a kapu"], False)
    ki(78.5, False, "igen", "lefut", ["és még mindig", "ellenőrizhet"], True)
    return s


RAJZ = {
    "felepites": felepites,
    "idovonal": idovonal,
    "motorok": motorok,
    "osszefesules": osszefesules,
    "osszevetes": osszevetes,
    "dontes": dontes,
    "hivas": hivas,
    "szalak": szalak,
    "celzas": celzas,
    "hidsebesseg": hidsebesseg,
    "hidvaltozatok": hidvaltozatok,
    "hatarok": hatarok,
    "engedelymodell": engedelymodell,
    "kapudontes": kapudontes,
}


def main(nevek=()):
    from rajz2 import RAJZ2

    os.makedirs(KI, exist_ok=True)
    M = {**RAJZ, **RAJZ2}
    for n in nevek or M:
        M[n]().ment(f"{KI}/{n}.svg")
    return len(nevek or M)


if __name__ == "__main__":
    print(main(sys.argv[1:]), "rajz kész")
