import { clearMocks, mockIPC } from "@tauri-apps/api/mocks";
import { afterEach, expect, test } from "vitest";
import * as hid from "./hid";

afterEach(clearMocks);

// #resz hivas
test("a lista a várt néven és alakban hív", async () => {
  const hivasok: unknown[] = [];
  mockIPC((parancs, adat) => {
    hivasok.push([parancs, adat]);
    return [];
  });
  expect(await hid.lista("tűző")).toEqual([]);
  expect(hivasok).toEqual([["cedula_lista", { keresett: "tűző" }]]);
});
// #vege

test("a hivatkozás a bővítményen át nyílik", async () => {
  const hivasok: unknown[] = [];
  mockIPC((parancs, adat) => {
    hivasok.push([parancs, adat]);
  });
  await hid.megnyit("https://pelda.hu");
  expect(hivasok).toEqual([
    ["plugin:opener|open_url", { url: "https://pelda.hu" }],
  ]);
});

// #resz hiba
test("a mag hibájából a felhasználónak szóló rész látszik", async () => {
  mockIPC(() => {
    const h: hid.Hiba = { kod: "nincs-ilyen", uzenet: "Nincs 7." };
    // eslint-disable-next-line @typescript-eslint/only-throw-error
    throw h;
  });
  const h: unknown = await hid.torol(7).catch((e: unknown) => e);
  expect(hid.hibaUzenet(h)).toBe("Nincs 7.");
  expect(hid.hibaUzenet("Command x not found")).toBe(
    "Command x not found",
  );
  expect(hid.hibaUzenet(undefined)).toBe("Ismeretlen hiba.");
});
// #vege
