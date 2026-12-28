"""Kontaktlap képekből: iv.py ki.jpg oszlop szélesség kép..."""

import os
import sys

from PIL import Image, ImageDraw

ki, o, w = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
L = sys.argv[4:]
T = []
for f in L:
    i = Image.open(f).convert("RGB")
    i.thumbnail((w, w))
    T.append((i, os.path.basename(f)))
h = max(i.height for i, _ in T) + 16
im = Image.new("RGB", (o * (w + 6), ((len(T) - 1) // o + 1) * h), "white")
d = ImageDraw.Draw(im)
for n, (i, t) in enumerate(T):
    x, y = n % o * (w + 6), n // o * h
    im.paste(i, (x, y + 14))
    d.text((x, y), t[:40], fill="red")
im.save(ki, quality=88)
