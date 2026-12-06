-- City of Dalaran (map 2959): Lyn the Ignored (247032) is summoned, not standing.
-- On live she is the dungeon's hidden boss: a player burns the Tome of Dalaran (275989, spell 1303304 "Ritual burn") in the
-- Summoning Circle (665209) past Atrexis and she appears (ForeverDB.net SpecialQuests "lyn-the-ignored"). The realm had her
-- as a standing spawn by the circle, so the tome did nothing. classic_instance_city_of_dalaran now summons her on the
-- spell's event 105218 (client SpellEffect 1329296) and gives players in the circle the Ritual Circle aura (1303315) that
-- the tome's use needs (client PlayerCondition 159724).
-- Safe to run again.

-- the standing spawn, from 2026_11_05_99_world_forever_restore_forever_quest_data.sql
DELETE FROM `creature_addon` WHERE `guid` = 24703200;
DELETE FROM `spawn_group` WHERE `spawnType` = 0 AND `spawnId` = 24703200;
DELETE FROM `creature` WHERE `guid` = 24703200;

-- Ritual burn's second effect (Activate Object, target "nearby gameobject of entry") needs the object it may pick: the
-- Summoning Circle. Without this row the spell picks any nearby object or fails.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 1303304;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13, 2, 1303304, 0, 0, 31, 0, 5, 665209, 0, '', 0, 0, 0, '', 'Ritual burn: Activate Object targets the City of Dalaran Summoning Circle');
