"""Áttekintő lap az SVG-ábrákból: lapok.py ki.png név…"""

import os
import sys

import typst

R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../.."))
t = (
    "#set page(width: 270mm, height: auto, margin: 4mm, fill: white)\n#grid(columns: 2, gutter: 6mm, "
    + ", ".join(f'[#text(6pt)[{n}] #image("/02_ILLUSZTRACIOK/{n}.svg", width: 126mm)]' for n in sys.argv[2:])
    + ")"
)
typst.compile(t.encode(), output=sys.argv[1], root=R, ppi=150)
