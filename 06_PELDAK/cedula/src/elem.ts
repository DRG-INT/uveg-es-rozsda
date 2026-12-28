/** Elem azonosító és típus szerint; ha hiányzik, az programhiba. */
export function elem<T extends HTMLElement>(
  id: string,
  tipus: new () => T,
): T {
  const e = document.getElementById(id);
  if (!(e instanceof tipus)) throw new Error(`nincs ilyen elem: ${id}`);
  return e;
}
