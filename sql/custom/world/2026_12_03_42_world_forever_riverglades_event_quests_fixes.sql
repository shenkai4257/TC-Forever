-- Riverglades event quests, part 3, from the PC check of parts 1 and 2 on dev (3 December 2026):
--  * The Twilight Ritual Circle never loaded: its live display 143045 had no creature_model_info row ("No model data exist"),
--    and a creature without one is not created. INFERRED: bounding radius 1 and combat reach 1.5, generic values (the capture
--    does not carry them; a rooted, passive circle never uses them for melee).
--  * Hurley stopped after his first line: his action list ran its timers only out of combat, so any fight on the way froze the
--    rescue. It now runs them always.
--  * The Hungry Crocolisks and Coyote Prowlers had no level (level 1, 49 health) and died to anything. Levels from Wowhead
--    WoW Forever: Hungry Crocolisk 37-38, Coyote Prowler 36-37 (live capture: 2086 and 1998 health at those levels).
-- Safe to run again.
DELETE FROM `creature_model_info` WHERE `DisplayID`=143045;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES (143045,1,1.5,0,0);
UPDATE `smart_scripts` SET `action_param3`=2 WHERE `entryorguid`=258963 AND `source_type`=0 AND `id`=0 AND `action_type`=80;
DELETE FROM `creature_classic_level` WHERE `entry` IN (258922,259263);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (258922,37,38),(259263,36,37);
