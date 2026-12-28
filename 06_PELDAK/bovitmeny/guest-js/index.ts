import { invoke } from "@tauri-apps/api/core";

export interface Masolat {
  nev: string;
  bajt: number;
}

export const keszit = (fajl: string): Promise<Masolat> =>
  invoke("plugin:mentes|keszit", { fajl });

export const lista = (fajl: string): Promise<Masolat[]> =>
  invoke("plugin:mentes|lista", { fajl });
