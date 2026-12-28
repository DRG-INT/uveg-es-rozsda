import { listen } from "@tauri-apps/api/event";
import { elem } from "./elem";
import * as hid from "./hid";
import { kartya } from "./kartya";
import { szinez } from "./tema";
import { webcimek } from "./webcim";

const keres = elem("keres", HTMLInputElement);
const lista = elem("lista", HTMLUListElement);
const lap = elem("lap", HTMLFormElement);
const cim = elem("cim", HTMLInputElement);
const szoveg = elem("szoveg", HTMLTextAreaElement);
const cimkek = elem("cimkek", HTMLParagraphElement);
const hivatkozasok = elem("hivatkozasok", HTMLParagraphElement);
const torolGomb = elem("torol", HTMLButtonElement);
const allapot = elem("allapot", HTMLOutputElement);

let nyitott: number | null = null;

function mutat(c: hid.Vazlat & { id?: number; cimkek?: string[] }) {
  nyitott = c.id ?? null;
  cim.value = c.cim;
  szoveg.value = c.szoveg;
  cimkek.textContent = (c.cimkek ?? []).map((x) => `#${x}`).join(" ");
  torolGomb.disabled = nyitott === null;
  hivatkozik();
  void frissit();
}

// #resz frissit
let sorszam = 0;

/** Gépelés közben több kérés is úton lehet: csak az utolsó számít. */
async function frissit(): Promise<void> {
  const enyem = ++sorszam;
  const L = await hid.lista(keres.value);
  if (enyem !== sorszam) return;
  lista.replaceChildren(
    ...L.map((c) => kartya(c, c.id === nyitott, mutat)),
  );
}
// #vege

// #resz probal
/** Minden gomb ezen át hív: a hiba mindig a felhasználó elé kerül. */
async function probal(munka: () => Promise<string>): Promise<void> {
  try {
    allapot.textContent = await munka();
  } catch (h) {
    allapot.textContent = hid.hibaUzenet(h);
  }
}
// #vege

// #resz hivatkozik
/** Gomb minden címhez. A teljes cím látszik, hogy ne érjen meglepetés. */
function hivatkozik() {
  hivatkozasok.replaceChildren(
    ...webcimek(szoveg.value).map((x) => {
      const gomb = document.createElement("button");
      gomb.type = "button";
      gomb.textContent = x;
      gomb.addEventListener("click", () => {
        void probal(async () => {
          await hid.megnyit(x);
          return "";
        });
      });
      return gomb;
    }),
  );
}
// #vege

const uj = () => {
  mutat({ cim: "", szoveg: "" });
  cim.focus();
};

const behoz = () =>
  probal(async () => {
    let vege = "";
    await hid.behoz((h) => {
      if (h.fajta === "halad") {
        allapot.textContent = `${String(h.kesz)} cédula…`;
      }
      if (h.fajta === "vege") {
        vege = `${String(h.bekerult)} bekerült, ${String(h.kimaradt)} kimaradt.`;
      }
    });
    return vege;
  });

// #resz ment
lap.addEventListener("submit", (e) => {
  e.preventDefault();
  void probal(async () => {
    const vazlat = { cim: cim.value, szoveg: szoveg.value };
    const c =
      nyitott === null
        ? await hid.letrehoz(vazlat)
        : await hid.modosit(nyitott, vazlat);
    mutat(c);
    return "Elmentve.";
  });
});
// #vege

elem("uj", HTMLButtonElement).addEventListener("click", uj);
torolGomb.addEventListener("click", () => {
  const id = nyitott;
  if (id === null) return;
  void probal(async () => {
    if (!(await hid.torol(id))) return "Megmaradt.";
    uj();
    return "Törölve.";
  });
});
elem("szamol", HTMLButtonElement).addEventListener("click", () => {
  void probal(async () => {
    const n = await hid.szoszam(szoveg.value);
    return `${String(n.szo)} szó, ${String(n.jel)} jel`;
  });
});
keres.addEventListener("input", () => void frissit());
szoveg.addEventListener("input", hivatkozik);

async function atvesz(): Promise<void> {
  const v = await hid.varakozo();
  if (v) mutat(v);
}

// #resz indul
/** Előbb a figyelők, aztán az első lekérés: így semmi nem vész el. */
async function indul(): Promise<void> {
  await listen("cedula-valtozott", () => void frissit());
  await listen<hid.Beallitas>("beallitas-valtozott", (e) => {
    szinez(e.payload);
  });
  await listen<string>("menu", (e) => {
    if (e.payload === "uj") uj();
    if (e.payload === "behoz") void behoz();
    if (e.payload === "varakozo") void atvesz();
  });
  szinez(await hid.beallitasOlvas());
  await frissit();
  await atvesz();
}
// #vege

void probal(async () => {
  await indul();
  return "";
});
