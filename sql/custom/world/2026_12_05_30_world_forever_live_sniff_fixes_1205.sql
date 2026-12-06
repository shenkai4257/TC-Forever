-- WoW Forever live realm: fixes from Karrz's live capture of 4 December 2026 23:10 (client 1.60.1.71139, enUS, Undead rogue:
-- Undercity, the Barrens, Silithus, Scholomance). Only what live showed and our world lacks or has differently. Safe to run again.

-- 1. Creature factions live sends (FactionTemplate in the create packets; each kind seen with one value only, standing in the world,
--    not summoned, charmed or created by anyone).
-- Adelbert Edmunds and Rickard Hardee (Tirisfal), ours 15
UPDATE `creature_template` SET `faction`=68 WHERE `entry` IN (272957,272958);
-- Razormane Raider (the Barrens), ours 16
UPDATE `creature_template` SET `faction`=109 WHERE `entry`=268624;

-- 2. Cenarion Hold Berserker (261998, Cenarion Hold, Silithus): live has one standing in Cenarion Hold; our world has no creature of
--    that kind. From the capture: level 60, 4365 health, warrior, male, faction 635, quest giver flag (it had nothing for Karrz's
--    level 60 rogue, so which quest it gives is not known), no unit flags, display 15304, no weapon, CreatureDifficultyID 345268,
--    HealthModifier 1. The template is a copy of Cenarion Hold Infantry 15184 (same display) with the captured values over it.
--    INFERRED: level band from the Infantry's ContentTuningID 2108 (live sends ContentTuningID 0 with scaling level 60).
DROP TEMPORARY TABLE IF EXISTS `tmp_snf1205_berserker`;
CREATE TEMPORARY TABLE `tmp_snf1205_berserker` SELECT * FROM `creature_template` WHERE `entry` = 15184;
DELETE FROM `creature_template` WHERE `entry` = 261998;
UPDATE `tmp_snf1205_berserker` SET `entry` = 261998, `name` = 'Cenarion Hold Berserker', `faction` = 635, `npcflag` = 2, `unit_class` = 1, `unit_flags` = 0, `unit_flags2` = 0, `unit_flags3` = 0, `ScriptName` = '', `AIName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_snf1205_berserker`;
DROP TEMPORARY TABLE `tmp_snf1205_berserker`;
DROP TEMPORARY TABLE IF EXISTS `tmp_snf1205_berserker_difficulty`;
CREATE TEMPORARY TABLE `tmp_snf1205_berserker_difficulty` SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 15184 AND `DifficultyID` = 0;
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 261998;
UPDATE `tmp_snf1205_berserker_difficulty` SET `Entry` = 261998, `CreatureDifficultyID` = 345268, `HealthModifier` = 1, `HealthScalingExpansion` = 0, `LootID` = 0, `PickPocketLootID` = 0, `SkinLootID` = 0, `GoldMin` = 0, `GoldMax` = 0;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_snf1205_berserker_difficulty`;
DROP TEMPORARY TABLE `tmp_snf1205_berserker_difficulty`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 261998;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (261998,0,15304,1,1,71139);
DELETE FROM `creature` WHERE `guid` = 48176053;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48176053,261998,1,1377,3425,'0',0,0,0,-1,0,0,-6801.030,570.939,0.935,3.0718,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139);
