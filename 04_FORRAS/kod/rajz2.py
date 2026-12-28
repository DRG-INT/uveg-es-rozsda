"""A könyv rajzai, második fele (14–34. fejezet). A rajz.py hívja."""

import json
import os

from jelenet import hullam, jelenet, kever
from rajzseged import doboz, gomb, iksz, kapu, kozep, pipa, sorok
from svg import HOMOK, HREZ, HROZSDA, HTENGER, HUVEG, KO, PAPIR, REZ, ROZSDA, SREZ, SROZSDA, SUVEG, SZURKE, TENGER, TINTA, UVEG, S

ADAT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/adat")
STENGER = "#264578"


# ---------- 14. fejezet ----------
def elkulonites():
    s = S(126, 78)
    s.rect(0.3, 0.3, 86, 77.4, HUVEG, UVEG, 0.5, 1)
    s.txt(3, 6.6, "Webnézet", 10.4, "X", szin=SUVEG)
    s.rect(98, 0.3, 27.7, 77.4, HROZSDA, ROZSDA, 0.5, 1)
    s.txt(100.4, 6.6, "Mag", 10.4, "X", szin=SROZSDA)
    doboz(s, 3, 10.5, 31, 64, "#ffffff", "A te lapod", "Ide juthat be idegen kód. Csak a titkosított csomagot látja, a kulcsot nem.", 9.4, 8, st=UVEG)
    doboz(s, 47, 10.5, 36, 51.5, HREZ, "Elkülönítő lap", "", 9.4, 8, st=REZ)
    a = sorok(s, 49.6, 21.2, ["Rejtett, homokozóba", "zárt lap, a kódját te", "írod."], 8)
    s.txt(49.6, a + 2.6, "őrszkript", 8.6, "B", szin=SREZ)
    a = sorok(s, 49.6, a + 6.4, ["átengedi, átírja", "vagy eldobja"], 8)
    s.txt(49.6, a + 2.6, "titkosítás", 8.6, "B", szin=SREZ)
    sorok(s, 49.6, a + 6.4, ["indításonként új", "kulccsal"], 8)
    s.nyil(34.6, 24, 46.4, 24, TINTA, 0.7, 2.6)
    gomb(s, 40.4, 19.6, 1)
    s.txt(40.4, 28.4, "hívás", 8, "B", "c")
    s.nyil(46.4, 44, 34.6, 44, TINTA, 0.7, 2.6)
    gomb(s, 40.4, 39.6, 2)
    s.txt(40.4, 48.4, "lezárva", 8, "B", "c")
    s.nyil(34.6, 69.6, 100, 69.6, TINTA, 0.7, 2.6)
    gomb(s, 40.4, 65.2, 3)
    s.txt(47, 67.8, "így megy tovább a hídon", 8, "B")
    doboz(s, 100.4, 10.5, 23, 64, "#ffffff", "", "", st=ROZSDA)
    a = sorok(s, 102.4, 16.6, ["visszafejti,"], 8, "B")
    sorok(s, 102.4, a, ["aztán jön a", "kapu, ahogy", "máskor is"], 8)
    kapu(s, 106.4, 74.5, 11, 24)
    return s


