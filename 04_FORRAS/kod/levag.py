"""Az SVG-ábrák alsó és felső üres sávjának levágása (3 pontnál nagyobb üres rész esetén)."""

import glob
import os
import re

import numpy as np
import typst

GY = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../.."))
for f in sorted(glob.glob(GY + "/02_ILLUSZTRACIOK/*.svg")):
    with open(f, encoding="utf-8") as h:
        s = h.read()
    x, y, w, hh = (float(q) for q in re.search(r'viewBox="([^"]+)"', s)[1].split())
    png = typst.compile(f'#set page(width: {w}mm, height: {hh}mm, margin: 0mm)\n#image("/02_ILLUSZTRACIOK/{os.path.basename(f)}", width: {w}mm)'.encode(), root=GY, format="png", ppi=72)
    import io

    from PIL import Image

    a = np.asarray(Image.open(io.BytesIO(png)).convert("L"), int)
    sorok = np.where((a.max(1) - a.min(1)) > 25)[0]
    k = hh / a.shape[0]
    fel, le = max(0, sorok[0] * k - 1.2), min(hh, (sorok[-1] + 1) * k + 1.2)
    if hh - (le - fel) > 2.5 and a[0].min() > 235 and a[-1].min() > 235:
        s = re.sub(r'height="[^"]+mm" viewBox="[^"]+"', f'height="{le - fel:.2f}mm" viewBox="{x:g} {y + fel:.2f} {w:g} {le - fel:.2f}"', s, count=1)
        with open(f, "w", encoding="utf-8") as h:
            h.write(s)
        print(os.path.basename(f), f"{hh:.1f} -> {le - fel:.1f} mm")
