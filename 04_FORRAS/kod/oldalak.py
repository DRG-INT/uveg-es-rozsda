"""Áttekintő lapok a PDF oldalaiból: oldalak.py be.pdf ki_mappa [tól] [ig] [oszlop] [dpi]"""

import sys

import pymupdf
from PIL import Image

d = pymupdf.open(sys.argv[1])
tol, ig, osz, dpi = (int(x) for x in [*sys.argv[3:7], *("1", str(len(d)), "8", "44")[len(sys.argv[3:7]) :]])
sor = 4 if osz >= 6 else 2
ig = min(ig, len(d))
for k in range(tol - 1, ig, osz * sor):
    L = []
    for i in range(k, min(k + osz * sor, ig)):
        p = d[i].get_pixmap(dpi=dpi)
        L.append(Image.frombytes("RGB", (p.width, p.height), p.samples))
    w, h = L[0].size
    K = Image.new("RGB", ((w + 4) * osz, (h + 4) * sor), "#777")
    for i, m in enumerate(L):
        K.paste(m, ((i % osz) * (w + 4), (i // osz) * (h + 4)))
    K.save(f"{sys.argv[2]}/o{k + 1:03d}.jpg", quality=80)
