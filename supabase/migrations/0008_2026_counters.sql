-- First pass at counters for the lines added in 0007. Needs a player's eye.
--
-- Basis: the "Strong vs. / Weak vs." line of each unit's in-game help text, mapped onto the
-- base lines of this catalog ("Mounted Units" -> Knight, ScoutCavalry...). Which concrete
-- line stands for each group is a judgement call. (line_id, counter_line_id) reads as
-- "counter_line_id beats line_id".

begin;

insert into counter (line_id, counter_line_id, source) values
('Kona', 'Spearman', 'seed'),
('Kona', 'CamelRider', 'seed'),
('Kona', 'Monk', 'seed'),
('Militia', 'Kona', 'seed'),
('Archer', 'Kona', 'seed'),
('Skirmisher', 'Kona', 'seed'),
('BolasRider', 'Archer', 'seed'),
('BolasRider', 'Skirmisher', 'seed'),
('Knight', 'BolasRider', 'seed'),
('ScoutCavalry', 'BolasRider', 'seed'),
('CavalryArcher', 'BolasRider', 'seed'),
('GuechaWarrior', 'Militia', 'seed'),
('GuechaWarrior', 'Knight', 'seed'),
('GuechaWarrior', 'ScoutCavalry', 'seed'),
('Archer', 'GuechaWarrior', 'seed'),
('CavalryArcher', 'GuechaWarrior', 'seed'),
('HandCannoneer', 'GuechaWarrior', 'seed'),
('TempleGuard', 'Militia', 'seed'),
('Knight', 'TempleGuard', 'seed'),
('ScoutCavalry', 'TempleGuard', 'seed'),
('CamelRider', 'TempleGuard', 'seed'),
('BlackwoodArcher', 'Knight', 'seed'),
('BlackwoodArcher', 'ScoutCavalry', 'seed'),
('BlackwoodArcher', 'EagleScout', 'seed'),
('BlackwoodArcher', 'Skirmisher', 'seed'),
('Spearman', 'BlackwoodArcher', 'seed'),
('IbirapemaWarrior', 'Archer', 'seed'),
('IbirapemaWarrior', 'Longbowman', 'seed'),
('Militia', 'IbirapemaWarrior', 'seed'),
('Spearman', 'IbirapemaWarrior', 'seed'),
('EagleScout', 'IbirapemaWarrior', 'seed'),
('Jomsviking', 'Archer', 'seed'),
('Jomsviking', 'CavalryArcher', 'seed'),
('Jomsviking', 'HandCannoneer', 'seed'),
('Knight', 'Jomsviking', 'seed'),
('ScoutCavalry', 'Jomsviking', 'seed'),
('CamelRider', 'Jomsviking', 'seed'),
('HearthTroop', 'Knight', 'seed'),
('HearthTroop', 'ScoutCavalry', 'seed'),
('Archer', 'HearthTroop', 'seed'),
('Skirmisher', 'HearthTroop', 'seed'),
('CavalryArcher', 'HearthTroop', 'seed'),
('Jarl', 'CamelRider', 'seed'),
('Jarl', 'Monk', 'seed'),
('Militia', 'Jarl', 'seed'),
('Spearman', 'Jarl', 'seed'),
('EagleScout', 'Jarl', 'seed'),
('ChampiWarrior', 'Knight', 'seed'),
('ChampiWarrior', 'ScoutCavalry', 'seed'),
('Archer', 'ChampiWarrior', 'seed'),
('Skirmisher', 'ChampiWarrior', 'seed'),
('Mangonel', 'ChampiWarrior', 'seed'),
('Scorpion', 'ChampiWarrior', 'seed'),
('VarangianGuard', 'Militia', 'seed'),
('Knight', 'VarangianGuard', 'seed'),
('ScoutCavalry', 'VarangianGuard', 'seed'),
('MountedCrossbowman', 'Skirmisher', 'seed'),
('MountedCrossbowman', 'Scorpion', 'seed'),
('MountedCrossbowman', 'Knight', 'seed'),
('MountedCrossbowman', 'ScoutCavalry', 'seed'),
('Spearman', 'MountedCrossbowman', 'seed'),
('Militia', 'MountedCrossbowman', 'seed'),
('TeutonicKnight', 'MountedCrossbowman', 'seed'),
('Hulk', 'Galley', 'seed'),
('FireGalley', 'Hulk', 'seed'),
('CatapultGalleon', 'FireGalley', 'seed'),
('CatapultGalleon', 'Hulk', 'seed'),
('CatapultGalleon', 'DemolitionRaft', 'seed'),
('Longboat', 'Galley', 'seed')
on conflict (line_id, counter_line_id) do nothing;

-- The reworked Longship beats Fire Galleys and loses to the Galley line. The seed had the
-- Galley edge the other way round, and the Fire Galley one in both directions.
delete from counter
 where (line_id, counter_line_id) in (('Longboat', 'FireGalley'), ('Galley', 'Longboat'));

commit;
