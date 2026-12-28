import type { Cedula } from "./hid";

const datum = new Intl.DateTimeFormat("hu", { dateStyle: "medium" });

// #resz kartya
/** Egy listaelem. Minden szöveg `textContent`: a cédula nem HTML. */
export function kartya(
  c: Cedula,
  kivalasztva: boolean,
  valaszt: (c: Cedula) => void,
): HTMLLIElement {
  const gomb = document.createElement("button");
  gomb.type = "button";
  gomb.ariaCurrent = kivalasztva ? "true" : null;
  const cim = document.createElement("strong");
  cim.textContent = c.cim;
  const ala = document.createElement("small");
  const cimkek = c.cimkek.map((x) => `#${x}`).join(" ");
  ala.textContent = `${datum.format(c.modositva)}  ${cimkek}`;
  gomb.append(cim, ala);
  gomb.addEventListener("click", () => {
    valaszt(c);
  });
  const sor = document.createElement("li");
  sor.append(gomb);
  return sor;
}
// #vege
