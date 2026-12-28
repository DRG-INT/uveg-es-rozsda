"""Ablakkép összerakása: a címsor és a lap külön felvétel, lekerekített sarokkal és árnyékkal."""

import glob
import os

from PIL import Image, ImageDraw, ImageFilter

ITT = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(ITT, "../../03_KEPEK_RENDEREK")
SOR = 64  # a címsor magassága kétszeres felbontásban
for f in sorted(glob.glob(f"{ITT}/kepek/*_keret.png")):
    nev = os.path.basename(f)[:-10]
    keret = Image.open(f).convert("RGB")
    lap = Image.open(f"{ITT}/kepek/{nev}.png").convert("RGB")
    keret.paste(lap.crop((0, 0, keret.width, keret.height - SOR)), (0, SOR))
    w, h = keret.size
    maszk = Image.new("L", (w * 2, h * 2), 0)
    ImageDraw.Draw(maszk).rounded_rectangle((0, 0, w * 2 - 1, h * 2 - 1), 44, fill=255)
    maszk = maszk.resize((w, h), Image.LANCZOS)
    s = 46
    vaszon = Image.new("RGB", (w + 2 * s, h + 2 * s), "#fbfaf6")
    arny = Image.new("L", vaszon.size, 0)
    arny.paste(maszk.point(lambda v: v * 0.34), (s, s + 12))
    vaszon.paste(Image.new("RGB", vaszon.size, "#16232e"), (0, 0), arny.filter(ImageFilter.GaussianBlur(17)))
    vaszon.paste(keret, (s, s), maszk)
    vaszon.save(f"{KI}/ablak_{nev}_all.jpg", quality=93)
    print(nev, vaszon.size)
