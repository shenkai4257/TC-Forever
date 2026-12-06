-- Azshara and Blasted Lands (WoW Forever): spawns for the creatures and the Loose Sand object of _80, from the Wowhead Forever
-- map pins (read 2026-12-03, converted to world with the client UiMap 1447 / 1419 assignment) and put on the ground the dev
-- realm reports there (.playerbot groundz, 2026-12-03: the lowest surface at or above the terrain). One spawn per pin at least
-- 8 yd apart; a pin two Legashi kinds share puts the second 2.5 yd south. Respawn 300 s; packs wander 5 like their neighbours.
-- Named NPCs: one spawn at the middle of their pins. Lord Sarthiss walks his line of 8 pins and back. Calefactus has two pin
-- groups 270 yd apart with nothing between them: one spawn in a pool over both spots.
-- Sin'dorei Tome of Summoning (247449): Icy Veins puts it at Azshara 59.5,31.3, the spot of the Kaldorei Tome object 151286,
-- which stays (quest 3505 still ends at it).
-- Prince Halanox: the banner in 86814 ("plant it in his summoning circle, this will provoke him") also sends events 108328 and
-- 106095 at a circle object nobody has recorded. He stands at his circle (3 pins within 12 yd) until that object is known.
-- Magus Rimtori, Vek'zol and Celegosa are not here: their quest items summon them (_82).
-- Creature guids 48173000-48173122, object guids 48173800-48173842, pool 48173000, path 48173000. curHealthPct NULL. Safe to run again.

