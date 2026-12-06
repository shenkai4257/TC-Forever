-- Brewer's Trade 98071 (BUGS-ALL row 338, VoldemarGreed "bugs 11"): the Case of Fallrook Varietal 279390 could not be used
-- ("requires spell focus"). Its spell 1306695 "Deliver to the bottom floor of Dun Garok" needs spell focus 2320
-- "Dun Garok Bottom Floor" (client SpellCastingRequirements / SpellFocusObject). No object with that focus existed in our world
-- (the Dun Garok fires 61037-61039 are focus 4, campfire), so the cast always failed. Blizzard's focus object is not in any
-- open data (Wowhead shows none, it is server only), so this adds a server-only spell focus on the bottom floor, by the
-- fireplace, the same way as the Deadmines Foundry (2026_11_08_80). Radius 12 yd keeps it to the bottom floor (the floor above
-- is 15 yd higher). The near-the-fire conditions from 2026_11_20_61 were our stand-in for this focus and go.
-- Safe to run again.

DELETE FROM `gameobject_template` WHERE `entry`=9807101;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`VerifiedBuild`) VALUES
(9807101,8,0,'Dun Garok Bottom Floor','','','',1,2320,12,0,1,0,0,0,0,'','',0);

DELETE FROM `gameobject` WHERE `guid`=980710100;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`VerifiedBuild`) VALUES
(980710100,9807101,0,0,0,'0',0,0,0,-1,-1300.0,-1222.0,24.4,0,0,0,0,1,300,255,1,'',0);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=17 AND `SourceEntry`=1306695;
