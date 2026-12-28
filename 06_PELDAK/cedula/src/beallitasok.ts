import { elem } from "./elem";
import * as hid from "./hid";
import { szinez } from "./tema";

const urlap = elem("beallitas", HTMLFormElement);
const tema = elem("tema", HTMLSelectElement);
const kerdez = elem("kerdez", HTMLInputElement);
const talca = elem("talca", HTMLInputElement);
const allapot = elem("allapot", HTMLOutputElement);

urlap.addEventListener("change", () => {
  const uj: hid.Beallitas = {
    tema: tema.value as hid.Beallitas["tema"],
    torlesElottKerdez: kerdez.checked,
    talcanMarad: talca.checked,
  };
  szinez(uj);
  hid.beallitasIr(uj).then(
    () => (allapot.textContent = "Elmentve."),
    (h: unknown) => (allapot.textContent = hid.hibaUzenet(h)),
  );
});

const b = await hid.beallitasOlvas();
tema.value = b.tema;
kerdez.checked = b.torlesElottKerdez;
talca.checked = b.talcanMarad;
szinez(b);
