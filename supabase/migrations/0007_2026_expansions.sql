-- The two 2026 expansions (The Last Chieftains, The Viking Sagas), the naval lines the
-- game gained in 2026, and the civ links the original seed never had.
--
-- Stats, costs and data_id come from SiegeEngineers/aoe2techtree, which is extracted from
-- the game files (game update 188329). Safe to re-run. Counters live in 0008.

begin;

-- ---------------------------------------------------------------------------- civs
insert into civilization (id, name) values
('Danes', 'Danes'),
('Mapuche', 'Mapuche'),
('Muisca', 'Muisca'),
('Saxons', 'Saxons'),
('Tupi', 'Tupi'),
('Varangians', 'Varangians')
on conflict (id) do nothing;

-- Split into Hindustanis, Dravidians, Bengalis and Gurjaras in 2022. Nothing references it;
-- if something ever does, the foreign key makes this fail instead of losing data.
delete from civilization where id = 'Indians';

-- --------------------------------------------------------------------------- lines
-- A line shared by several civs keeps civ_id null, like BattleElephant.
insert into unit_line (id, civ_id, is_unique, unit_class, sort_order) values
('Kona', 'Mapuche', true, 'Cavalry', 111),
('BolasRider', 'Mapuche', true, 'CavalryArcher', 112),
('GuechaWarrior', 'Muisca', true, 'Archer', 113),
('TempleGuard', 'Muisca', true, 'Infantry', 114),
('BlackwoodArcher', 'Tupi', true, 'Archer', 115),
('IbirapemaWarrior', 'Tupi', true, 'Infantry', 116),
('Jomsviking', 'Danes', true, 'Infantry', 117),
('HearthTroop', 'Saxons', true, 'Infantry', 118),
('Jarl', 'Varangians', true, 'Cavalry', 119),
('ChampiWarrior', null, false, 'Infantry', 120),
('VarangianGuard', null, false, 'Infantry', 121),
('MountedCrossbowman', null, false, 'CavalryArcher', 122),
('Hulk', null, false, 'Naval', 123),
('CatapultGalleon', null, false, 'Naval', 124)
on conflict (id) do nothing;

