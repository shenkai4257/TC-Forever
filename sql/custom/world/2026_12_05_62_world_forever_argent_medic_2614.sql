-- WoW Forever: creature 2614 is an Argent Medic on live, not the classic Air Force Alarm Bot (Alliance).
-- Live (build 1.60.1.71139) reuses the id: Argent Medic, Argent Dawn, level 57-58, humanoid paladin, displays 16108/16107,
-- friendly to both sides, standing at the Argent Dawn field camp northwest of Blackwood Lake in Eastern Plaguelands (40.5, 35.4).
-- Our one 2614 spawn already stands there (2676.9, -4002.9), but kept the alarm bot's template: unselectable (unit_flags
-- 0x2000000), faction 11, no gossip and the npc_air_force_bots script. So nobody could talk to it, and the Argent Arbiter 97986
-- turn-in and the Bleeding Edge 98109 start (levelling kit 2, 2026_12_03_62) could not be used.
-- Live data: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/), creature_details.enUS and creatures (71139). Position, faction and levels:
-- Wowhead WoW Forever npc 2614 (read 2026-12-05). Faction template and flags as the other Argent Medic 16284.
-- Safe to run again.
UPDATE `creature_template` SET `name`='Argent Medic', `subname`=NULL, `faction`=794, `npcflag`=3, `unit_flags`=512, `unit_class`=2,
  `type`=7, `AIName`='', `ScriptName`='', `VerifiedBuild`=71139 WHERE `entry`=2614;
DELETE FROM `creature_template_model` WHERE `CreatureID`=2614;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(2614,0,16108,1,1,71139),
(2614,1,16107,1,1,71139);
DELETE FROM `creature_classic_level` WHERE `entry`=2614;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (2614,57,58);
UPDATE `creature_template_difficulty` SET `HealthModifier`=3 WHERE `Entry`=2614 AND `DifficultyID`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2614 AND `source_type`=0;
