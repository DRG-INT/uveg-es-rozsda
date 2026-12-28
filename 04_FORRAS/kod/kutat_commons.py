"""Szabad licencű fotók keresése a Wikimedia Commonson; csak ellenőrizhető licencű képet jegyez fel."""

import json
import os
import re
import subprocess
import time
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/commons")
KERD = {
    "oldalkocsi": "Sidecar",
    "legiutantoltes": "Aerial refueling",
    "hazkoltoztetes": "Structure relocation",
    "abuszimbel": "Abu Simbel",
    "zsilip": "Lock (water navigation)",
    "tolmacs": "Language interpretation",
    "fuggohid": "Suspension bridge",
    "legzsilip": "Airlock",
    "posta": "Post office",
    "hosszabbito": "AC power plugs and sockets",
    "hyper": "HyperCard",
    "teszt": "Load testing",
    "pantograph": "Rosetta Stone",
    "kulcslyuk": "Peephole",
    "ablak": "Window",
    "novenyhaz": "Greenhouse",
    "vashid": "The Iron Bridge",
    "zarandok": "Safe conduct",
    "crew": "Mission control center",
    "logarlec": "Slide rule",
    "menu": "Menu",
    "monnow": "Monnow Bridge",
    "valentre": "Pont Valentré",
    "kapuhaz": "Gatehouse",
    "felvonohid": "Drawbridge",
    "towerbridge": "Tower Bridge",
    "palmhouse": "Palm House, Kew Gardens",
    "crystal": "The Crystal Palace",
    "nyugati": "Budapest Nyugati station",
    "nagycsarnok": "Great Market Hall (Budapest)",
    "galleria": "Galleria Vittorio Emanuele II",
    "ablakuveg": "Glazier",
    "uvegfuvo": "Glassblowing",
    "olomuveg": "Stained glass",
    "rozsda": "Rust",
    "kohasz": "Blast furnace",
    "ontode": "Foundry",
    "kovacs": "Blacksmith",
    "next": "NeXT Computer",
    "alto": "Xerox Alto",
    "mac": "Macintosh 128K",
    "mosaic": "NCSA Mosaic",
    "netscape": "Netscape",
    "bongeszohaboru": "Browser wars",
    "webkit": "WebKit",
    "electron": "Electron (software framework)",
    "rustnyelv": "Rust (programming language)",
    "hoare": "Tony Hoare",
    "hopper": "Grace Hopper",
    "bogar": "Software bug",
    "morris": "Morris worm",
    "thompson": "Ken Thompson",
    "saltzer": "Jerry Saltzer",
    "multics": "Multics",
    "dennis": "Jack Dennis",
    "luhmann": "Zettelkasten",
    "kartoteka": "Library catalog",
    "indexkartya": "Index card",
    "mundaneum": "Mundaneum",
    "otlet": "Paul Otlet",
    "kontener": "Containerization",
    "kontenerkikoto": "Container port",
    "rotterdam": "Port of Rotterdam",
    "hamburg": "Port of Hamburg",
    "vam": "Customs",
    "utlevel": "Passport",
    "forgokereszt": "Turnstile",
    "kulcs": "Lock and key",
    "pecset": "Sealing wax",
    "pecset2": "Seal (emblem)",
    "pancel": "Vault (architecture)",
    "trezor": "Bank vault",
    "hajo": "Container ship",
    "vilagitotorony": "Lighthouse",
    "daru": "Container crane",
    "stopper": "Stopwatch",
    "merleg": "Weighing scale",
    "tolomero": "Calipers",
    "toresproba": "Crash test",
    "szelcsatorna": "Wind tunnel",
    "torespad": "Engine test stand",
    "telefon": "Smartphone",
    "erintes": "Touchscreen",
    "iphone": "iPhone (1st generation)",
    "android": "HTC Dream",
    "talca": "Drawer (furniture)",
    "muhely": "Workshop",
    "szerszam": "Tool",
    "futoszalag": "Assembly line",
    "sorbanallas": "Queue area",
    "csoposto": "Pneumatic tube",
    "tavirda": "Telegraph office",
    "kapcsolotabla": "Telephone switchboard",
    "valto": "Railroad switch",
    "jelzo": "Railway signal",
    "valtotorony": "Signalling control",
    "hyadok": "Hyades (star cluster)",
    "bika": "Taurus (constellation)",
    "bika2": "Aldebaran",
    "kod": "Crab Nebula",
    "banan": "Bananas",
    "forditogep": "Compiler",
    "lyukkartya": "Punched card",
    "eniac": "ENIAC",
    "hd": "Hard disk drive",
    "floppy": "Floppy disk",
    "cdrom": "CD-ROM",
}
LIC = re.compile(r"^(cc0|cc by( |-)(sa )?|cc by-sa|cc-by|public domain|pd)", re.I)


def get(u):
    """Lekérés; ha a kiszolgáló várakozást kér, kivárja."""
    for n in range(7):
        r = subprocess.run(["curl", "-sL", "-i", "--max-time", "50", "-A", "research-client/1.0 (offline book, single thread)", u], capture_output=True, check=False).stdout.decode("utf-8", "replace")
        fej, _, test = r.partition("\r\n\r\n")
        try:
            d = json.loads(test)
            if "error" not in d:
                return d
        except json.JSONDecodeError:
            pass
        m = re.search(r"(?im)^retry-after:\s*(\d+)", fej)
        v = min(int(m[1]) + 5, 600) if m else 20 * (n + 1)
        print("  várakozás", v, fej.split("\r\n")[0], flush=True)
        time.sleep(v)
    return {}


def main():
    os.makedirs(KI, exist_ok=True)
    ut = os.path.join(KI, "jeloltek.json")
    ki = json.loads(Path(ut).read_text(encoding="utf-8")) if os.path.exists(ut) else {}
    for k, q in KERD.items():
        if ki.get(k):
            continue
        nyelv, q = q.split(":", 1) if q.startswith("hu:") else ("en", q)
        u = (
            f"https://{nyelv}.wikipedia.org/w/api.php?action=query&format=json&generator=images&redirects=1&gimlimit=40&titles="
            + urllib.parse.quote(q)
            + "&prop=imageinfo&iiprop=url|size|extmetadata|mime&iiurlwidth=330"
        )
        L = []
        for p in sorted(get(u).get("query", {}).get("pages", {}).values(), key=lambda x: x.get("index", 99)):
            i = p.get("imageinfo", [None])[0]
            if not i:
                continue
            m = i.get("extmetadata", {})
            lic = m.get("LicenseShortName", {}).get("value", "")
            if not LIC.match(lic) or i["width"] < 900 or i["mime"] != "image/jpeg":
                continue

            def tiszta(s):
                return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", s)).strip()

            L.append(
                {
                    "cim": p["title"],
                    "w": i["width"],
                    "h": i["height"],
                    "lic": lic,
                    "szerzo": tiszta(m.get("Artist", {}).get("value", ""))[:120],
                    "lap": i["descriptionurl"],
                    "url": i["url"],
                    "kis": i["thumburl"],
                    "leiras": tiszta(m.get("ImageDescription", {}).get("value", ""))[:200],
                }
            )
        ki[k] = L
        Path(ut).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
        print(k, len(L), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
