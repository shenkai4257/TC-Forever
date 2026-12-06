-- WoW Forever: five NPCs live has standing in the world that our data only had as templates (2026_11_20_70, faction ESTIMATED
-- there as hostile 16 or Horde 29), from Karrz's live capture of 1 December 2026 (client 1.60.1.71139, 16:16-19:48).
--   Doctor Nimer 274776, Theramore Isle: level 22, faction 894, paladin class, model 147845.
--   Stern-faced Bar Patron 221656, Theramore Isle (the inn): level 45, faction 894, warrior class, model 118726, weapon 15245.
--   Cyriden Farseeker 185403 <Archaeologist>, Ashenvale coast: level 27, faction 80, warrior class, model 105323.
--   Relathor Moonsong 185404 <Archaeologist>, next to him: level 27, faction 80, warrior class, model 105396.
--   Deyrek Duke 277727, Tirisfal Glades (area 153): level 31, faction 68, mage class, model 149015, weapon 5281.
-- Faction, class, level, models, weapons and spawn points are live's; all five stand still (live shows no movement for them).
-- The two archaeologists carry the gossip flag on live, but the capture holds no menu for them, so they get no flag here until
-- a menu is captured (a flag without a menu would open an empty window).
-- creature_model_info: live's capture has no usable size values; each display gets what our data uses for most other displays of
-- the same model at the same scale (147845: 0.306, as 1122 others; 118726: 0.347, as 667; 105323/105396: 0.389, as 273;
-- 149015: 0.383, as 327; combat reach 1.5). INFERRED: respawn 300 s.
-- Creature guids 48166032-48166036. Safe to run again.
UPDATE `creature_template` SET `faction`=894, `unit_class`=2, `VerifiedBuild`=71139 WHERE `entry`=274776;
UPDATE `creature_template` SET `faction`=894, `unit_class`=1, `VerifiedBuild`=71139 WHERE `entry`=221656;
UPDATE `creature_template` SET `faction`=80, `unit_class`=1, `VerifiedBuild`=71139 WHERE `entry` IN (185403,185404);
UPDATE `creature_template` SET `faction`=68, `unit_class`=8, `VerifiedBuild`=71139 WHERE `entry`=277727;
DELETE FROM `creature_classic_level` WHERE `entry` IN (274776,221656,185403,185404,277727);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(274776,22,22),
(221656,45,45),
(185403,27,27),
(185404,27,27),
(277727,31,31);
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (221656,277727);
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES
(221656,1,15245,0,0,0,0,0,0,0,0,71139),
(277727,1,5281,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_addon` WHERE `entry` IN (274776,221656,185403,185404,277727);
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(274776,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(221656,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(185403,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(185404,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(277727,0,0,0,0,0,0,0,0,0,0,0,0,0,'');
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (147845,118726,105323,105396,149015);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(147845,0.306,1.5,0,71139),
(118726,0.347,1.5,0,71139),
(105323,0.389,1.5,0,71139),
(105396,0.389,1.5,0,71139),
(149015,0.383,1.5,0,71139);
DELETE FROM `creature` WHERE `guid` BETWEEN 48166032 AND 48166036;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48166032,274776,1,15,513,'0',0,0,0,-1,0,0,-3631.149,-4461.638,21.186,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166033,221656,1,15,513,'0',0,0,0,-1,0,1,-3615.411,-4471.660,14.329,5.1149,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166034,185403,1,331,0,'0',0,0,0,-1,0,0,3835.565,182.146,9.600,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166035,185404,1,331,0,'0',0,0,0,-1,0,0,3826.146,167.781,18.991,4.7755,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166036,277727,0,85,153,'0',0,0,0,-1,0,1,2058.632,294.099,57.234,3.1892,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139);
