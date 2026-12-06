-- Riverglades, from Karrz's live capture of 2 December 2026 15:07 (client 1.60.1.71139, sniff-1202-1507-rgcheck from the sniffs thread).
-- Companion of 2026_12_02_20 (rg2-1202), which added the live creatures we had none of within 60 yards.
--
-- 1. Our spawns live does not have. Each one below stood within 50 yards of Karrz's route while he was in the zone, and live had no
--    creature of the same kind within 60 yards of it (the same 60 yards rg2-1202 used the other way round, so no live spot loses its
--    cover). The capture shows one phase change only (cosmetic phase 28549 on entering the zone, gone on leaving), nothing across his
--    quest accepts and hand-ins, so these are not a quest phase he was outside of. Most are our own estimated spots (the 11-10 Twilight
--    Corrupter / Champion copies 12 yards from each other, Everlake's Subjugators) or Cavalry Guards along a road where live has them
--    only at the camp. Kept: 21 more of ours that live has within 35-59 yards (same camp, another spot), and Marcus 269683 (live shows
--    no Marcus anywhere on map 0, and Karrz was 55 yards away, too far to say he is not there).
--   25576901 255769 Redridge Brute: Karrz 9.6 y away at 14:36:07.794, nearest live 66.0 y
--   25576902 255769 Redridge Brute: Karrz 5.9 y away at 14:36:13.782, nearest live 86.8 y
--   25577401 255774 Redridge Scout: Karrz 7.3 y away at 14:36:12.314, nearest live 97.0 y
--   25679500 256795 Twilight Fanatic: Karrz 35.4 y away at 14:38:04.309, nearest live 98.1 y
--   25679900 256799 Twilight Champion: Karrz 13.1 y away at 14:38:02.811, nearest live 80.4 y
--   25679901 256799 Twilight Champion: Karrz 48.1 y away at 14:37:53.003, nearest live 128.8 y
--   25679902 256799 Twilight Champion: Karrz 32.7 y away at 14:39:24.415, nearest live 73.5 y
--   25708000 257080 Cavalry Guard: Karrz 5.3 y away at 15:16:09.233, nearest live 143.0 y
--   25708001 257080 Cavalry Guard: Karrz 1.8 y away at 15:17:27.696, nearest live 107.2 y
--   25708002 257080 Cavalry Guard: Karrz 9.3 y away at 15:17:30.209, nearest live 126.2 y
--   25708003 257080 Cavalry Guard: Karrz 44.3 y away at 15:18:27.422, nearest live 332.3 y
--   25708004 257080 Cavalry Guard: Karrz 1.1 y away at 15:18:39.705, nearest live 427.5 y
--   25708005 257080 Cavalry Guard: Karrz 4.2 y away at 15:20:37.440, nearest live 464.9 y
--   25905201 259052 Rog'mar Poacher: Karrz 4.3 y away at 15:16:28.409, nearest live 230.1 y
--   27222800 272228 Harvest Sentry: Karrz 23.7 y away at 15:18:19.299, nearest live 82.5 y
--   27231300 272313 Brineshell Clacker: Karrz 28.5 y away at 15:19:51.997, nearest live 189.5 y
--   47221017 256797 Twilight Corrupter: Karrz 44.7 y away at 14:38:02.238, nearest live 108.0 y
--   47221018 256795 Twilight Fanatic: Karrz 33.3 y away at 14:39:21.415, nearest live 86.3 y
--   47221023 256797 Twilight Corrupter: Karrz 12.0 y away at 14:39:21.586, nearest live 67.4 y
--   47221024 256799 Twilight Champion: Karrz 19.4 y away at 14:38:01.279, nearest live 68.8 y
--   47221025 256797 Twilight Corrupter: Karrz 43.2 y away at 14:37:53.391, nearest live 101.9 y
--   47221026 256799 Twilight Champion: Karrz 49.3 y away at 14:37:51.811, nearest live 127.6 y
--   47221027 256797 Twilight Corrupter: Karrz 44.5 y away at 14:39:24.166, nearest live 79.2 y
--   47221028 256799 Twilight Champion: Karrz 24.2 y away at 14:39:25.261, nearest live 66.6 y
--   47222006 255769 Redridge Brute: Karrz 17.8 y away at 14:36:08.011, nearest live 68.1 y
--   47222007 255769 Redridge Brute: Karrz 19.9 y away at 14:36:15.065, nearest live 71.6 y
--   48164040 256797 Twilight Corrupter: Karrz 35.6 y away at 14:41:12.358, nearest live 137.5 y
--   48164042 256797 Twilight Corrupter: Karrz 26.6 y away at 14:41:10.588, nearest live 134.1 y
--   920001081 263307 Glade Viper: Karrz 39.5 y away at 15:16:56.331, nearest live 125.2 y
--   920001082 263307 Glade Viper: Karrz 6.6 y away at 15:17:13.426, nearest live 115.2 y
--   920004946 260996 Twilight Subjugator: Karrz 17.8 y away at 14:41:01.015, nearest live 85.3 y
--   920004949 260996 Twilight Subjugator: Karrz 11.3 y away at 14:41:27.504, nearest live 75.5 y
--   920004950 260996 Twilight Subjugator: Karrz 29.0 y away at 14:41:31.278, nearest live 107.4 y
--   920004951 260996 Twilight Subjugator: Karrz 47.1 y away at 14:40:54.515, nearest live 139.8 y
--   26006801 260068 Sentry Drevan: a second Drevan; live has one, 6 yards from our 26006800, Karrz walked past both.
DELETE FROM `creature` WHERE (`guid`,`id`) IN (
(25576901,255769),
(25576902,255769),
(25577401,255774),
(25679500,256795),
(25679900,256799),
(25679901,256799),
(25679902,256799),
(25708000,257080),
(25708001,257080),
(25708002,257080),
(25708003,257080),
(25708004,257080),
(25708005,257080),
(25905201,259052),
(27222800,272228),
(27231300,272313),
(47221017,256797),
(47221018,256795),
(47221023,256797),
(47221024,256799),
(47221025,256797),
(47221026,256799),
(47221027,256797),
(47221028,256799),
(47222006,255769),
(47222007,255769),
(48164040,256797),
(48164042,256797),
(920001081,263307),
(920001082,263307),
(920004946,260996),
(920004949,260996),
(920004950,260996),
(920004951,260996),
(26006801,260068));
DELETE FROM `creature_addon` WHERE `guid` IN (25576901,25576902,25577401,25679500,25679900,25679901,25679902,25708000,25708001,25708002,25708003,25708004,25708005,25905201,27222800,27231300,47221017,47221018,47221023,47221024,47221025,47221026,47221027,47221028,47222006,47222007,48164040,48164042,920001081,920001082,920004946,920004949,920004950,920004951,26006801);
DELETE FROM `game_event_creature` WHERE `guid` IN (25576901,25576902,25577401,25679500,25679900,25679901,25679902,25708000,25708001,25708002,25708003,25708004,25708005,25905201,27222800,27231300,47221017,47221018,47221023,47221024,47221025,47221026,47221027,47221028,47222006,47222007,48164040,48164042,920001081,920001082,920004946,920004949,920004950,920004951,26006801);
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (25576901,25576902,25577401,25679500,25679900,25679901,25679902,25708000,25708001,25708002,25708003,25708004,25708005,25905201,27222800,27231300,47221017,47221018,47221023,47221024,47221025,47221026,47221027,47221028,47222006,47222007,48164040,48164042,920001081,920001082,920004946,920004949,920004950,920004951,26006801);

-- 2. Three Farholde sentries live has and we had no creature for (all three already there when they came into view, not summoned):
--    260046 Sentry Mayberry, 260057 Sentry Jacobs, 260058 Sentry Keenan (English names: Wowhead WoW Forever, 2026-12-02; ruRU from the
--    capture). From the capture: level 40, 3962 health, warrior, female, faction 3657, no npc or unit flags, no auras, no weapons,
--    displays 147183 / 147175 / 147181, one spawn each. Mayberry wandered about 5 yards, Keenan up to about 25, Jacobs stood still.
--    The template is a copy of Sentry Kalis 260067 (a female Farholde sentry of ours, level 40) with the captured values over it.
--    INFERRED: wander radius 5 / 20 yards from the moves seen, respawn 300 s like our other sentries, model sizes of other displays of
--    their client model 7599 (0.208 / 1.5, as 2026_11_20_87).
DROP TEMPORARY TABLE IF EXISTS `tmp_rg_sentry`;
CREATE TEMPORARY TABLE `tmp_rg_sentry` SELECT * FROM `creature_template` WHERE `entry` = 260067;
DELETE FROM `creature_template` WHERE `entry` IN (260046,260057,260058);
UPDATE `tmp_rg_sentry` SET `entry` = 260046, `name` = 'Sentry Mayberry', `faction` = 3657, `npcflag` = 0, `unit_class` = 1, `unit_flags` = 0, `unit_flags2` = 0, `unit_flags3` = 0;
INSERT INTO `creature_template` SELECT * FROM `tmp_rg_sentry`;
UPDATE `tmp_rg_sentry` SET `entry` = 260057, `name` = 'Sentry Jacobs';
INSERT INTO `creature_template` SELECT * FROM `tmp_rg_sentry`;
UPDATE `tmp_rg_sentry` SET `entry` = 260058, `name` = 'Sentry Keenan';
INSERT INTO `creature_template` SELECT * FROM `tmp_rg_sentry`;
DROP TEMPORARY TABLE `tmp_rg_sentry`;

DROP TEMPORARY TABLE IF EXISTS `tmp_rg_sentry_difficulty`;
CREATE TEMPORARY TABLE `tmp_rg_sentry_difficulty` SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 260067 AND `DifficultyID` = 0;
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (260046,260057,260058);
UPDATE `tmp_rg_sentry_difficulty` SET `Entry` = 260046, `CreatureDifficultyID` = 343239;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_rg_sentry_difficulty`;
UPDATE `tmp_rg_sentry_difficulty` SET `Entry` = 260057, `CreatureDifficultyID` = 343250;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_rg_sentry_difficulty`;
UPDATE `tmp_rg_sentry_difficulty` SET `Entry` = 260058, `CreatureDifficultyID` = 343251;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_rg_sentry_difficulty`;
DROP TEMPORARY TABLE `tmp_rg_sentry_difficulty`;

DELETE FROM `creature_template_model` WHERE `CreatureID` IN (260046,260057,260058);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(260046,0,147183,1,1,71139),
(260057,0,147175,1,1,71139),
(260058,0,147181,1,1,71139);
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(147175,0.208,1.5,0,0),
(147181,0.208,1.5,0,0),
(147183,0.208,1.5,0,0);
DELETE FROM `creature_classic_level` WHERE `entry` IN (260046,260057,260058);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (260046,40,40),(260057,40,40),(260058,40,40);
DELETE FROM `creature_template_locale` WHERE `entry` IN (260046,260057,260058) AND `locale` = 'ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES
(260046,'ruRU','Часовая Мэйберри',NULL,NULL,NULL,71139),
(260057,'ruRU','Часовая Джейкобс',NULL,NULL,NULL,71139),
(260058,'ruRU','Часовая Кинан',NULL,NULL,NULL,71139);

DELETE FROM `creature` WHERE `guid` BETWEEN 48170000 AND 48170002;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48170000,260046,0,16591,0,'0',0,0,0,-1,0,0,-9005.123,-4835.088,27.541,5.5501,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48170001,260057,0,16591,16724,'0',0,0,0,-1,0,0,-9053.151,-4964.583,39.026,3.7338,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48170002,260058,0,16591,16724,'0',0,0,0,-1,0,0,-9130.190,-4945.095,55.787,0.9021,300,20,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139);
