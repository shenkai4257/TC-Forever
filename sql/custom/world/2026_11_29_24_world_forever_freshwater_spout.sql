-- Riverglades (WoW Forever), BUGS-ALL row 470: 96084 Something's in the Water (Sister Rowland 262031). The Empty Phial 281229
-- casts Filling Phial 1310594, which needs spell focus 2329: the Freshwater Spout 649370 (type 8, radius 10). We had no spout,
-- so 2026_11_25_56 held the quest back. Where it stands: Wowhead Forever quest 96084, LilyGrace 2026-11-17 "/way Riverglades
-- 62.00, 56.20 Freshwater Spout", and LapisVR 2026-11-12 "in the biggest pond. Bubbles comes up from it" (UiMap 2548 to
-- world, the pond floor at 23.03 by the dev realm). The dev test of 2026-11-30 failed there with "requires spell focus".
-- With the spout placed, Sister Rowland gives the quest again, after 96083 Clerical Quarantine (QuestieDB preQuestSingle, as
-- apennismightier found; she ends 96083). GO guid 48163017. Safe to run again.
DELETE FROM `gameobject` WHERE `guid`=48163017;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48163017,649370,0,0,0,'0',0,0,0,-1,-8283.80,-4898.70,23.03,0,0,0,0,1,120,255,1,'',NULL,0);
DELETE FROM `creature_queststarter` WHERE `quest`=96084;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (262031,96084,0);
UPDATE `quest_template_addon` SET `PrevQuestID`=96083 WHERE `ID`=96084;
