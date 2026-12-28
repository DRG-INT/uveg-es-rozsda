"""A renderek fénykorrekciója: az eredeti marad, a javított a kesz/ mappába kerül.
A borítókép és a hátlap egyetlen körkép két fele, ezért a két fél azonos, rögzített korrekciót kap."""

import glob
import os

import numpy as np
from PIL import Image

D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../03_KEPEK_RENDEREK")
ROGZITETT = {"boritokep": 0.88, "hatkep": 0.88, "cimkep": 0.92}


def main():
    os.makedirs(D + "/kesz", exist_ok=True)
    for f in sorted(glob.glob(D + "/*.jpg")):
        n = os.path.basename(f)
        if n[:-4] not in ROGZITETT:  # ablakképek és próbarenderek
            continue
        a = (np.asarray(Image.open(f).convert("RGB"), float) / 255) ** ROGZITETT[n[:-4]]
        # enyhe S-görbe, hogy a kiemelés ne mossa ki az árnyékokat
        a = a + 0.10 * (a - 0.5) * (1 - (2 * a - 1) ** 2)
        Image.fromarray((np.clip(a, 0, 1) * 255).round().astype("uint8")).save(f"{D}/kesz/{n}", quality=92)
        print(n)


if __name__ == "__main__":
    main()
