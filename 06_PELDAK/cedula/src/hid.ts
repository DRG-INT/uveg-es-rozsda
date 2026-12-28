/** Az egyetlen fájl, amely a maggal beszél. A többi ezt használja. */
import { Channel, invoke } from "@tauri-apps/api/core";
import { openUrl } from "@tauri-apps/plugin-opener";

// #resz tipusok
export interface Cedula {
  id: number;
  cim: string;
  szoveg: string;
  cimkek: string[];
  modositva: number;
}

export interface Vazlat {
  cim: string;
  szoveg: string;
}

export interface Hiba {
  kod: "ervenytelen" | "nincs-ilyen" | "belso";
  uzenet: string;
}

export type Haladas =
  | { fajta: "indul"; osszes: number }
  | { fajta: "halad"; kesz: number }
  | { fajta: "vege"; bekerult: number; kimaradt: number };
// #vege

export interface Beallitas {
  tema: "rendszer" | "vilagos" | "sotet";
  torlesElottKerdez: boolean;
  talcanMarad: boolean;
}

export interface Szamlalas {
  szo: number;
  jel: number;
  mondat: number;
}

// #resz hivasok
export const lista = (keresett: string) =>
  invoke<Cedula[]>("cedula_lista", { keresett });

export const letrehoz = (vazlat: Vazlat) =>
  invoke<Cedula>("cedula_letrehoz", { vazlat });

export const modosit = (id: number, vazlat: Vazlat) =>
  invoke<Cedula>("cedula_modosit", { id, vazlat });

export const torol = (id: number) =>
  invoke<boolean>("cedula_torol", { id });
// #vege

export const szoszam = (szoveg: string) =>
  invoke<Szamlalas>("cedula_szoszam", { szoveg });

export const varakozo = () => invoke<Vazlat | null>("cedula_varakozo");

export const beallitasOlvas = () => invoke<Beallitas>("beallitas_olvas");

export const beallitasIr = (uj: Beallitas) =>
  invoke<null>("beallitas_ir", { uj });

/** A rendszer böngészőjében nyílik. A hatókör csak `https` címet enged. */
export const megnyit = (cim: string) => openUrl(cim);

// #resz behoz
export function behoz(jelez: (h: Haladas) => void): Promise<null> {
  const haladas = new Channel<Haladas>(jelez);
  return invoke<null>("cedula_behoz", { haladas });
}
// #vege

// #resz hiba
/** Az `invoke` bármivel elutasíthat: a mag hibájával vagy szöveggel. */
export function hibaUzenet(h: unknown): string {
  if (typeof h === "object" && h !== null && "uzenet" in h) {
    return String(h.uzenet);
  }
  return typeof h === "string" ? h : "Ismeretlen hiba.";
}
// #vege