DELETE FROM `creature_addon` WHERE `guid` BETWEEN 48173000 AND 48173122;
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 48173000 AND 48173122;
DELETE FROM `creature` WHERE `guid` BETWEEN 48173000 AND 48173122;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48173000,236867,1,0,0,'0',0,0,0,-1,0,0,4753.3,-6466.7,105.12,0.95,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 62.9,17.4)
(48173001,236867,1,0,0,'0',0,0,0,-1,0,0,4719.5,-6471.7,110.81,0.29,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 63,18.4)
(48173002,236867,1,0,0,'0',0,0,0,-1,0,0,4739.8,-6517.4,99.30,1.35,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 63.9,17.8)
(48173003,236867,1,0,0,'0',0,0,0,-1,0,0,4695.8,-6542.7,104.32,1.49,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 64.4,19.1)
(48173004,236867,1,0,0,'0',0,0,0,-1,0,0,4770.2,-6547.8,99.81,4.58,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 64.5,16.9)
(48173005,236867,1,0,0,'0',0,0,0,-1,0,0,4827.7,-6573.2,102.23,5.24,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 65,15.2)
(48173006,236867,1,0,0,'0',0,0,0,-1,0,0,4793.9,-6578.2,99.41,5.94,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 65.1,16.2)
(48173007,236867,1,0,0,'0',0,0,0,-1,0,0,4685.7,-6583.3,106.95,6.16,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 65.2,19.4)
(48173008,236867,1,0,0,'0',0,0,0,-1,0,0,4817.6,-6608.7,97.89,2.77,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 65.7,15.5)
(48173009,236867,1,0,0,'0',0,0,0,-1,0,0,4618.1,-6613.7,101.08,4.71,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 65.8,21.4)
(48173010,236867,1,0,0,'0',0,0,0,-1,0,0,4783.8,-6623.9,112.56,4.32,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 66,16.5)
(48173011,236867,1,0,0,'0',0,0,0,-1,0,0,4685.7,-6628.9,119.20,0.98,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 66.1,19.4)
(48173012,236867,1,0,0,'0',0,0,0,-1,0,0,4851.4,-6644.2,93.60,1.88,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 66.4,14.5)
(48173013,236867,1,0,0,'0',0,0,0,-1,0,0,4848.0,-6654.3,93.33,5.50,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 66.6,14.6)
(48173014,236867,1,0,0,'0',0,0,0,-1,0,0,4689.1,-6659.4,120.71,5.49,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 66.7,19.3)
(48173015,236867,1,0,0,'0',0,0,0,-1,0,0,4793.9,-6674.6,95.60,3.51,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 67,16.2)
(48173016,236867,1,0,0,'0',0,0,0,-1,0,0,4746.6,-6679.6,110.01,5.97,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 67.1,17.6)
(48173017,236867,1,0,0,'0',0,0,0,-1,0,0,4817.6,-6705.0,93.12,3.35,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 67.6,15.5)
(48173018,236867,1,0,0,'0',0,0,0,-1,0,0,4743.2,-6735.4,107.28,6.06,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 68.2,17.7)
(48173019,236867,1,0,0,'0',0,0,0,-1,0,0,4722.9,-6755.7,121.26,5.28,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Soulstealer (Wowhead Azshara 68.6,18.3)
(48173020,236874,1,0,0,'0',0,0,0,-1,0,0,4716.1,-6461.6,111.49,4.03,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 62.8,18.5)
(48173021,236874,1,0,0,'0',0,0,0,-1,0,0,4766.9,-6466.7,106.07,4.13,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 62.9,17)
(48173022,236874,1,0,0,'0',0,0,0,-1,0,0,4719.5,-6474.2,110.81,6.07,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 63,18.4)
(48173023,236874,1,0,0,'0',0,0,0,-1,0,0,4766.9,-6512.3,102.41,4.45,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 63.8,17)
(48173024,236874,1,0,0,'0',0,0,0,-1,0,0,4712.7,-6532.6,101.91,2.98,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 64.2,18.6)
(48173025,236874,1,0,0,'0',0,0,0,-1,0,0,4692.5,-6552.9,104.04,2.84,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 64.6,19.2)
(48173026,236874,1,0,0,'0',0,0,0,-1,0,0,4682.3,-6568.1,104.83,2.18,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 64.9,19.5)
(48173027,236874,1,0,0,'0',0,0,0,-1,0,0,4824.3,-6573.2,101.95,5.32,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 65,15.3)
(48173028,236874,1,0,0,'0',0,0,0,-1,0,0,4783.8,-6578.2,99.93,1.25,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 65.1,16.5)
(48173029,236874,1,0,0,'0',0,0,0,-1,0,0,4628.2,-6583.3,101.11,1.75,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 65.2,21.1)
(48173030,236874,1,0,0,'0',0,0,0,-1,0,0,4827.7,-6598.5,98.27,4.04,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 65.5,15.2)
(48173031,236874,1,0,0,'0',0,0,0,-1,0,0,4658.6,-6598.5,106.25,2.06,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 65.5,20.2)
(48173032,236874,1,0,0,'0',0,0,0,-1,0,0,4800.7,-6608.7,99.76,2.24,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 65.7,16)
(48173033,236874,1,0,0,'0',0,0,0,-1,0,0,4719.5,-6608.6,116.80,2.78,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 65.7,18.4)
(48173034,236874,1,0,0,'0',0,0,0,-1,0,0,4780.4,-6634.0,111.71,1.29,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 66.2,16.6)
(48173035,236874,1,0,0,'0',0,0,0,-1,0,0,4685.7,-6634.0,119.46,3.79,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 66.2,19.4)
(48173036,236874,1,0,0,'0',0,0,0,-1,0,0,4618.1,-6639.1,103.67,3.61,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 66.3,21.4)
(48173037,236874,1,0,0,'0',0,0,0,-1,0,0,4760.1,-6659.4,111.78,1.07,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 66.7,17.2)
(48173038,236874,1,0,0,'0',0,0,0,-1,0,0,4685.7,-6664.4,121.08,0.86,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 66.8,19.4)
(48173039,236874,1,0,0,'0',0,0,0,-1,0,0,4800.7,-6669.5,95.15,4.56,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 66.9,16)
(48173040,236874,1,0,0,'0',0,0,0,-1,0,0,4743.2,-6679.6,110.80,3.99,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 67.1,17.7)
(48173041,236874,1,0,0,'0',0,0,0,-1,0,0,4824.3,-6689.8,93.70,1.53,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 67.3,15.3)
(48173042,236874,1,0,0,'0',0,0,0,-1,0,0,4817.6,-6707.5,93.12,2.07,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 67.6,15.5)
(48173043,236874,1,0,0,'0',0,0,0,-1,0,0,4722.9,-6735.4,115.78,0.49,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Hellraiser (Wowhead Azshara 68.2,18.3)
(48173044,236876,1,0,0,'0',0,0,0,-1,0,0,4746.6,-6441.3,107.62,2.73,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 62.4,17.6)
(48173045,236876,1,0,0,'0',0,0,0,-1,0,0,4736.4,-6456.5,108.35,1.11,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 62.7,17.9)
(48173046,236876,1,0,0,'0',0,0,0,-1,0,0,4746.6,-6497.1,101.28,5.17,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 63.5,17.6)
(48173047,236876,1,0,0,'0',0,0,0,-1,0,0,4770.2,-6537.7,100.15,0.95,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 64.3,16.9)
(48173048,236876,1,0,0,'0',0,0,0,-1,0,0,4695.8,-6545.2,104.32,1.40,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 64.4,19.1)
(48173049,236876,1,0,0,'0',0,0,0,-1,0,0,4766.9,-6547.8,99.98,2.26,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 64.5,17)
(48173050,236876,1,0,0,'0',0,0,0,-1,0,0,4685.7,-6563.0,104.75,1.04,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 64.8,19.4)
(48173051,236876,1,0,0,'0',0,0,0,-1,0,0,4787.1,-6578.2,99.61,4.22,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 65.1,16.4)
(48173052,236876,1,0,0,'0',0,0,0,-1,0,0,4675.6,-6583.3,106.11,5.47,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 65.2,19.7)
(48173053,236876,1,0,0,'0',0,0,0,-1,0,0,4749.9,-6603.6,111.93,5.97,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 65.6,17.5)
(48173054,236876,1,0,0,'0',0,0,0,-1,0,0,4651.9,-6603.6,104.23,2.04,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 65.6,20.4)
(48173055,236876,1,0,0,'0',0,0,0,-1,0,0,4773.6,-6613.7,112.14,3.14,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 65.8,16.8)
(48173056,236876,1,0,0,'0',0,0,0,-1,0,0,4841.2,-6634.0,93.62,3.44,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 66.2,14.8)
(48173057,236876,1,0,0,'0',0,0,0,-1,0,0,4712.7,-6639.1,120.54,4.98,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 66.3,18.6)
(48173058,236876,1,0,0,'0',0,0,0,-1,0,0,4814.2,-6644.2,96.53,0.13,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 66.4,15.6)
(48173059,236876,1,0,0,'0',0,0,0,-1,0,0,4702.6,-6649.2,120.03,4.75,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 66.5,18.9)
(48173060,236876,1,0,0,'0',0,0,0,-1,0,0,4682.3,-6664.4,121.14,2.13,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 66.8,19.5)
(48173061,236876,1,0,0,'0',0,0,0,-1,0,0,4719.5,-6674.6,117.01,5.95,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 67,18.4)
(48173062,236876,1,0,0,'0',0,0,0,-1,0,0,4824.3,-6692.3,93.70,1.78,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 67.3,15.3)
(48173063,236876,1,0,0,'0',0,0,0,-1,0,0,4817.6,-6694.9,93.07,0.68,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 67.4,15.5)
(48173064,236876,1,0,0,'0',0,0,0,-1,0,0,4746.6,-6725.3,105.74,6.03,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Legashi Blackguard (Wowhead Azshara 68,17.6)
(48173065,246920,1,0,0,'0',0,0,0,-1,0,0,4394.9,-6634.0,100.62,2.04,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 66.2,28)
(48173066,246920,1,0,0,'0',0,0,0,-1,0,0,4422.0,-6639.0,100.09,4.26,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 66.3,27.2)
(48173067,246920,1,0,0,'0',0,0,0,-1,0,0,4361.1,-6644.1,102.05,1.72,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 66.4,29)
(48173068,246920,1,0,0,'0',0,0,0,-1,0,0,4415.2,-6654.3,98.56,3.94,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 66.6,27.4)
(48173069,246920,1,0,0,'0',0,0,0,-1,0,0,4408.4,-6664.4,98.63,5.13,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 66.8,27.6)
(48173070,246920,1,0,0,'0',0,0,0,-1,0,0,4367.8,-6664.4,100.74,2.67,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 66.8,28.8)
(48173071,246920,1,0,0,'0',0,0,0,-1,0,0,4401.7,-6699.9,100.91,4.13,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 67.5,27.8)
(48173072,246920,1,0,0,'0',0,0,0,-1,0,0,4374.6,-6705.0,98.97,2.99,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 67.6,28.6)
(48173073,246920,1,0,0,'0',0,0,0,-1,0,0,4405.0,-6755.7,110.28,1.38,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 68.6,27.7)
(48173074,246920,1,0,0,'0',0,0,0,-1,0,0,4313.7,-6765.8,88.17,3.00,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 68.8,30.4)
(48173075,246920,1,0,0,'0',0,0,0,-1,0,0,4313.7,-6811.4,90.91,0.28,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 69.7,30.4)
(48173076,246920,1,0,0,'0',0,0,0,-1,0,0,4347.6,-6816.5,92.44,1.66,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blood Elf Arcanist (Wowhead Azshara 69.8,29.4)
(48173077,247470,1,0,0,'0',0,0,0,-1,0,0,3691.6,-5538.6,18.29,3.01,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 44.6,48.8)
(48173078,247470,1,0,0,'0',0,0,0,-1,0,0,3745.7,-5548.8,16.18,3.91,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 44.8,47.2)
(48173079,247470,1,0,0,'0',0,0,0,-1,0,0,3522.5,-5579.2,12.56,5.01,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 45.4,53.8)
(48173080,247470,1,0,0,'0',0,0,0,-1,0,0,3806.6,-5589.3,11.52,3.91,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 45.6,45.4)
(48173081,247470,1,0,0,'0',0,0,0,-1,0,0,3630.7,-5594.4,13.25,2.12,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 45.7,50.6)
(48173082,247470,1,0,0,'0',0,0,0,-1,0,0,3475.2,-5604.5,10.08,6.14,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 45.9,55.2)
(48173083,247470,1,0,0,'0',0,0,0,-1,0,0,3580.0,-5609.6,10.33,3.92,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46,52.1)
(48173084,247470,1,0,0,'0',0,0,0,-1,0,0,3346.7,-5609.6,10.59,4.58,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46,59)
(48173085,247470,1,0,0,'0',0,0,0,-1,0,0,3211.5,-5609.5,31.97,4.31,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46,63)
(48173086,247470,1,0,0,'0',0,0,0,-1,0,0,3894.5,-5619.8,21.67,2.61,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.2,42.8)
(48173087,247470,1,0,0,'0',0,0,0,-1,0,0,3684.8,-5619.7,7.63,1.24,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.2,49)
(48173088,247470,1,0,0,'0',0,0,0,-1,0,0,3326.4,-5619.7,11.25,4.62,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.2,59.6)
(48173089,247470,1,0,0,'0',0,0,0,-1,0,0,3421.1,-5629.9,7.21,3.80,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.4,56.8)
(48173090,247470,1,0,0,'0',0,0,0,-1,0,0,3908.0,-5640.1,23.04,5.02,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.6,42.4)
(48173091,247470,1,0,0,'0',0,0,0,-1,0,0,3421.1,-5640.0,7.20,4.81,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.6,56.8)
(48173092,247470,1,0,0,'0',0,0,0,-1,0,0,3231.7,-5640.0,19.37,0.79,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.6,62.4)
(48173093,247470,1,0,0,'0',0,0,0,-1,0,0,3610.5,-5650.2,6.27,1.21,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.8,51.2)
(48173094,247470,1,0,0,'0',0,0,0,-1,0,0,3820.1,-5655.3,9.71,6.23,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.9,45)
(48173095,247470,1,0,0,'0',0,0,0,-1,0,0,3525.9,-5655.2,5.76,4.22,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 46.9,53.7)
(48173096,247470,1,0,0,'0',0,0,0,-1,0,0,3847.1,-5665.4,12.02,2.32,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.1,44.2)
(48173097,247470,1,0,0,'0',0,0,0,-1,0,0,3722.0,-5675.5,6.44,2.67,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.3,47.9)
(48173098,247470,1,0,0,'0',0,0,0,-1,0,0,3583.4,-5680.6,3.33,5.01,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.4,52)
(48173099,247470,1,0,0,'0',0,0,0,-1,0,0,3488.7,-5680.6,5.51,1.07,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.4,54.8)
(48173100,247470,1,0,0,'0',0,0,0,-1,0,0,3346.7,-5680.6,8.45,5.89,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.4,59)
(48173101,247470,1,0,0,'0',0,0,0,-1,0,0,3143.8,-5680.5,29.07,1.98,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.4,65)
(48173102,247470,1,0,0,'0',0,0,0,-1,0,0,3891.1,-5685.7,16.97,6.12,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.5,42.9)
(48173103,247470,1,0,0,'0',0,0,0,-1,0,0,3637.5,-5685.7,7.07,0.62,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.5,50.4)
(48173104,247470,1,0,0,'0',0,0,0,-1,0,0,3421.1,-5690.7,7.85,2.24,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.6,56.8)
(48173105,247470,1,0,0,'0',0,0,0,-1,0,0,3346.7,-5690.7,8.10,4.05,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.6,59)
(48173106,247470,1,0,0,'0',0,0,0,-1,0,0,3596.9,-5700.9,-1.15,0.71,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.8,51.6)
(48173107,247470,1,0,0,'0',0,0,0,-1,0,0,3191.2,-5705.9,19.79,0.90,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 47.9,63.6)
(48173108,247470,1,0,0,'0',0,0,0,-1,0,0,3745.7,-5711.0,4.96,2.48,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 48,47.2)
(48173109,247470,1,0,0,'0',0,0,0,-1,0,0,3312.9,-5711.0,2.25,5.30,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 48,60)
(48173110,247470,1,0,0,'0',0,0,0,-1,0,0,3809.9,-5716.1,6.95,3.28,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 48.1,45.3)
(48173111,247470,1,0,0,'0',0,0,0,-1,0,0,3319.7,-5741.4,3.39,4.19,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 48.6,59.8)
(48173112,247470,1,0,0,'0',0,0,0,-1,0,0,3823.5,-5756.7,14.13,3.33,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 48.9,44.9)
(48173113,247470,1,0,0,'0',0,0,0,-1,0,0,3191.2,-5771.8,5.09,5.15,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Makrinni Burrower (Wowhead Azshara 49.2,63.6)
(48173114,235892,1,0,0,'0',0,0,0,-1,0,0,4719.5,-6649.2,119.38,5.25,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0), -- Prince Halanox (Wowhead Azshara 66.5,18.4)
(48173115,239971,1,0,0,'0',0,0,0,-1,0,0,4242.7,-7805.3,7.38,2.85,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0), -- Razorgill (Wowhead Azshara 89.3,32.5)
(48173116,247006,1,0,0,'0',0,0,0,-1,0,0,4367.8,-6666.9,100.74,3.19,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0), -- Lieutenant Suncrest (Wowhead Azshara 66.8,28.8)
(48173117,246991,1,0,0,'0',0,0,0,-1,0,0,4371.2,-6157.3,126.07,0.80,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0), -- Magister Hawkhelm (Wowhead Azshara 56.8,28.7)
(48173118,247013,1,0,0,'0',0,0,0,-1,0,0,4320.5,-6816.5,90.66,0.01,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0), -- Ranger Lydrea (Wowhead Azshara 69.8,30.2)
(48173119,239939,1,0,0,'0',0,0,0,-1,0,0,3397.4,-5031.5,88.34,3.29,300,0,0,NULL,2,NULL,NULL,NULL,NULL,'',NULL,0), -- Lord Sarthiss (Wowhead Azshara 34.6,57.5)
(48173120,221740,0,0,0,'0',0,0,0,-1,0,0,-11406.3,-2889.9,3.35,0.57,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0), -- Calefactus the Unleashed (Wowhead Blasted Lands 49.2,37.6)
(48173121,221740,0,0,0,'0',0,0,0,-1,0,0,-11714.3,-2809.4,6.41,2.53,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0); -- Calefactus the Unleashed (Wowhead Blasted Lands 46.8,51.4)
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48173122,247449,1,0,0,'0',0,0,0,-1,0,0,4283.19,-6294.65,96.52,4.10,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0); -- Sin'dorei Tome of Summoning (Icy Veins Azshara 59.5,31.3 = object 151286)
DELETE FROM `pool_template` WHERE `entry`=48173000;
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES (48173000,1,'Calefactus the Unleashed (Blasted Lands): one of two live spots');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES
(0,48173120,48173000,0,'Calefactus the Unleashed spot 1'),
(0,48173121,48173000,0,'Calefactus the Unleashed spot 2');
DELETE FROM `waypoint_path_node` WHERE `PathId`=48173000;
DELETE FROM `waypoint_path` WHERE `PathId`=48173000;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES (48173000,0,0,NULL,'Lord Sarthiss (Azshara): along his 8 Wowhead Forever pins and back');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(48173000,0,3397.4,-5031.5,88.34,NULL,0),
(48173000,1,3421.1,-5061.9,84.14,NULL,0),
(48173000,2,3417.7,-5087.3,82.63,NULL,0),
(48173000,3,3431.3,-5163.4,82.04,NULL,0),
(48173000,4,3434.6,-5173.5,83.45,NULL,0),
(48173000,5,3448.2,-5214.1,82.95,NULL,0),
(48173000,6,3454.9,-5244.5,84.35,NULL,0),
(48173000,7,3475.2,-5264.8,88.62,NULL,0),
(48173000,8,3454.9,-5244.5,84.35,NULL,0),
(48173000,9,3448.2,-5214.1,82.95,NULL,0),
(48173000,10,3434.6,-5173.5,83.45,NULL,0),
(48173000,11,3431.3,-5163.4,82.04,NULL,0),
(48173000,12,3417.7,-5087.3,82.63,NULL,0),
(48173000,13,3421.1,-5061.9,84.14,NULL,0);
INSERT INTO `creature_addon` (`guid`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES (48173119,48173000,0,0,0,0,0,1,0,0,0,0,0,0,'');
DELETE FROM `gameobject` WHERE `guid` BETWEEN 48173800 AND 48173842;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48173800,556367,1,0,0,'0',0,0,0,-1,3441.4,-5513.2,22.15,0.25,0,0,0.124675,0.992198,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 44.1,56.2)
(48173801,556367,1,0,0,'0',0,0,0,-1,3383.9,-5518.3,20.09,3.83,0,0,0.941344,-0.337447,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 44.2,57.9)
(48173802,556367,1,0,0,'0',0,0,0,-1,3553.0,-5528.5,20.94,2.13,0,0,0.874789,0.484504,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 44.4,52.9)
(48173803,556367,1,0,0,'0',0,0,0,-1,3688.2,-5543.7,17.17,1.27,0,0,0.593178,0.805072,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 44.7,48.9)
(48173804,556367,1,0,0,'0',0,0,0,-1,3252.0,-5543.6,38.38,3.76,0,0,0.952576,-0.304300,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 44.7,61.8)
(48173805,556367,1,0,0,'0',0,0,0,-1,3745.7,-5553.8,16.03,0.62,0,0,0.305059,0.952334,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 44.9,47.2)
(48173806,556367,1,0,0,'0',0,0,0,-1,3735.6,-5553.8,15.97,1.84,0,0,0.795602,0.605820,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 44.9,47.5)
(48173807,556367,1,0,0,'0',0,0,0,-1,3519.2,-5579.2,13.19,1.90,0,0,0.813416,0.581683,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 45.4,53.9)
(48173808,556367,1,0,0,'0',0,0,0,-1,3803.2,-5584.3,12.51,0.83,0,0,0.403190,0.915116,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 45.5,45.5)
(48173809,556367,1,0,0,'0',0,0,0,-1,3627.4,-5604.5,11.94,3.33,0,0,0.995566,-0.094064,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 45.9,50.7)
(48173810,556367,1,0,0,'0',0,0,0,-1,3478.6,-5609.6,9.57,4.39,0,0,0.811429,-0.584451,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46,55.1)
(48173811,556367,1,0,0,'0',0,0,0,-1,3214.8,-5609.6,31.14,4.37,0,0,0.817233,-0.576308,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46,62.9)
(48173812,556367,1,0,0,'0',0,0,0,-1,3887.7,-5614.7,21.28,0.87,0,0,0.421410,0.906870,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.1,43)
(48173813,556367,1,0,0,'0',0,0,0,-1,3580.0,-5614.7,9.53,3.97,0,0,0.915437,-0.402461,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.1,52.1)
(48173814,556367,1,0,0,'0',0,0,0,-1,3566.5,-5614.7,9.07,1.22,0,0,0.572867,0.819648,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.1,52.5)
(48173815,556367,1,0,0,'0',0,0,0,-1,3343.3,-5614.6,10.48,2.08,0,0,0.862404,0.506220,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.1,59.1)
(48173816,556367,1,0,0,'0',0,0,0,-1,3326.4,-5619.7,11.25,1.14,0,0,0.539632,0.841901,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.2,59.6)
(48173817,556367,1,0,0,'0',0,0,0,-1,3684.8,-5624.8,8.33,3.84,0,0,0.939645,-0.342150,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.3,49)
(48173818,556367,1,0,0,'0',0,0,0,-1,3904.6,-5640.1,22.64,0.49,0,0,0.242556,0.970137,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.6,42.5)
(48173819,556367,1,0,0,'0',0,0,0,-1,3424.5,-5640.0,7.04,3.55,0,0,0.979223,-0.202787,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.6,56.7)
(48173820,556367,1,0,0,'0',0,0,0,-1,3225.0,-5640.0,20.51,5.88,0,0,0.200230,-0.979749,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.6,62.6)
(48173821,556367,1,0,0,'0',0,0,0,-1,3231.7,-5645.0,18.78,0.38,0,0,0.188859,0.982004,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.7,62.4)
(48173822,556367,1,0,0,'0',0,0,0,-1,3515.8,-5650.1,6.54,3.80,0,0,0.946300,-0.323290,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.8,54)
(48173823,556367,1,0,0,'0',0,0,0,-1,3816.7,-5655.3,9.57,0.42,0,0,0.208460,0.978031,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.9,45.1)
(48173824,556367,1,0,0,'0',0,0,0,-1,3613.8,-5655.2,5.98,4.85,0,0,0.656819,-0.754048,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 46.9,51.1)
(48173825,556367,1,0,0,'0',0,0,0,-1,3725.4,-5675.5,6.34,4.07,0,0,0.894178,-0.447711,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.3,47.8)
(48173826,556367,1,0,0,'0',0,0,0,-1,3637.5,-5680.6,7.54,5.25,0,0,0.493920,-0.869507,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.4,50.4)
(48173827,556367,1,0,0,'0',0,0,0,-1,3580.0,-5680.6,3.47,1.67,0,0,0.741297,0.671178,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.4,52.1)
(48173828,556367,1,0,0,'0',0,0,0,-1,3482.0,-5680.6,5.66,0.46,0,0,0.227978,0.973666,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.4,55)
(48173829,556367,1,0,0,'0',0,0,0,-1,3346.7,-5680.6,8.45,4.68,0,0,0.718465,-0.695563,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.4,59)
(48173830,556367,1,0,0,'0',0,0,0,-1,3154.0,-5680.5,27.77,1.89,0,0,0.810497,0.585743,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.4,64.7)
(48173831,556367,1,0,0,'0',0,0,0,-1,3891.1,-5685.7,16.97,4.95,0,0,0.618312,-0.785933,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.5,42.9)
(48173832,556367,1,0,0,'0',0,0,0,-1,3417.7,-5690.7,7.99,6.17,0,0,0.056562,-0.998399,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.6,56.9)
(48173833,556367,1,0,0,'0',0,0,0,-1,3346.7,-5690.7,8.10,5.27,0,0,0.485201,-0.874403,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.6,59)
(48173834,556367,1,0,0,'0',0,0,0,-1,3309.5,-5705.9,1.99,4.72,0,0,0.704411,-0.709793,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 47.9,60.1)
(48173835,556367,1,0,0,'0',0,0,0,-1,3745.7,-5711.0,4.96,1.06,0,0,0.505533,0.862807,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 48,47.2)
(48173836,556367,1,0,0,'0',0,0,0,-1,3184.4,-5711.0,20.32,2.60,0,0,0.963558,0.267499,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 48,63.8)
(48173837,556367,1,0,0,'0',0,0,0,-1,3806.6,-5721.2,5.10,2.62,0,0,0.966185,0.257850,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 48.2,45.4)
(48173838,556367,1,0,0,'0',0,0,0,-1,3522.5,-5741.4,3.29,3.75,0,0,0.954086,-0.299534,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 48.6,53.8)
(48173839,556367,1,0,0,'0',0,0,0,-1,3316.3,-5741.4,3.61,5.73,0,0,0.273079,-0.961991,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 48.6,59.9)
(48173840,556367,1,0,0,'0',0,0,0,-1,3830.2,-5756.7,15.59,0.38,0,0,0.188859,0.982004,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 48.9,44.7)
(48173841,556367,1,0,0,'0',0,0,0,-1,3187.8,-5766.7,6.05,5.96,0,0,0.160890,-0.986972,180,255,1,'',NULL,0), -- Loose Sand (Wowhead Azshara 49.1,63.7)
(48173842,556367,1,0,0,'0',0,0,0,-1,3154.0,-5776.9,10.18,2.62,0,0,0.966185,0.257850,180,255,1,'',NULL,0); -- Loose Sand (Wowhead Azshara 49.3,64.7)
