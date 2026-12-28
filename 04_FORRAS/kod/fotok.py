"""A kiválasztott szabad licencű fotók letöltése és a képjegyzék adatainak kiírása."""

import io
import json
import os
import re
import subprocess
import time
import urllib.parse

from PIL import Image

ITT = os.path.dirname(os.path.abspath(__file__))
WEB = os.path.join(ITT, "../../05_KUTATAS/web/commons")
KI = os.path.join(ITT, "../../03_KEPEK_RENDEREK/fotok")
# név: (téma a jelöltek között, a fájlcím egy része)
VAL = {
    "kapushid": ("monnow", "Monmouth - Monnow"),
    "valentre": ("valentre", "vgen"),
    "palmahaz": ("palmhouse", "Kew Gardens Palm"),
    "palmahaz2": ("palmhouse", "atrium"),
    "webszerver": ("next", "First Web"),
    "bogar": ("bogar", "First Computer"),
    "valto": ("valto", "Double slip"),
    "merleg": ("merleg", "Dezimalwaage"),
    "morse": ("tavirda", "Morsetaste"),
    "posta": ("posta", "Microcosm"),
    "pragaposta": ("sorbanallas", "Prague"),
    "kapcsolo": ("kapcsolotabla", "Offutt"),
    "tolmacs": ("tolmacs", "Alan ILO"),
    "papirusz": ("utlevel", "Arabic papyrus"),
    "utlevel": ("utlevel", "First Japanese"),
    "forgokereszt": ("forgokereszt", "NYCS"),
    "placcius": ("luhmann", "Placcius"),
    "kartyaosztaly": ("kartoteka", "Card Division"),
    "mundaneum": ("mundaneum", "Tir"),
    "kardex": ("indexkartya", "kardex"),
    "uvegfuvo": ("uvegfuvo", "Brooklyn"),
    "ontode": ("ontode", "Gussmetall"),
    "vonat": ("kontener", "Intermodal train"),
    "terminal": ("kontener", "Line3174"),
    "hajo": ("hajo", "MAERSK MC"),
    "vilagito": ("vilagitotorony", "Europa Point"),
    "pecset": ("pecset", "letters"),
    "hengerpecset": ("pecset2", "Cylinder"),
    "trezor": ("trezor", "Winona"),
    "stopper": ("stopper", "Moinet"),
    "fiat": ("toresproba", "Fiat"),
    "szelcsatorna": ("szelcsatorna", "Mary Jackson"),
    "futoszalag": ("futoszalag", "Ford assembly"),
    "hyadok": ("hyadok", "Hyades"),
    "bika": ("bika", "Urania"),
    "floppy": ("floppy", "8-inch floppy disk - IZOT, Bulgaria.jpg"),
    "oldalkocsi": ("oldalkocsi", "NSU"),
    "utantoltes": ("legiutantoltes", "Lucky"),
    "hazkoltoztetes": ("hazkoltoztetes", "Belleview"),
    "hazkocsi": ("hazkoltoztetes", "Hydrolic"),
    "zsilip": ("legzsilip", "STS-103"),
    "terheles": ("teszt", "Umgeni"),
    "htc": ("android", "flipside"),
    "ontomunkas": ("ontode", "Foundryman"),
    "szerszam": ("ablakuveg", "Glazier"),
}


def letolt(u, ut, kesz):
    """Egy fájl letöltése; ha a szerver várakozást kér (Retry-After), kivárja."""
    for _ in range(5):
        r = subprocess.run(["curl", "-sL", "-D", ut + ".fej", "--max-time", "90", "-A", "research-client/1.0", u], capture_output=True, check=False).stdout
        with open(ut + ".fej", encoding="latin-1") as f:
            fej = f.read()
        os.remove(ut + ".fej")
        try:
            kesz(r)
            return True
        except (OSError, ValueError):
            m = re.findall(r"(?im)^retry-after:\s*(\d+)", fej)
            v = int(m[-1]) + 15 if m else 120
            print("várakozás", v, os.path.basename(ut), flush=True)
            time.sleep(v)
    print("HIÁNYZIK", ut, flush=True)
    return False


def melyik(d, tema, resz):
    return next(x for x in d[tema] if resz.lower() in x["cim"].lower())


def main():
    os.makedirs(KI, exist_ok=True)
    with open(f"{WEB}/jeloltek.json", encoding="utf-8") as f:
        d = json.load(f)
    J = {}
    for k, (tema, resz) in VAL.items():
        x = melyik(d, tema, resz)
        J[k] = {"cim": re.sub(r"\.\w+$", "", x["cim"][5:]), "szerzo": x["szerzo"], "lic": x["lic"], "lap": x["lap"], "leiras": x["leiras"]}
    with open(f"{KI}/fotok.json", "w", encoding="utf-8") as f:
        json.dump(J, f, ensure_ascii=False, indent=1)
    alap = "https://commons.wikimedia.org/wiki/Special:FilePath/"
    for k, (tema, resz) in VAL.items():
        x, ut = melyik(d, tema, resz), f"{KI}/{k}.jpg"
        if os.path.exists(ut):
            continue

        def jpg(r, ut=ut):
            im = Image.open(io.BytesIO(r)).convert("RGB")
            im.thumbnail((1800, 1800))
            im.save(ut, quality=88)

        print(k, letolt(alap + urllib.parse.quote(x["cim"][5:]) + ("?width=1920" if x["w"] > 2000 else ""), ut, jpg), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
