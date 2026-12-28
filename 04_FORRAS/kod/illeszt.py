"""A fényképek nagyításának kiválasztása fejezetenként, hogy kevés legyen az üres hely, és ne maradjon csonka utolsó oldal."""

import json
import os

import pymupdf
import typst

import tordel
from elemzo import beolvas, szep

MM = 72 / 25.4
FAKT = (1.0, *(x / 100 for x in (103, 106, 109, 97, 94, 91, 88, 85, 82, 79, 76, 73, 70, 67)))


def toltes(d):
    """Oldalanként a legalsó tartalom helye a szedéstükörben (0–1)."""
    ki = []
    for p in d:
        L = [b[3] for b in p.get_text("blocks") if 24 * MM < b[1] < 222 * MM]
        L += [i["bbox"][3] for i in p.get_image_info() if i["bbox"][3] < 224 * MM]
        L += [r["rect"].y1 for r in p.get_drawings() if r["rect"].y0 > 24 * MM and r["rect"].y1 < 224 * MM]
        ki.append((max(L, default=26 * MM) / MM - 26) / 195)
    return ki


def main():
    _, fej, _ = beolvas()
    ki = {}
    for x in fej:
        jo = None
        for m in FAKT:
            t = ['#import "/04_FORRAS/typst/sablon.typ": *', '#show: konyv.with(cim: "", szerzo: "")', f'#fejezet({x["fej"]}, "{szep(x["cim"])}", {tordel.T(x["lead"])})', *tordel.fejtest(x, m)]
            b = typst.compile("\n".join(t).encode(), root=tordel.GY, font_paths=[tordel.GY + "/04_FORRAS/betuk"], ignore_system_fonts=True, sys_inputs={"proba": "1"})
            f = toltes(pymupdf.open(stream=b, filetype="pdf"))
            pont = sum(max(0, 0.94 - q) for q in f[:-1]) + 2.2 * max(0, 0.42 - f[-1]) + 0.9 * abs(m - 1)
            if jo is None or pont < jo[0] - 1e-6:
                jo = (pont, m, len(f), [round(q, 2) for q in f])
        ki[x["fej"]] = jo[1]
        print(x["fej"], *jo)
    with open(os.path.join(tordel.ITT, "meretek.json"), "w", encoding="utf-8") as f:
        json.dump(ki, f)


if __name__ == "__main__":
    main()
