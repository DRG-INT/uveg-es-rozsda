"""Szöveglinter: magyar helyesírás (hunspell hu_HU), tipográfia, hivatkozások, tiltott szavak.
lint_szoveg.py          hibalista, hibánál 1-es kilépési kód
lint_szoveg.py szavak   csak az ismeretlen szavak"""

import ast
import collections
import glob
import os
import re
import sys

import phunspell

from elemzo import beolvas, mondatok
from forrasok import AJANLOTT, F

ITT = os.path.dirname(os.path.abspath(__file__))
SZ = os.path.join(ITT, "../szoveg")
_T = os.path.join(ITT, "tiltott.txt")  # helyi lista, soronként egy minta; hiányozhat
_M = []
if os.path.exists(_T):
    with open(_T, encoding="utf-8") as _f:
        _M = _f.read().split("\n")
TILTOTT = re.compile("|".join(x for x in _M if x) or r"(?!)", re.I)
SAJAT = set()
with open(os.path.join(ITT, "sajat_szavak.txt"), encoding="utf-8") as _f:
    SAJAT = set(_f.read().split())


def szovegek():
    for f in sorted(glob.glob(SZ + "/*.md")):
        with open(f, encoding="utf-8") as h:
            kodban = False
            for n, s in enumerate(h, 1):
                if s.startswith("~~~"):  # beírt programrészlet: csak a képaláírása szöveg
                    kodban = "|" in s
                    s = s.partition("|")[2]
                elif kodban:
                    continue
                yield f"{os.path.basename(f)}:{n}", s.rstrip("\n")
    for p in ("rajz.py", "rajz2.py", "csillag.py", "borito.py"):
        with open(os.path.join(ITT, p), encoding="utf-8") as h:
            fa = ast.parse(h.read())
        for x in ast.walk(fa):
            if (
                isinstance(x, ast.Constant)
                and isinstance(x.value, str)
                and re.search(r"[a-záéíóöőúüű]{3,} |[áéíóöőúüű]", x.value)
                and not re.search(r"#(set|place|text|image)|place\(|rotate\(|width:|text\(|\bmm\b.*[,)]", x.value)
                and not x.value.endswith(".py")
            ):
                yield f"{p}:{x.lineno}", x.value


def tisztit(s):
    s = re.sub(r"`[^`]+`", " ", s)
    s = re.sub(r"https?://\S+|\S+\.(org|hu|com|gov|edu|app|dev|io|rs|ts|json|toml|html|css|lock|yml|exe|dmg|msi|deb|rpm|plist|xml)\b", " ", s)
    s = re.sub(r"\[@[^\]]*\]|\{[FAR]:\w+\||\{KOD\|[^|]*\||\{(TABLA|BIZ|TEVHIT|LEP|DOBOZ)\|", " ", s)
    return re.sub(r"[*{}|;#]", " ", s)


def tipografia(s):
    h = []
    s = re.sub(r"`[^`]+`", "kód", re.sub(r"\{KOD\|[^|]*\|", "", s))
    t = re.sub(r" ?\[@[^\]]*\]|https?://\S+", "", s)
    if TILTOTT.search(s):
        h.append("tiltott szó")
    if re.search(r"\S  +\S", t) and not t.startswith("|"):
        h.append("dupla szóköz")
    if re.search(r"\w [,.;:!?](?!\d| \d)", re.sub(r"\[@[^\]]*\]", "X", s).replace(" X", "")):
        h.append("szóköz írásjel előtt")
    if (m := re.search(r"\b([^\W\d]{2,}) \1\b", t, re.I)) and m[1].lower() not in ("sok", "az", "el"):
        h.append(f"szóismétlés: {m[1]}")
    if "--" in t or "—" in t:
        h.append("kettős kötőjel vagy kvirtmínusz")
    if t.count("„") != t.count("”") or '"' in t:
        h.append("idézőjel")
    if t.count("(") != t.count(")") or t.count("**") % 2 or t.replace("**", "").count("*") % 2:
        h.append("párosítatlan jel")
    if re.search(r"\.\.(?!\.)|,,|[a-záéíóöőúüű]\.[A-ZÁÉÍÓÖŐÚÜŰ]", t):
        h.append("írásjelhiba")
    if re.search(r"\ba [aáeéiíoóöőuúüű]", t):
        h.append("névelő: " + re.search(r"\ba [aáeéiíoóöőuúüű]\w*", t)[0])
    return h


def szavak(s):
    for w in re.findall(r"[^\W\d_]+(?:['’ʼ-][^\W\d_]+)*['’]?", tisztit(s)):
        yield w.strip("-")


def main():
    hu = phunspell.Phunspell("hu_HU")
    ism = collections.defaultdict(list)
    hiba = []
    memo = {}

    def jo(w):
        if w not in memo:
            memo[w] = w in SAJAT or len(w) < 2 or hu.lookup(w) or hu.lookup(w[0].lower() + w[1:]) or ("-" in w and all(jo(r) or len(r) < 5 for r in w.split("-")))
        return memo[w]

    for hely, s in szovegek():
        for w in szavak(s):
            if not jo(w):
                ism[w].append(hely)
        if ".py" not in hely:
            hiba += [f"{hely}: {h}" for h in tipografia(s)]
    e, fej, fug = beolvas()
    hiv = set(re.findall(r"@(\w+)", "".join(s for _, s in szovegek())))
    hiba += [f"hiányzó forrás: {k}" for k in hiv - set(F)] + [f"nem hivatkozott forrás: {k}" for k in set(F) - hiv]
    volt = collections.Counter()
    for x in [*e, *fej, *fug]:
        for b in x["blokk"]:
            if b[0] == "kep":
                volt[b[1] + ":" + b[2]] += 1
                if len(b[3]) < 12:
                    hiba.append(f"rövid képaláírás: {b[2]}")
            if b[0] == "p":
                hiba += [f"{x['fej'] or 'eleje'}. fejezet, hosszú mondat ({len(m.split())} szó): {m[:70]}" for m in mondatok(b[1]) if len(m.split()) > 48]
        if x in fej and x["fej"] not in ("32", "33") and not any(b[0] == "biz" for b in x["blokk"]):
            hiba.append(f"nincs tételjegyzék: {x['fej']}")
    hiba += [f"kétszer szereplő kép: {k}" for k, n in volt.items() if n > 1]
    kepek = {os.path.basename(f)[:-4] for f in glob.glob(ITT + "/../../02_ILLUSZTRACIOK/*.svg")}
    hiba += [f"nem használt ábra: {k}" for k in kepek - {k[2:] for k in volt}]
    if TILTOTT.search(" ".join([*F.values(), *AJANLOTT])):
        hiba.append("tiltott szó a források között")
    if len(sys.argv) > 1:
        print("\n".join(f"{w}\t{len(h)}\t{h[0]}" for w, h in sorted(ism.items())))
        return
    print(*hiba, sep="\n")
    print(f"helyesírás: {len(ism)} ismeretlen szó; egyéb hiba: {len(hiba)}")
    sys.exit(bool(ism or hiba))


if __name__ == "__main__":
    main()
