-- A Moon-Kissed Blade 95036 (lin, Discord 2026-11-29, row 465): the Enchanted Silver Ingot 629065 (chest, loot 139485 = item 267361)
-- had no spawn, so the quest could not be finished. Wowhead (WoW Forever) has no pin for it in Shadowfang Keep; the comments: "the
-- sparkling table next to Arugal at the end of SFK". The dev realm's ground heights round Archmage Arugal (4275, -76.75 / 2152.41 /
-- 155.79) show the room's floor at 155.7 and a table top at 156.7-156.9 along the east wall 7-9 yd behind him (x -68 to -71,
-- y 2144-2160); the ingot lies on it. INFERRED: the spot on the table and one ingot (players say there are four; their spots are not
-- known). A looted ingot comes back after the instance resets. Safe to run again.
DELETE FROM `gameobject` WHERE `guid`=48162001;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
    `position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,
    `ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48162001,629065,33,0,0,'1',0,0,0,-1,-68.0,2152.7,156.89,3.14159,0,0,1,0.000001,7200,100,1,'',NULL,0);