insert into unit (id, line_id, tier, data_id, stats) values
('Kona', 'Kona', 0, 2566, '{"hp":125,"attack":9,"meleeArmor":0,"pierceArmor":3,"range":0,"speed":1.55,"cost":{"Food":65,"Gold":40}}'::jsonb),
('EliteKona', 'Kona', 1, 2568, '{"hp":145,"attack":11,"meleeArmor":0,"pierceArmor":5,"range":0,"speed":1.55,"cost":{"Food":65,"Gold":40}}'::jsonb),
('BolasRider', 'BolasRider', 0, 2569, '{"hp":55,"attack":5,"meleeArmor":0,"pierceArmor":1,"range":4,"speed":1.45,"cost":{"Gold":55,"Wood":50}}'::jsonb),
('EliteBolasRider', 'BolasRider', 1, 2571, '{"hp":65,"attack":6,"meleeArmor":0,"pierceArmor":2,"range":5,"speed":1.5,"cost":{"Gold":55,"Wood":50}}'::jsonb),
('GuechaWarrior', 'GuechaWarrior', 0, 2562, '{"hp":55,"attack":6,"meleeArmor":0,"pierceArmor":3,"range":3,"speed":1.15,"cost":{"Gold":60,"Wood":50}}'::jsonb),
('EliteGuechaWarrior', 'GuechaWarrior', 1, 2564, '{"hp":60,"attack":8,"meleeArmor":0,"pierceArmor":5,"range":4,"speed":1.15,"cost":{"Gold":60,"Wood":50}}'::jsonb),
('TempleGuard', 'TempleGuard', 0, 2586, '{"hp":100,"attack":11,"meleeArmor":1,"pierceArmor":1,"range":0,"speed":0.95,"cost":{"Food":70,"Gold":45}}'::jsonb),
('EliteTempleGuard', 'TempleGuard', 1, 2587, '{"hp":115,"attack":14,"meleeArmor":2,"pierceArmor":2,"range":0,"speed":0.95,"cost":{"Food":70,"Gold":45}}'::jsonb),
('BlackwoodArcher', 'BlackwoodArcher', 0, 2579, '{"hp":20,"attack":4,"meleeArmor":0,"pierceArmor":0,"range":5,"speed":1.1,"cost":{"Gold":45,"Wood":40}}'::jsonb),
('EliteBlackwoodArcher', 'BlackwoodArcher', 1, 2581, '{"hp":25,"attack":4,"meleeArmor":0,"pierceArmor":0,"range":5,"speed":1.1,"cost":{"Gold":45,"Wood":40}}'::jsonb),
('IbirapemaWarrior', 'IbirapemaWarrior', 0, 2582, '{"hp":80,"attack":8,"meleeArmor":2,"pierceArmor":1,"range":0,"speed":1,"cost":{"Food":30,"Gold":60}}'::jsonb),
('EliteIbirapemaWarrior', 'IbirapemaWarrior', 1, 2584, '{"hp":90,"attack":11,"meleeArmor":2,"pierceArmor":1,"range":0,"speed":1,"cost":{"Food":30,"Gold":60}}'::jsonb),
('Jomsviking', 'Jomsviking', 0, 2711, '{"hp":70,"attack":8,"meleeArmor":2,"pierceArmor":2,"range":0,"speed":0.96,"cost":{"Food":65,"Gold":15}}'::jsonb),
('EliteJomsviking', 'Jomsviking', 1, 2712, '{"hp":75,"attack":9,"meleeArmor":2,"pierceArmor":2,"range":0,"speed":0.96,"cost":{"Food":65,"Gold":15}}'::jsonb),
('HearthTroop', 'HearthTroop', 0, 2705, '{"hp":75,"attack":9,"meleeArmor":1,"pierceArmor":4,"range":0,"speed":0.9,"cost":{"Gold":35,"Wood":80}}'::jsonb),
('EliteHearthTroop', 'HearthTroop', 1, 2706, '{"hp":85,"attack":12,"meleeArmor":1,"pierceArmor":4,"range":0,"speed":0.9,"cost":{"Gold":35,"Wood":80}}'::jsonb),
('Jarl', 'Jarl', 0, 2708, '{"hp":65,"attack":9,"meleeArmor":2,"pierceArmor":1,"range":4,"speed":1.35,"cost":{"Food":75,"Gold":55}}'::jsonb),
('EliteJarl', 'Jarl', 1, 2709, '{"hp":75,"attack":10,"meleeArmor":2,"pierceArmor":1,"range":5,"speed":1.35,"cost":{"Food":75,"Gold":55}}'::jsonb),
('ChampiScout', 'ChampiWarrior', 0, 2550, '{"hp":35,"attack":3,"meleeArmor":0,"pierceArmor":2,"range":0,"speed":1,"cost":{"Food":50,"Gold":25}}'::jsonb),
('ChampiRunner', 'ChampiWarrior', 1, 2588, '{"hp":40,"attack":5,"meleeArmor":0,"pierceArmor":2,"range":0,"speed":1.1,"cost":{"Food":50,"Gold":25}}'::jsonb),
('ChampiWarrior', 'ChampiWarrior', 2, 2552, '{"hp":55,"attack":9,"meleeArmor":0,"pierceArmor":3,"range":0,"speed":1.1,"cost":{"Food":50,"Gold":25}}'::jsonb),
('EliteChampiWarrior', 'ChampiWarrior', 3, 2554, '{"hp":65,"attack":11,"meleeArmor":0,"pierceArmor":4,"range":0,"speed":1.1,"cost":{"Food":50,"Gold":25}}'::jsonb),
('VarangianGuard', 'VarangianGuard', 0, 2703, '{"hp":70,"attack":13,"meleeArmor":2,"pierceArmor":1,"range":0,"speed":1.05,"cost":{"Food":65,"Gold":45}}'::jsonb),
('EliteVarangianGuard', 'VarangianGuard', 1, 2704, '{"hp":80,"attack":17,"meleeArmor":2,"pierceArmor":2,"range":0,"speed":1.05,"cost":{"Food":65,"Gold":45}}'::jsonb),
('MountedCrossbowman', 'MountedCrossbowman', 0, 2700, '{"hp":45,"attack":7,"meleeArmor":2,"pierceArmor":0,"range":4,"speed":1.25,"cost":{"Gold":65,"Wood":40}}'::jsonb),
('HeavyMountedCrossbowman', 'MountedCrossbowman', 1, 2701, '{"hp":55,"attack":8,"meleeArmor":2,"pierceArmor":0,"range":4,"speed":1.25,"cost":{"Gold":65,"Wood":40}}'::jsonb),
('Hulk', 'Hulk', 0, 2626, '{"hp":85,"attack":4,"meleeArmor":3,"pierceArmor":1,"range":1,"speed":1.42,"cost":{"Gold":35,"Wood":75}}'::jsonb),
('WarHulk', 'Hulk', 1, 2627, '{"hp":110,"attack":4,"meleeArmor":4,"pierceArmor":1,"range":1,"speed":1.42,"cost":{"Gold":35,"Wood":75}}'::jsonb),
('Carrack', 'Hulk', 2, 2628, '{"hp":135,"attack":4,"meleeArmor":6,"pierceArmor":1,"range":1,"speed":1.52,"cost":{"Gold":35,"Wood":75}}'::jsonb),
('CatapultGalleon', 'CatapultGalleon', 0, 2633, '{"hp":140,"attack":30,"meleeArmor":0,"pierceArmor":6,"range":12,"speed":1,"cost":{"Gold":100,"Wood":225}}'::jsonb)
on conflict (id) do nothing;

