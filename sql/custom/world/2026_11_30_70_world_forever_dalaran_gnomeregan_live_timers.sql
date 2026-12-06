-- WoW Forever: City of Dalaran and Gnomeregan boss timers as live has them. From Karrz's captures of 29 Nov (client 1.60.1.71139:
-- City of Dalaran two runs, Gnomeregan one). The Dalaran bosses are scripted (classic_instance_city_of_dalaran.cpp); this file
-- has the live adds' levels and the SmartAI of the Mana Phantom, Electrocutioner 6000 and Crowd Pummeler 9-60. Gnomeregan is
-- one sample each, so only the first cast is set to what was seen and the repeats stay as they were.
-- Safe to run again.

-- Atrexis's Raise Dead summons Skeletons (269133) and the Arcanic Enigma's Summon Manaling summons Arcane Manalings (269467)
-- on live; the script summons these now. Levels INFERRED: those of the adds the script used before (Risen Terror 255065,
-- Arcane Manaling 246890, 27-28).
DELETE FROM `creature_classic_level` WHERE `entry` IN (269133, 269467);
INSERT INTO `creature_classic_level` (`entry`, `level_min`, `level_max`) VALUES
(269133, 27, 28),
(269467, 27, 28);

UPDATE `smart_scripts` SET `event_param1`=3000,`event_param2`=4000,`comment`='Mana Phantom - IC - Cast Mana Burn (live 11-29: 3.2-3.9 s, then every 18.2-18.7 s)' WHERE `source_type`=0 AND `entryorguid`=269475 AND `id`=0;

UPDATE `smart_scripts` SET `event_type`=0,`event_param1`=11000,`event_param2`=12000,`event_param3`=14500,`event_param4`=27400,`comment`='Electrocutioner 6000 - Megavolt (live 11-29: first at 11.0 s)' WHERE `source_type`=0 AND `entryorguid`=6235 AND `id`=1;
UPDATE `smart_scripts` SET `action_param1`=11084,`event_param1`=14000,`event_param2`=15000,`comment`='Electrocutioner 6000 - Shock 11084 (live 11-29: first at 14.6 s)' WHERE `source_type`=0 AND `entryorguid`=6235 AND `id`=2;
UPDATE `smart_scripts` SET `event_param1`=18000,`event_param2`=19000,`comment`='Electrocutioner 6000 - Chain Bolt (live 11-29: first at 18.3 s)' WHERE `source_type`=0 AND `entryorguid`=6235 AND `id`=3;

UPDATE `smart_scripts` SET `event_param1`=10000,`event_param2`=11000,`comment`='Crowd Pummeler 9-60 - Trample (live 11-29: first at 10.8 s)' WHERE `source_type`=0 AND `entryorguid`=6229 AND `id`=1;
UPDATE `smart_scripts` SET `event_param1`=7000,`event_param2`=8000,`event_param3`=9000,`event_param4`=11500,`comment`='Crowd Pummeler 9-60 - Arcing Smash (live 11-29: 7.3 s, then every 9.1-11.3 s)' WHERE `source_type`=0 AND `entryorguid`=6229 AND `id`=2;
