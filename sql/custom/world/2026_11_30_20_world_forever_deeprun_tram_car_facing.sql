-- Deeprun Tram (BUGS-ALL rows 438/458), follow-up to 2026_11_29_04/05. Those moved Subway car 176081 into the Ironforge-end train
-- and 176084 into the Stormwind-end train but kept each car's old rotation, so both faced against the train they now run with.
-- temka0417 (Discord, 2026-11-30, his tram 1.sql) set each to its train's facing: the Ironforge-end cars 176080/176081/176085
-- rotation2 -0.707107, the Stormwind-end cars 176082/176083/176084 +0.707107. With thanks to temka0417. The car spots stay as
-- 2026_11_29_04/05 put them (19.8 yards apart, from the client's TransportAnimation paths). Safe to run again.
UPDATE `gameobject` SET `rotation2`=-0.707107, `rotation3`=0.707107 WHERE `guid`=30018803 AND `id`=176081 AND `map`=369;
UPDATE `gameobject` SET `rotation2`=0.707107, `rotation3`=0.707107 WHERE `guid`=30018806 AND `id`=176084 AND `map`=369;