insert into unit_name (unit_id, locale, name) values
('Kona', 'en', 'Kona'),
('Kona', 'es', 'Kona'),
('EliteKona', 'en', 'Elite Kona'),
('EliteKona', 'es', 'Kona de élite'),
('BolasRider', 'en', 'Bolas Rider'),
('BolasRider', 'es', 'Jinete con boleadoras'),
('EliteBolasRider', 'en', 'Elite Bolas Rider'),
('EliteBolasRider', 'es', 'Jinete con boleadoras de élite'),
('GuechaWarrior', 'en', 'Guecha Warrior'),
('GuechaWarrior', 'es', 'Guerrero guecha'),
('EliteGuechaWarrior', 'en', 'Elite Guecha Warrior'),
('EliteGuechaWarrior', 'es', 'Guerrero guecha de élite'),
('TempleGuard', 'en', 'Temple Guard'),
('TempleGuard', 'es', 'Guardia del templo'),
('EliteTempleGuard', 'en', 'Elite Temple Guard'),
('EliteTempleGuard', 'es', 'Guardia del templo de élite'),
('BlackwoodArcher', 'en', 'Blackwood Archer'),
('BlackwoodArcher', 'es', 'Arquero de los bosques'),
('EliteBlackwoodArcher', 'en', 'Elite Blackwood Archer'),
('EliteBlackwoodArcher', 'es', 'Arquero de los bosques de élite'),
('IbirapemaWarrior', 'en', 'Ibirapema Warrior'),
('IbirapemaWarrior', 'es', 'Guerrero ibirapema'),
('EliteIbirapemaWarrior', 'en', 'Elite Ibirapema Warrior'),
('EliteIbirapemaWarrior', 'es', 'Guerrero ibirapema de élite'),
('Jomsviking', 'en', 'Jomsviking'),
('Jomsviking', 'es', 'Vikingo de Jomsborg'),
('EliteJomsviking', 'en', 'Elite Jomsviking'),
('EliteJomsviking', 'es', 'Vikingo de Jomsborg de élite'),
('HearthTroop', 'en', 'Hearth Troop'),
('HearthTroop', 'es', 'Tropas del hogar'),
('EliteHearthTroop', 'en', 'Elite Hearth Troop'),
('EliteHearthTroop', 'es', 'Tropas del hogar de élite'),
('Jarl', 'en', 'Jarl'),
('Jarl', 'es', 'Jarl'),
('EliteJarl', 'en', 'Elite Jarl'),
('EliteJarl', 'es', 'Jarl de élite'),
('ChampiScout', 'en', 'Champi Scout'),
('ChampiScout', 'es', 'Explorador champi'),
('ChampiRunner', 'en', 'Champi Runner'),
('ChampiRunner', 'es', 'Corredor champi'),
('ChampiWarrior', 'en', 'Champi Warrior'),
('ChampiWarrior', 'es', 'Guerrero champi'),
('EliteChampiWarrior', 'en', 'Elite Champi Warrior'),
('EliteChampiWarrior', 'es', 'Guerrero champi de élite'),
('VarangianGuard', 'en', 'Varangian Guard'),
('VarangianGuard', 'es', 'Guardia varega'),
('EliteVarangianGuard', 'en', 'Elite Varangian Guard'),
('EliteVarangianGuard', 'es', 'Guardia varega de élite'),
('MountedCrossbowman', 'en', 'Mounted Crossbowman'),
('MountedCrossbowman', 'es', 'Ballestero montado'),
('HeavyMountedCrossbowman', 'en', 'Heavy Mounted Crossbowman'),
('HeavyMountedCrossbowman', 'es', 'Ballestero montado pesado'),
('Hulk', 'en', 'Hulk'),
('Hulk', 'es', 'Urca'),
('WarHulk', 'en', 'War Hulk'),
('WarHulk', 'es', 'Urca de guerra'),
('Carrack', 'en', 'Carrack'),
('Carrack', 'es', 'Carraca'),
('CatapultGalleon', 'en', 'Catapult Galleon'),
('CatapultGalleon', 'es', 'Galeón con catapulta')
on conflict (unit_id, locale) do nothing;

