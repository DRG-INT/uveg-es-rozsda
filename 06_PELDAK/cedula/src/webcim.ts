// #resz webcimek
/** A szövegben álló `https` címek, sorrendben, ismétlés nélkül. */
export function webcimek(szoveg: string): string[] {
  const L = szoveg.match(/https:\/\/[^\s<>"]*[^\s<>".,;:!?)]/g);
  return [...new Set(L ?? [])];
}
// #vege
