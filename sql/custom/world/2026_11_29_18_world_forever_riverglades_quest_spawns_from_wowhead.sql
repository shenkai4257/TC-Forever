-- Riverglades (WoW Forever), BUGS-ALL row 470 (apennismightier: quests that would not progress), the spawn side. Every point is a
-- Wowhead Forever map pin (UiMap 2548, converted with the client's UiMapAssignment 71139), each on the ground the dev realm reports
-- there (.playerbot groundz, 2026-11-30):
--   94829 "Loose Soil" 621813: Wowhead has 8 piles, we had 3. Five added.
--   94843 "Loamy Soil" 621767: Wowhead has 15, we had 4. Eleven added.
--   95615 "Burned Memorial Candle" 642517: Wowhead has 2, by the church door where Sister Rowland stands (z 56.25). Ours stood in
--     the air at 81.25 (the church roof); it comes down to the doorstep and the second candle is added.
--   96082 "Wounded Soldier" 263614: Wowhead has 3 on their beds, we had 1. Two added (one bed is a raised surface at 40.89).
-- New guids 48163000-48163016 (gameobject) and 48163000-48163001 (creature). Safe to run again.

DELETE FROM `gameobject` WHERE `guid` BETWEEN 48163000 AND 48163016;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48163000,621813,0,0,0,'0',0,0,0,-1,-7902.30,-4166.30,25.70,0,0,0,0,1,30,255,1,'',NULL,0), -- Loose Soil (94829)
(48163001,621813,0,0,0,'0',0,0,0,-1,-7886.10,-4234.20,24.47,0,0,0,0,1,30,255,1,'',NULL,0), -- Loose Soil (94829)
(48163002,621813,0,0,0,'0',0,0,0,-1,-7866.70,-4243.90,26.27,0,0,0,0,1,30,255,1,'',NULL,0), -- Loose Soil (94829)
(48163003,621813,0,0,0,'0',0,0,0,-1,-7912.00,-4243.90,26.14,0,0,0,0,1,30,255,1,'',NULL,0), -- Loose Soil (94829)
(48163004,621813,0,0,0,'0',0,0,0,-1,-7882.90,-4248.80,26.47,0,0,0,0,1,30,255,1,'',NULL,0), -- Loose Soil (94829)
(48163005,621767,0,0,0,'0',0,0,0,-1,-8516.60,-3705.60,38.28,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163006,621767,0,0,0,'0',0,0,0,-1,-8587.70,-3710.40,36.58,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163007,621767,0,0,0,'0',0,0,0,-1,-8519.80,-3749.20,34.84,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163008,621767,0,0,0,'0',0,0,0,-1,-8364.60,-3754.10,42.63,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163009,621767,0,0,0,'0',0,0,0,-1,-8481.00,-3768.60,38.70,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163010,621767,0,0,0,'0',0,0,0,-1,-8494.00,-3768.60,36.11,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163011,621767,0,0,0,'0',0,0,0,-1,-8400.20,-3783.20,45.11,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163012,621767,0,0,0,'0',0,0,0,-1,-8545.70,-3788.00,32.84,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163013,621767,0,0,0,'0',0,0,0,-1,-8426.10,-3807.40,45.67,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163014,621767,0,0,0,'0',0,0,0,-1,-8500.40,-3817.10,26.06,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163015,621767,0,0,0,'0',0,0,0,-1,-8374.30,-3831.70,43.96,0,0,0,0,1,30,255,1,'',NULL,0), -- Loamy Soil (94843)
(48163016,642517,0,0,0,'0',0,0,0,-1,-9163.30,-4884.10,56.25,0,0,0,0,1,30,255,1,'',NULL,0); -- Burned Memorial Candle (95615)
UPDATE `gameobject` SET `position_z`=56.25 WHERE `guid`=47501128 AND `id`=642517; -- was 81.25, on the church roof

DELETE FROM `creature` WHERE `guid` IN (48163000,48163001);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48163000,263614,0,0,0,'0',0,0,0,-1,0,0,-9037.20,-5053.90,39.22,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48163001,263614,0,0,0,'0',0,0,0,-1,0,0,-9021.00,-5063.60,40.89,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0);
