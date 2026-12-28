import { expect, test } from "vitest";
import { webcimek } from "./webcim";

test("a mondatvégi írásjel nem része a címnek", () => {
  const szoveg =
    "Itt van (https://pelda.hu/a?b=1), és itt: https://tauri.app. " +
    "Ez nem jó: http://pelda.hu, javascript:alert(1). " +
    "Még egyszer https://tauri.app!";
  expect(webcimek(szoveg)).toEqual([
    "https://pelda.hu/a?b=1",
    "https://tauri.app",
  ]);
  expect(webcimek("nincs benne semmi")).toEqual([]);
});
