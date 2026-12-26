/**
 * Catalog types and constants, free of data access. Client components import from here:
 * a value imported from lib/queries.ts would drag the Supabase client, its URL and its
 * key into the browser bundle.
 */

export type UnitClass =
  | "Infantry"
  | "Archer"
  | "Cavalry"
  | "CavalryArcher"
  | "Siege"
  | "Naval"
  | "Monk"
  | "Other";

/**
 * Fixed display order for classes. Counter lists group by it so the same page reads in
 * the same order in every locale: sorting by translated name alone put Huskarl in one
 * place in English and Huscarle in another in Spanish.
 */
export const CLASS_ORDER: readonly UnitClass[] = [
  "Infantry",
  "Archer",
  "Cavalry",
  "CavalryArcher",
  "Siege",
  "Naval",
  "Monk",
  "Other",
];

export type Stats = {
  hp: number | null;
  attack: number | null;
  meleeArmor: number | null;
  pierceArmor: number | null;
  range: number | null;
  speed: number | null;
  cost: Partial<Record<"Food" | "Wood" | "Gold" | "Stone", number>>;
};

/** One entry per unit line. `name` is the base unit's name in the requested locale. */
export type LineSummary = {
  id: string;
  name: string;
  civ: string | null;
  unitClass: UnitClass;
  isUnique: boolean;
  /** Every tier in the line, lowest first: Knight, Cavalier, Paladin, Savar. */
  units: { id: string; name: string }[];
  counterCount: number;
};

/** A line on a counter list, plus the note for that specific matchup (most have none). */
export type CounterEntry = LineSummary & { reason: string | null };

export type LineDetail = LineSummary & {
  stats: Stats | null;
  /** Lines that beat this one. */
  counteredBy: CounterEntry[];
  /** Lines this one beats. The inverse edge, which the old static data never exposed. */
  strongAgainst: CounterEntry[];
};

export type StatMaxima = Record<
  "hp" | "attack" | "meleeArmor" | "pierceArmor" | "range" | "speed",
  number
>;
