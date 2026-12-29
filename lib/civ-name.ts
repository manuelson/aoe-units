type Translator = { (key: string): string; has(key: string): boolean };

/**
 * Display name of a civilization. The database id doubles as the English name, so only
 * the other locales carry a `civName` block. A civ added later shows its id until it is
 * translated.
 */
export function civName(t: Translator, civ: string) {
  const key = `civName.${civ}`;
  return t.has(key) ? t(key) : civ;
}

/** Civs with their display names, in the order the reader expects: by name, not by id. */
export function civOptions(t: Translator, civs: string[]) {
  return civs
    .map((id) => ({ id, name: civName(t, id) }))
    .sort((a, b) => a.name.localeCompare(b.name, "es"));
}