-- ------------------------------------------------------- unique units with no civ set
-- XolotlWarrior stays without one on purpose: no civ trains it by default.
update unit_line l
   set civ_id = v.civ, is_unique = true
  from (values
  ('Centurion', 'Romans'),
  ('ChakramThrower', 'Gurjaras'),
  ('ShrivamshaRider', 'Gurjaras'),
  ('Coustillier', 'Burgundians'),
  ('FlemishMilitia', 'Burgundians'),
  ('Ghulam', 'Hindustanis'),
  ('HussiteWagon', 'Bohemians'),
  ('Obuch', 'Poles'),
  ('Ratha', 'Bengalis'),
  ('Serjeant', 'Sicilians'),
  ('Thirisadai', 'Dravidians'),
  ('UrumiSwordsman', 'Dravidians'),
  ('Condottiero', 'Italians'),
  ('FlamingCamel', 'Tatars'),
  ('Genitour', 'Berbers'),
  ('Missionary', 'Spanish'),
  ('Grenadier', 'Jurchens'),
  ('JianSwordsman', 'Wu'),
  ('MountedTrebuchet', 'Khitans'),
  ('WarChariot', 'Shu'),
  ('XianbeiRaider', 'Wei')
) as v(line, civ)
 where l.id = v.line and l.civ_id is null;

-- --------------------------------------------------------- lines that are now shared
-- Longship: Danes, Saxons, Varangians and Vikings. Slinger: Incas, Mapuche, Muisca, Tupi.
-- The Longboat id does not change: foreign keys, the image and the page URL hang from it.
update unit_line set civ_id = null, is_unique = false where id in ('Longboat', 'Slinger');

update unit_name n set name = v.name
  from (values
  ('Longboat', 'Longship'),
  ('EliteLongboat', 'Elite Longship')
) as v(unit_id, name)
 where n.unit_id = v.unit_id and n.locale = 'en';

-- Both were reworked along with the change of ownership.
update unit u set stats = v.stats
  from (values
  ('Longboat', '{"hp":125,"attack":5,"meleeArmor":0,"pierceArmor":3,"range":6,"speed":1.46,"cost":{"Gold":50,"Wood":100}}'::jsonb),
  ('EliteLongboat', '{"hp":130,"attack":7,"meleeArmor":1,"pierceArmor":6,"range":7,"speed":1.46,"cost":{"Gold":50,"Wood":100}}'::jsonb),
  ('Slinger', '{"hp":35,"attack":4,"meleeArmor":0,"pierceArmor":0,"range":5,"speed":0.96,"cost":{"Food":50,"Wood":25}}'::jsonb)
) as v(id, stats)
 where u.id = v.id;

commit;
