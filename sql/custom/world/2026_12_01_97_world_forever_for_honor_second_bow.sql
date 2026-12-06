-- For Honor (96822, Razor Hill): players could not find the Raider's Bow (Discord, vempire_ghost 12-02). Wowhead WoW Forever shows the
-- bow object (656180) at two spots in Durotar (read 2026-12-02): 57.3,57.9 (our only spawn, 65618000) and 59.45,56.45 (four pins),
-- which we never had. With one bow and a 5 min respawn, a bow taken by someone else leaves nothing to find. Add the second spot.
-- Converted with UiMapAssignment 46721 (Durotar, map 1); z from our own spawns 5-10 yd away (3129 at -178.0,-5108.5,22.14).
DELETE FROM `gameobject` WHERE `guid`=48167014;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48167014,656180,1,0,0,'0',0,0,0,-1,-181.5,-5105.9,22.14,0,0,0,0,1,300,255,1,'',NULL,0);