# ---------- 15. fejezet ----------
def kozlemenyek():
    from rajz import KOZLEMENY, napra

    s = S(126, 82)
    F = {
        "A": (UVEG, "a minta többet enged a kelleténél"),
        "B": (ROZSDA, "kié ez a lap?"),
        "C": (REZ, "megjósolható szám"),
        "D": (TENGER, "titok a kész csomagban"),
    }
    b, j, e0, e1 = 20, 125, 2022.5, 2027
    Y = {"magas": 10, "közepes": 26, "alacsony": 42}
    for k, y in Y.items():
        s.rect(b, y - 7, j - b, 14, "#f4f1ea" if k == "közepes" else "#faf8f3")
        s.txt(0, y + 1.2, k, 8.8, "B")
    for ev in range(2023, 2028):
        x = b + (ev - e0) / (e1 - e0) * (j - b)
        s.line(x, 3, x, 49, "#d8d3c6", 0.25)
        s.line(x, 49, x, 51, SZURKE, 0.3)
    for ev, x0, x1 in ((2022, 2022.5, 2023), *((e, e, e + 1) for e in range(2023, 2027))):
        s.txt(b + ((x0 + x1) / 2 - e0) / (e1 - e0) * (j - b), 54, str(ev), 8, "R", "c", SZURKE)
    s.line(b, 49, j, 49, SZURKE, 0.35)
    fel = {"2022-09-15": -2.6, "2022-11-08": 2.6, "2023-05-03": -2.6, "2023-06-21": 2.6}
    for d, sl, f in KOZLEMENY:
        x, y = b + (napra(d) - e0) / (e1 - e0) * (j - b), Y[sl] + fel.get(d, 0)
        s.circ(x, y, 2.9, F[f][0], PAPIR, 0.4)
        s.txt(x, y + 1.3, f, 9.4, "X", "c", TINTA if f == "C" else PAPIR)
    db = {k: sum(f == k for _, _, f in KOZLEMENY) for k in F}
    for i, (k, (c, t)) in enumerate(F.items()):
        x, y = (i % 2) * 70, 64 + (i // 2) * 12
        s.circ(x + 3.1, y, 3.1, c)
        s.txt(x + 3.1, y + 1.4, k, 10, "X", "c", TINTA if k == "C" else PAPIR)
        s.txt(x + 8, y - 0.2, t, 8.4, "B")
        s.txt(x + 8, y + 4, f"{db[k]} közlemény", 8, szin=SZURKE)
    return s


# ---------- 16. fejezet ----------
def ablakelet():
    s = S(126, 63)
    L = (
        ("Ready", 12, "elindult"),
        ("Focused", 15, "előtérben"),
        ("CloseRequested", 26.5, "mentsen-e?"),
        ("Destroyed", 18, "nincs ablak"),
        ("ExitRequested", 25, "maradjon-e?"),
        ("Exit", 10, "takarít"),
    )
    koz = (126 - sum(w for _, w, _ in L)) / 5
    x, X = 0, []
    for i, (n, w, t) in enumerate(L):
        kerdes = n.endswith("Requested")
        kozep(s, x + (0.3 if i == 0 else 0), 27, w - (0.6 if i in (0, 5) else 0), 10, HREZ if kerdes else HUVEG, [(n, 7.7, "KB", SREZ if kerdes else SUVEG)], st=REZ if kerdes else UVEG)
        s.txt(x + w / 2, 42, t, 8, "R", "c")
        X.append((x, x + w))
        if i:
            s.nyil(x - koz + 0.4, 32, x - 0.3, 32, TINTA, 0.6, 2)
        x += w + koz
    k, v = sum(X[2]) / 2, sum(X[1]) / 2
    s.path(f"M{k:.2f} 26.4V18Q{k:.2f} 15 {k - 3:.2f} 15H{v + 3:.2f}Q{v:.2f} 15 {v:.2f} 18V24.4", None, SREZ, 0.7)
    s.poly([(v, 26.6), (v - 1.2, 23.8), (v + 1.2, 23.8)], SREZ)
    s.txt((k + v) / 2, 7.2, "prevent_close", 8, "KB", "c", SREZ)
    s.txt((k + v) / 2, 11.8, "az ablak él tovább", 8.2, "R", "c")
    k = sum(X[4]) / 2
    s.path(f"M{k:.2f} 26.4V18Q{k:.2f} 15 {k - 3:.2f} 15H{X[3][0] + 3:.2f}", None, SREZ, 0.7)
    s.poly([(X[3][0] + 0.6, 15), (X[3][0] + 3.4, 13.8), (X[3][0] + 3.4, 16.2)], SREZ)
    s.txt((k + X[3][0]) / 2 + 4, 7.2, "prevent_exit", 8, "KB", "c", SREZ)
    s.txt((k + X[3][0]) / 2 + 4, 11.8, "a program fut, ablak nélkül", 8.2, "R", "c")
    s.line(0, 47.5, 126, 47.5, KO, 0.3)
    s.rect(0, 51, 4, 3.4, HREZ, REZ, 0.35, 0.4)
    s.txt(6, 53.8, "itt közbeléphetsz: kérdezz, ments, vagy tartsd vissza", 8.4)
    s.rect(0, 57, 4, 3.4, HUVEG, UVEG, 0.35, 0.4)
    s.txt(6, 59.8, "ez már megtörtént, csak tudomásul veheted", 8.4)
    return s


# ---------- 19. fejezet ----------
def adatbazis():
    s = S(126, 76)
    s.rect(0.3, 0.3, 45, 45, "#ffffff", ROZSDA, 0.5, 1)
    s.rect(0.3, 0.3, 45, 9, ROZSDA, r=1)
    s.txt(3, 6.5, "cedula", 9.6, "KB", szin=PAPIR)
    s.txt(43, 6.5, "a tartalom", 8.4, "R", "r", PAPIR)
    for i, (n, t) in enumerate((("id", "egész, kulcs"), ("cim", "szöveg, 1–120 jel"), ("szoveg", "szöveg"), ("modositva", "ezredmásodperc"))):
        y = 15.6 + i * 8
        s.txt(3, y, n, 8.4, "KB")
        s.txt(43.4, y, t, 8, "R", "r", SZURKE)
        if i < 3:
            s.line(3, y + 3, 42.6, y + 3, "#e2ddd0", 0.25)
    s.rect(80.7, 0.3, 45, 33, "#ffffff", UVEG, 0.5, 1)
    s.rect(80.7, 0.3, 45, 9, UVEG, r=1)
    s.txt(83.4, 6.5, "kereso", 9.6, "KB", szin=PAPIR)
    s.txt(123.4, 6.5, "FTS5", 8.4, "R", "r", PAPIR)
    a = sorok(s, 83.4, 15.2, ["Szavanként tudja, melyik", "cédulában fordul elő.", "Ékezet nélkül is."], 8.2)
    s.txt(83.4, a + 1.4, "rowid = cedula.id", 7.8, "KB")
    for i, (n, t) in enumerate((("cedula_be", "beszúrás"), ("cedula_ki", "törlés"), ("cedula_at", "átírás"))):
        y = 14 + i * 9.4
        s.nyil(45.8, y, 80, y, SREZ, 0.7, 2.6)
        s.rect(53, y - 3.6, 19.5, 7.2, HREZ, REZ, 0.35, 0.8)
        s.txt(62.8, y - 0.4, n, 7.6, "KB", "c", SREZ)
        s.txt(62.8, y + 2.7, t, 7.6, "R", "c")
    s.txt(62.8, 6.6, "három trigger", 8.6, "B", "c")
    s.nyil(22, 46, 22, 53.4, TENGER, 0.7, 2.4)
    s.rect(0.3, 54, 62.5, 21.7, HTENGER, TENGER, 0.4, 1)
    s.txt(3, 60, "cedula_ido", 8.6, "KB", szin=STENGER)
    s.txt(3 + s.szel("cedula_ido", 8.6, "KB") + 2.4, 60, "index, a harmadik lépcső", 8.2)
    sorok(s, 3, 65.6, ["Idő szerint sorban, a legfrissebb elöl.", "A lista 97 helyett 0,8 ezredmásodperc."], 8.2)
    s.rect(66.5, 54, 59.2, 21.7, HOMOK, r=1)
    sorok(s, 69, 60, ["A szöveg egyetlen helyen van meg.", "Ha a kereső elromlik, a tartalomból", "újra fel lehet építeni."], 8.2)
    return s


# ---------- 20. fejezet ----------
def oldalkocsi_rajz():
    s = S(126, 77)
    kozep(s, 0.3, 0.3, 40, 11, HROZSDA, [("Cédula", 10.4, "X", SROZSDA), ("a mag", 8, "R", TINTA)], st=ROZSDA)
    kozep(s, 85.7, 0.3, 40, 11, HTENGER, [("szamlalo", 9.6, "KB", STENGER), ("a mellékelt program", 8, "R", TINTA)], st=TENGER)
    s.line(20, 11.6, 20, 75, ROZSDA, 0.6)
    s.line(106, 18, 106, 64, TENGER, 0.6)
    s.rect(103.6, 18, 4.8, 46, HTENGER, TENGER, 0.5, 0.6)
    s.rect(17.6, 14, 4.8, 58, HROZSDA, ROZSDA, 0.5, 0.6)

    def lep(y, jobbra, n, t, k, dash=None, szin=TINTA):
        a, b = (23, 103) if jobbra else (103, 23)
        s.nyil(a, y, b, y, szin, 0.7, 2.6, dash)
        gomb(s, 30, y - 4, n, szin)
        s.txt(34, y - 2.8, t, 8.6, "B")
        if k:
            s.txt(101, y - 2.8, k, 7.8, "K", "r")

    lep(20, True, 1, "indítás", "spawn()")
    lep(32, True, 2, "kérdés, egy sor", '{"szoveg":"…"}')
    lep(44, False, 3, "válasz, egy sor", '{"szo":412, …}')
    lep(56, True, 4, "leállítás", "kill()", None, SROZSDA)
    s.nyil(103, 68.5, 23, 68.5, SZURKE, 0.6, 2.4, "1.4 1.1")
    s.txt(34, 66.2, "közben, ha van: hibasor a naplóba", 8.4, szin=SZURKE)
    s.txt(101, 66.2, "stderr", 7.8, "K", "r", SZURKE)
    iksz(s, 106, 67.4, SROZSDA, 1.5, 0.8)
    return s


# ---------- 21. fejezet ----------
def melyhivatkozas():
    s = S(126, 76)
    B = (
        (0.3, 0.3, 37, 21, HOMOK, KO, "kattintás", "levélben, weblapon, csevegésben", TINTA),
        (44.5, 0.3, 37, 21, HOMOK, KO, "a rendszer", "kié a cedula:// kezdetű cím?", TINTA),
        (88.7, 0.3, 37, 21, HROZSDA, ROZSDA, "értelmező", "csak uj, csak cim és szoveg", SROZSDA),
        (88.7, 40, 37, 21, HROZSDA, ROZSDA, "várakozó vázlat", "a mag állapotában, egy esemény szól róla", SROZSDA),
        (44.5, 40, 37, 21, HUVEG, UVEG, "űrlap", "kitöltve megjelenik, az adatbázis érintetlen", SUVEG),
        (0.3, 40, 37, 21, HREZ, REZ, "Mentés gomb", "ezt ember nyomja meg, vagy senki", SREZ),
    )
    for i, (x, y, w, h, f, st, c, t, sz) in enumerate(B):
        doboz(s, x, y, w, h, f, "", "", st=st)
        gomb(s, x + 4.6, y + 5, i + 1, sz)
        s.txt(x + 8.8, y + 6.2, c, 9, "B", szin=sz)
        s.tor(x + 2.4, y + 11.8, t, w - 4, 8)
    for x in (37.8, 82):
        s.nyil(x, 11, x + 6.2, 11, TINTA, 0.7, 2.4)
    s.nyil(107, 21.8, 107, 39.4, TINTA, 0.7, 2.6)
    s.txt(109.4, 31.8, "illik", 8.8, "B", szin=SUVEG)
    for x in (88.2, 44):
        s.nyil(x, 50.6, x - 6.2, 50.6, TINTA, 0.7, 2.4)
    s.path("M96 21.8V27Q96 30.4 92.6 30.4H72", None, SROZSDA, 0.7)
    s.poly([(69.6, 30.4), (72.6, 29.1), (72.6, 31.7)], SROZSDA)
    s.txt(94.4, 26.6, "nem illik", 8.8, "B", "r", SROZSDA)
    s.txt(68, 31.4, "egy sor a naplóban, más semmi", 8.4, "R", "r")
    s.rect(0.3, 66, 81.2, 9.7, None, KO, 0.35, 1, "1.4 1.1")
    s.txt(3, 72, "Az 1–5. lépést idegen indítja, a 6. a felhasználóé.", 8.4)
    return s


# ---------- 22. fejezet ----------
def meret():
    s = S(126, 74)
    L = (
        (9.16, ["Cargo-", "alap"], KO),
        (6.72, ["nevek", "nélkül"], KO),
        (5.22, ["egyben", "fordítva"], KO),
        (4.03, ["leállás,", "ha pánik"], SROZSDA),
        (3.24, ["opt-level", "s"], KO),
        (2.81, ["s, kevesebb", "paranccsal"], KO),
        (2.44, ["opt-level", "z"], KO),
    )
    w, k, y0, m = 14.4, 4.2, 58, 5.4
    for i, (v, t, c) in enumerate(L):
        x = i * (w + k)
        s.rect(x, y0 - v * m, w, v * m, c, r=0.4)
        s.txt(x + w / 2, y0 - v * m - 1.6, f"{v:.2f}".replace(".", ","), 10.4, "X", "c", SROZSDA if c == SROZSDA else TINTA)
        sorok(s, x + w / 2, y0 + 4.4, t, 8, "B" if c == SROZSDA else "R", "c")
    s.line(0, y0, 126, y0, TINTA, 0.4)
    s.txt(3 * (w + k) + w / 2, 72.6, "a sablon", 8.6, "X", "c", SROZSDA)
    s.nyil(20, 5, 3 * (w + k) - 2, 5, SZURKE, 0.5, 2.2)
    s.txt(37, 3.2, "ezt a sablon megteszi helyetted", 8, "R", "c", SZURKE)
    s.nyil(4 * (w + k), 24, 126, 24, SZURKE, 0.5, 2.2)
    s.txt(4 * (w + k), 22.2, "ezt neked kell bekapcsolni", 8, "R", "l", SZURKE)
    return s


def osszetetel():
    s = S(126, 47)
    L = (
        (27, ROZSDA, PAPIR, ["saját kód és", "a rád szabott", "sablonok"]),
        (20, TENGER, PAPIR, ["SQLite", "(C-kód)"]),
        (13, KO, TINTA, ["Rust alap-", "könyvtár"]),
        (19, UVEG, PAPIR, ["Tauri, ablak-", "kezelő,", "bővítmények"]),
        (9, REZ, TINTA, []),
        (12, "#e2dfd6", TINTA, ["nyolcvan", "kisebb", "csomag"]),
    )
    s.txt(0, 3.6, "4,3 megabájt gépi kód", 9.4, "B")
    x = 0
    for v, c, sz, t in L:
        w = v / 100 * 126
        s.rect(x, 7, w - 0.6, 20, c, r=0.5)
        s.txt(x + (w - 0.6) / 2, 19, f"{v}%", 12 if v > 10 else 10.4, "X", "c", sz)
        if t:
            s.line(x + 0.9, 27.6, x + 0.9, 30, SZURKE, 0.3)
        else:
            s.line(x + w / 2, 6.4, x + w / 2, 4.6, SZURKE, 0.3)
            s.txt(x + w / 2, 3.4, "reguláris kifejezések", 8, "R", "c")
        sorok(s, x + 0.4, 33.6, t, 8)
        x += w
    return s


# ---------- 24. fejezet ----------
def kulcs(s, x, y, c, m=1.0):
    s.circ(x, y, 1.7 * m, None, c, 0.8)
    s.line(x + 1.7 * m, y, x + 6 * m, y, c, 0.8)
    s.line(x + 4.4 * m, y, x + 4.4 * m, y + 1.6 * m, c, 0.8)
    s.line(x + 6 * m, y, x + 6 * m, y + 1.6 * m, c, 0.8)


def alairasok():
    s = S(126, 82)
    X = (41, 63.5, 85, 107.5)
    w = 18.3
    for x, t in zip(X, ("csomagolás", "telepítés", "első indítás", "frissítés"), strict=True):
        s.txt(x + w / 2, 4, t, 8.6, "B", "c", SZURKE)
        s.line(x + w / 2, 6.6, x + w / 2, 82, "#ddd8cb", 0.3)
    R = (
        ("a rendszeré", ["Apple, Microsoft", "tanúsítványa"], ROZSDA, HROZSDA, SROZSDA, 2, ["a gép", "nézi meg"]),
        ("a frissítőé", ["a te kulcspárod,", "nem jár le"], UVEG, HUVEG, SUVEG, 3, ["a saját", "programod"]),
        ("a csomagtáré", ["GPG-kulcs, csak", "Linuxon"], TENGER, HTENGER, STENGER, 1, ["a csomag-", "kezelő"]),
    )
    for i, (n, t, c, h, sc, v, ki) in enumerate(R):
        y = 9 + i * 25
        s.rect(0, y, 126, 22.6, h, r=1)
        s.txt(2.6, y + 7, n, 10, "X", szin=sc)
        sorok(s, 2.6, y + 12.4, t, 8)
        a, b = X[0] + w / 2, X[v] + w / 2
        s.line(a, y + 8, b, y + 8, c, 0.9)
        s.circ(a, y + 8, 4.4, PAPIR, c, 0.7)
        kulcs(s, a - 1.55, y + 7.5, sc, 0.72)
        s.circ(b, y + 8, 4.4, PAPIR, c, 0.7)
        pipa(s, b, y + 8.1, sc, 1.4, 0.9)
        s.txt(a, y + 17.4, "itt készül", 8, "R", "c")
        sorok(s, b, y + 16.4, ki, 8, "B", "c")
    return s


# ---------- 25. fejezet ----------
def frissites():
    s = S(126, 96)
    s.rect(0.3, 0.3, 37, 95.4, HOMOK, KO, 0.4, 1)
    s.txt(3, 6.8, "a tárhelyed", 10, "X")
    s.rect(47, 0.3, 78.7, 95.4, HUVEG, UVEG, 0.5, 1)
    s.txt(50, 6.8, "a program, a felhasználónál", 10, "X", szin=SUVEG)
    s.rect(4, 12, 29.5, 25, "#ffffff", SROZSDA, 0.6, 0.8, "1.6 1.1")
    s.txt(6, 17.6, "jegyzék", 9.2, "B")
    sorok(s, 6, 22.4, ["verzió, cím,", "a csomag aláírása"], 8)
    s.txt(6, 33.4, "nincs aláírva", 8.4, "B", szin=SROZSDA)
    s.rect(4, 46, 29.5, 21, "#ffffff", SUVEG, 0.8, 0.8)
    s.txt(6, 51.6, "csomag", 9.2, "B")
    s.txt(6, 57, "a te kulcsoddal", 8)
    s.txt(6, 62.4, "aláírva", 8.4, "B", szin=SUVEG)
    kulcs(s, 25, 61.4, SUVEG, 0.85)
    s.tor(4, 73.4, "Aki csak a tárhelyhez fér hozzá, a jegyzéket átírhatja, a csomagot nem. De régi csomagot kitehet.", 30.5, 8, szin=SROZSDA)
    L = (
        (12, "letölti a jegyzéket", "https, naponta egyszer elég", None),
        (28, "nagyobb a verzió, mint az enyém?", "", "nem: vége, nincs teendő"),
        (44, "letölti a csomagot", "a jegyzékben álló címről", None),
        (60, "jó az aláírás a beépített kulccsal?", "", "nem: eldobja"),
        (76, "telepít és újraindul", "a régi helyére", None),
    )
    for i, (y, t, u, n) in enumerate(L):
        gomb(s, 53, y + 5, i + 1, SUVEG)
        s.txt(58, y + (6.2 if not (u or n) else 4.4), t, 8.8, "B")
        if u:
            s.txt(58, y + 9, u, 8, szin=SZURKE)
        if n:
            s.txt(58, y + 9, n, 8, szin=SROZSDA)
        if i < 4:
            s.nyil(53, y + 8, 53, y + 18, SUVEG, 0.7, 2.4)
    s.nyil(34, 17, 49.8, 17, TINTA, 0.7, 2.4)
    s.nyil(34, 49, 49.8, 49, TINTA, 0.7, 2.4)
    s.rect(58, 88, 65, 5.6, SREZ, r=0.6)
    s.txt(59.8, 91.9, "requireSignedVersion", 7.8, "KB", szin=PAPIR)
    s.txt(62.4 + s.szel("requireSignedVersion", 7.8, "KB"), 91.9, "a 4. ponthoz", 8, szin=PAPIR)
    return s


# ---------- 26. fejezet ----------
def munkafolyamat():
    s = S(126, 73)
    kozep(s, 0.3, 28, 17, 13, HOMOK, [("címke", 8, "R", TINTA), ("v1.1.0", 8.6, "KB", TINTA)], st=KO)
    s.nyil(17.8, 34.5, 23.6, 34.5, TINTA, 0.7, 2.2)
    s.rect(24, 8, 29, 53, HUVEG, UVEG, 0.5, 1)
    s.txt(26, 14, "próba", 10, "X", szin=SUVEG)
    a = sorok(s, 26, 19.4, ["lint", "lappróbák", "cargo fmt", "clippy", "cargo test", "cargo deny"], 8.2, sk=1.36)
    s.line(26, a, 51, a, UVEG, 0.35)
    s.txt(26, a + 5, "Ubuntu", 8.2, "B")
    s.txt(26, a + 9.6, "contents: read", 7.6, "KB", szin=SUVEG)
    s.txt(26, a + 14, "titok: nincs", 8, "B")
    X = 60
    for i, (n, c) in enumerate(
        (("macOS, Apple-chip", "aarch64-apple-darwin"), ("macOS, Intel", "x86_64-apple-darwin"), ("Windows", "x86_64-pc-windows-msvc"), ("Ubuntu 22.04", "x86_64-unknown-linux-gnu"))
    ):
        y = 8 + i * 13.6
        s.rect(X, y, 42, 12.2, HROZSDA, ROZSDA, 0.4, 0.8)
        s.txt(X + 2, y + 5.2, n, 8.8, "B", szin=SROZSDA)
        s.txt(X + 2, y + 9.8, c, 7.6, "K")
        s.path(f"M53.2 34.5H56.4V{y + 6.1:.2f}H58.6", None, TINTA, 0.55)
        s.poly([(60, y + 6.1), (57.9, y + 5.1), (57.9, y + 7.1)], TINTA)
        s.path(f"M102 {y + 6.1:.2f}H105.4V34.5H107", None, TINTA, 0.55)
    s.poly([(109, 34.5), (106.8, 33.5), (106.8, 35.5)], TINTA)
    s.txt(X, 4.4, "csomag, egyszerre négy gépen", 9, "X", szin=SROZSDA)
    s.txt(X, 66.6, "contents: write", 7.6, "KB", szin=SROZSDA)
    s.txt(X, 71, "itt látszanak a titkok", 8, "B")
    s.rect(109, 21, 16.7, 27, "#ffffff", SZURKE, 0.5, 0.8, "1.5 1.1")
    s.txt(117.4, 27, "vázlat", 8.8, "B", "c")
    sorok(s, 117.4, 32.6, ["ember", "nézi át,", "és ő teszi", "közzé"], 8, "R", "c")
    return s


# ---------- 27. fejezet ----------
def bovitmenyek():
    with open(f"{ADAT}/bovitmeny_tamogatas.json", encoding="utf-8") as f:
        d = json.load(f)
    R = ("windows", "macos", "linux", "ios", "android")

    def fajta(v):
        a = [v[r] for r in R]
        if all(x == "full" for x in a):
            return 0
        if "partial" in a:
            return 1
        if a[3] == a[4] == "none":
            return 2
        return 4 if v["macos"] == "full" else 3

    cs = {k: sorted(n for n, v in d.items() if fajta(v) == k) for k in range(5)}
    assert [len(cs[k]) for k in range(5)] == [10, 6, 9, 4, 1]
    cim = ("mindenhol egyformán", "telefonon kevesebbet tud", "csak asztalon", "csak telefonon", "telefonon és macOS-en")
    s = S(126, 104)
    m, w = 4.55, 6.2

    def oszlop(x0, F):
        y = 7
        for i, t in enumerate(("Win", "mac", "Lin", "iOS", "And")):
            s.txt(x0 + 29 + (i + 0.5) * w, 3.4, t, 7.6, "B", "c", SZURKE)
        for k in F:
            s.txt(x0, y + 3, cim[k], 8.6, "X", szin=(SUVEG, SREZ, STENGER, SROZSDA, TINTA)[k])
            y += 5
            for n in cs[k]:
                s.line(x0, y + m - 0.2, x0 + 60, y + m - 0.2, "#e4dfd3", 0.2)
                s.txt(x0, y + 3.1, n, 7.7, "K")
                for i, r in enumerate(R):
                    x, yy, a = x0 + 29 + (i + 0.5) * w, y + 2.1, d[n][r]
                    if a == "full":
                        s.circ(x, yy, 1.45, SUVEG)
                    elif a == "partial":
                        s.circ(x, yy, 1.3, PAPIR, SREZ, 0.45)
                        s.path(f"M{x:.2f} {yy - 1.3:.2f}A1.3 1.3 0 0 0 {x:.2f} {yy + 1.3:.2f}Z", SREZ)
                    else:
                        s.line(x - 0.9, yy, x + 0.9, yy, KO, 0.5)
                y += m
            y += 2.6
        return y

    a = oszlop(0, (0, 1))
    b = oszlop(66, (2, 3, 4))
    y = max(a, b) + 3.2
    s.circ(1.5, y - 1, 1.45, SUVEG)
    p = 4.4 + s.txt(4.4, y, "teljes", 8) + 5
    s.circ(p, y - 1, 1.3, PAPIR, SREZ, 0.45)
    s.path(f"M{p:.2f} {y - 2.3:.2f}A1.3 1.3 0 0 0 {p:.2f} {y + 0.3:.2f}Z", SREZ)
    p += 3 + s.txt(p + 3, y, "részleges", 8) + 5
    s.line(p, y - 1, p + 1.8, y - 1, KO, 0.5)
    s.txt(p + 3.4, y, "nincs", 8)
    s.h = y + 1.6
    return s


# ---------- 29. fejezet ----------
def retegek():
    s = S(126, 83)
    L = (
        ("tiszta függvény, adatbázis", "cargo test", "14 próba", "0,03 s alatt", HUVEG, UVEG, SUVEG),
        ("parancs és kapu, ablak nélkül", "MockRuntime", "6 próba", "ugyanabban a futásban", HUVEG, UVEG, SUVEG),
        ("felület, mag nélkül", "vitest, mockIPC", "5 próba", "fél másodperc", HUVEG, UVEG, SUVEG),
        ("egész program, igazi ablakban", "WebDriver", "hiányzik", "nagyobb programnál kell", "#ffffff", KO, SZURKE),
        ("ember, a kész csomaggal", "kiadási lap, D függelék", "7 pont", "kiadásonként", HREZ, REZ, SREZ),
    )
    for i, (a, b, n, t, h, st, sc) in enumerate(L):
        y = i * 16.6 + 0.3
        be = (4 - i) * 4.6
        s.rect(be, y, 100 - 2 * be, 14.4, h, st, 0.5, 1, "1.6 1.1" if h == "#ffffff" else None)
        x = 50
        s.txt(x, y + 6.2, a, 9, "B", "c")
        s.txt(x, y + 11, b, 7.8, "K", "c", sc)
        s.txt(126, y + 6.2, n, 9, "X", "r", sc)
        s.tor(126, y + 10.4, t, 23 if i > 2 else 24, 7.6, "R", "r")
    return s


# ---------- 34. fejezet ----------
def hid_zar():
    s = S(126, 74, "#13223a")
    eg = ("#16294a", "#1d3557", "#2b4a70", "#4a6687", "#8a7f88", "#d59a6c")
    for i, c in enumerate(eg):
        y0, y1 = i * 9.7, (i + 1) * 9.7 + 0.2
        for j in range(8):
            t = j / 8
            s.rect(0, y0 + (y1 - y0) * t, 126, (y1 - y0) / 8 + 0.15, kever(c, eg[min(i + 1, 5)], t))
    # a Hyadok, valódi helyükön: kelet balra; a théta Tauri itt is kettő
    for ra, de, r in (
        (68.98, 16.51, 0.75),
        (64.95, 15.63, 0.36),
        (65.73, 17.54, 0.36),
        (67.15, 19.18, 0.38),
        (67.14, 15.96, 0.27),
        (67.17, 15.87, 0.34),
        (66.37, 17.93, 0.2),
        (65.95, 17.44, 0.18),
        (68.46, 14.84, 0.18),
        (67.21, 13.05, 0.17),
        (66.58, 15.62, 0.17),
        (64.99, 14.04, 0.15),
        (69.54, 12.51, 0.2),
    ):
        s.circ(84 + (68.98 - ra) * 0.958 * 3.3, 13 - (de - 16.51) * 3.3, r, "#fdf6e3")
    for x, y, r in ((116, 6, 0.2), (16, 7, 0.18), (28, 12, 0.22), (41, 5, 0.16), (54, 9, 0.2), (65, 4, 0.15), (70, 17, 0.14), (12, 17, 0.14), (119, 17, 0.17), (36, 19, 0.13)):
        s.circ(x, y, r, "#fdf6e3")
    jelenet(s, "#1f3f63", 34, 3, 123, 45, 58, 74, 0.82, 0.26)
    # tükörfény a vízen
    for x, w, c in ((63, 9, "#f7c948"), (24, 12, "#bfeceb"), (104, 7, "#f7d98a")):
        for i in range(5):
            s.line(x - w * (0.5 - i * 0.07), 60.4 + i * 2.3, x + w * (0.5 - i * 0.07), 60.4 + i * 2.3, c, 0.3, None, round(0.5 - i * 0.08, 2))
    # aki kopog: lámpás alak a hídon, a kapu előtt
    x, y = 54.6, 45
    s.path(f"M{x - 0.8} {y}L{x - 0.55} {y - 2.3}Q{x} {y - 2.9} {x + 0.55} {y - 2.3}L{x + 0.8} {y}Z", "#0b1017")
    s.circ(x, y - 3.2, 0.62, "#0b1017")
    s.line(x + 0.4, y - 2.1, x + 1.5, y - 2.3, "#0b1017", 0.3)
    s.circ(x + 1.7, y - 1.7, 1.5, "#f7c948", op=0.28)
    s.circ(x + 1.7, y - 1.7, 0.42, "#ffe9a8")
    hullam(s, 0, 126, 68, "#7f98b3", 0.22, 2, 0.35, 4)
    return s


RAJZ2 = {
    "elkulonites": elkulonites,
    "kozlemenyek": kozlemenyek,
    "ablakelet": ablakelet,
    "adatbazis": adatbazis,
    "oldalkocsi_rajz": oldalkocsi_rajz,
    "melyhivatkozas": melyhivatkozas,
    "meret": meret,
    "osszetetel": osszetetel,
    "alairasok": alairasok,
    "frissites": frissites,
    "munkafolyamat": munkafolyamat,
    "bovitmenyek": bovitmenyek,
    "retegek": retegek,
    "hid_zar": hid_zar,
}
