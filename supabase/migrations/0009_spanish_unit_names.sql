-- Spanish unit names the seed had shortened ("Cab O. Teutónica élite") or missing a word,
-- replaced with the game's own, spelled out in full. Safe to re-run.

begin;

update unit_name n set name = v.name
  from (values
  ('ArmoredElephant', 'Elefante acorazado'),
  ('EliteCannonGalleon', 'Galeón artillado de élite'),
  ('EliteLongbowman', 'Arquero con arco largo de élite'),
  ('ElitePlumedArcher', 'Arquero emplumado de élite'),
  ('EliteTeutonicKnight', 'Caballero teutónico de élite'),
  ('EliteThrowingAxeman', 'Lanzador de hachas de élite'),
  ('EliteWarElephant', 'Elefante de guerra de élite'),
  ('HeavyCavalryArcher', 'Arquero de caballería pesada'),
  ('HeavyDemolitionShip', 'Buque de demolición pesado'),
  ('LongSwordsman', 'Soldado con espada larga'),
  ('ScoutCavalry', 'Caballería de exploración'),
  ('TeutonicKnight', 'Caballero teutónico'),
  ('TransportShip', 'Barco de transporte'),
  ('TwoHandedSwordsman', 'Espadachín de mandoble')
) as v(unit_id, name)
 where n.unit_id = v.unit_id and n.locale = 'es';

commit;
