-- Mount Hyjal (WoW Forever): the quest targets dev spawns too thinly or not at all, filled in from the Wowhead Forever map pins
-- (zone 616, read 2026-12-01, converted to world with the client UiMap 2482 assignment) and each put on the ground the dev realm
-- reports there (.playerbot groundz, 2026-12-01: the lowest surface at or above the terrain, which matches the spawns we already
-- have). One creature per spot: where Forgotten Soldier and Fleshflay Ravener pins overlap (8 spots) the spot goes to the rarer
-- Ravener. Pins within 8 yd of a spawn we already have are left out. Respawn 300 s and wander 5 like the spawns we have.
--   92449/95026 Blight No More: Forgotten Soldier 249247 (we had 1, 48 added) and Fleshflay Ravener 249228 (1, 48 added).
--   93584 Cult Closure: Blackthorne Cultist 249551 (3, 140 added). 97009 Maerion's Misery: Defiling Hound 249230 (1, 136 added).
-- Three quest objects our world did not have at all, with their live record (Data from Efficient Games, https://efficient.games,
-- CC BY 4.0, github.com/JIVESCORP/eg-link-output-wowf gameobjects; changed: converted to our tables) and spawned the same way:
--   96252 Tarnished Treasures: Tarnished Highfeather Bangle 650902 (7). 96957 Bone Sweet Bone: Sun-Bleached Bonepile 656518 (24).
--   92609/95027 Feathers in Flight: Hyjal Owl Nest 577746 (11).
-- Guids 48168000-48168371 (creatures) and 48168400-48168441 (objects). Safe to run again.

DELETE FROM `gameobject_template` WHERE `entry`=650902;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (650902,3,124842,'Tarnished Highfeather Bangle','','','',0.6,4088,140813,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4097,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71091);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=650902;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (650902,0,273164,71091);
DELETE FROM `gameobject_loot_template` WHERE `Entry`=140813;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (140813,0,273164,100,1,1,0,1,1,'Tarnished Highfeather Bangle');
DELETE FROM `gameobject_template` WHERE `entry`=656518;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (656518,3,125135,'Sun-Bleached Bonepile','','','',0.8,4088,141719,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4097,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71091);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=656518;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (656518,0,275927,71091);
DELETE FROM `gameobject_loot_template` WHERE `Entry`=141719;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (141719,0,275927,100,1,1,0,1,1,'Sun-Bleached Bonepile');
DELETE FROM `gameobject_template` WHERE `entry`=577746;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (577746,3,90543,'Hyjal Owl Nest','','','',0.75,4088,144881,60,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4097,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71091);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=577746;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (577746,0,253341,71091);
DELETE FROM `gameobject_loot_template` WHERE `Entry`=144881;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (144881,0,253341,100,1,1,0,1,1,'Hyjal Owl Nest');

DELETE FROM `creature` WHERE `guid` BETWEEN 48168000 AND 48168399;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48168000,249247,1,0,0,'0',0,0,0,-1,0,0,4865.1,-1566.2,1332.38,1.22,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 18.4,62.1)
(48168001,249247,1,0,0,'0',0,0,0,-1,0,0,4909.4,-1635.4,1321.26,2.44,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 20.4,60.2)
(48168002,249247,1,0,0,'0',0,0,0,-1,0,0,4918.8,-1645.8,1324.02,0.26,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 20.7,59.8)
(48168003,249247,1,0,0,'0',0,0,0,-1,0,0,4930.4,-1649.3,1327.86,5.86,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 20.8,59.3)
(48168004,249247,1,0,0,'0',0,0,0,-1,0,0,4981.5,-1666.6,1339.06,0.72,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 21.3,57.1)
(48168005,249247,1,0,0,'0',0,0,0,-1,0,0,4972.3,-1673.5,1338.52,1.23,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 21.5,57.5)
(48168006,249247,1,0,0,'0',0,0,0,-1,0,0,4997.9,-1690.8,1331.96,4.49,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.0,56.4)
(48168007,249247,1,0,0,'0',0,0,0,-1,0,0,5053.6,-1697.7,1320.83,3.77,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.2,54.0)
(48168008,249247,1,0,0,'0',0,0,0,-1,0,0,5023.5,-1697.7,1323.77,1.04,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.2,55.3)
(48168009,249247,1,0,0,'0',0,0,0,-1,0,0,5088.5,-1701.2,1328.23,2.07,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.3,52.5)
(48168010,249247,1,0,0,'0',0,0,0,-1,0,0,5132.6,-1704.7,1336.08,5.36,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.4,50.6)
(48168011,249247,1,0,0,'0',0,0,0,-1,0,0,5111.7,-1708.1,1331.19,3.72,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.5,51.5)
(48168012,249247,1,0,0,'0',0,0,0,-1,0,0,5142.0,-1711.6,1334.94,6.2,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.6,50.2)
(48168013,249247,1,0,0,'0',0,0,0,-1,0,0,5011.9,-1711.6,1323.92,1.64,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.6,55.8)
(48168014,249247,1,0,0,'0',0,0,0,-1,0,0,5230.2,-1718.5,1349.91,3.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 22.8,46.4)
(48168015,249247,1,0,0,'0',0,0,0,-1,0,0,5037.5,-1725.4,1321.69,1.44,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 23.0,54.7)
(48168016,249247,1,0,0,'0',0,0,0,-1,0,0,5160.6,-1728.9,1336.53,3.63,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 23.1,49.4)
(48168017,249247,1,0,0,'0',0,0,0,-1,0,0,5067.7,-1735.8,1327.2,1.51,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 23.3,53.4)
(48168018,249247,1,0,0,'0',0,0,0,-1,0,0,5218.7,-1739.3,1343.85,1.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 23.4,46.9)
(48168019,249247,1,0,0,'0',0,0,0,-1,0,0,5049.2,-1749.6,1321.7,2.43,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 23.7,54.2)
(48168020,249247,1,0,0,'0',0,0,0,-1,0,0,5163.0,-1753.1,1336.68,4.72,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 23.8,49.3)
(48168021,249247,1,0,0,'0',0,0,0,-1,0,0,5137.5,-1773.9,1337.17,2.27,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 24.4,50.4)
(48168022,249247,1,0,0,'0',0,0,0,-1,0,0,5100.4,-1773.9,1322.84,2.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 24.4,52.0)
(48168023,249247,1,0,0,'0',0,0,0,-1,0,0,5146.8,-1780.8,1336.98,5.43,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 24.6,50.0)
(48168024,249247,1,0,0,'0',0,0,0,-1,0,0,5121.3,-1787.7,1335.8,5.05,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 24.8,51.1)
(48168025,249247,1,0,0,'0',0,0,0,-1,0,0,5107.4,-1791.2,1331.39,5.44,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 24.9,51.7)
(48168026,249247,1,0,0,'0',0,0,0,-1,0,0,5042.4,-1794.6,1323.57,0.33,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 25.0,54.5)
(48168027,249247,1,0,0,'0',0,0,0,-1,0,0,5044.7,-1805.0,1324.39,2.97,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 25.3,54.4)
(48168028,249247,1,0,0,'0',0,0,0,-1,0,0,5114.4,-1815.4,1335.89,5.79,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 25.6,51.4)
(48168029,249247,1,0,0,'0',0,0,0,-1,0,0,5037.8,-1822.3,1323.13,3.96,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 25.8,54.7)
(48168030,249247,1,0,0,'0',0,0,0,-1,0,0,5100.6,-1829.2,1332.3,1.34,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.0,52.0)
(48168031,249247,1,0,0,'0',0,0,0,-1,0,0,5072.7,-1836.1,1332.45,5.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.2,53.2)
(48168032,249247,1,0,0,'0',0,0,0,-1,0,0,4975.2,-1836.1,1321.16,4.74,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.2,57.4)
(48168033,249247,1,0,0,'0',0,0,0,-1,0,0,4938.0,-1839.6,1321.5,2.84,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.3,59.0)
(48168034,249247,1,0,0,'0',0,0,0,-1,0,0,4914.8,-1839.6,1324.27,3.6,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.3,60.0)
(48168035,249247,1,0,0,'0',0,0,0,-1,0,0,4905.5,-1849.9,1318.52,1.93,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.6,60.4)
(48168036,249247,1,0,0,'0',0,0,0,-1,0,0,4854.4,-1849.9,1300.6,2.79,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.6,62.6)
(48168037,249247,1,0,0,'0',0,0,0,-1,0,0,5010.1,-1853.4,1327.06,3.86,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 26.7,55.9)
(48168038,249247,1,0,0,'0',0,0,0,-1,0,0,4982.2,-1863.8,1324.64,5.99,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.0,57.1)
(48168039,249247,1,0,0,'0',0,0,0,-1,0,0,5072.8,-1867.3,1345.06,1.34,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.1,53.2)
(48168040,249247,1,0,0,'0',0,0,0,-1,0,0,5040.3,-1867.3,1331.72,5.5,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.1,54.6)
(48168041,249247,1,0,0,'0',0,0,0,-1,0,0,5093.7,-1870.7,1352.44,5.7,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.2,52.3)
(48168042,249247,1,0,0,'0',0,0,0,-1,0,0,4863.8,-1870.7,1313.25,2.6,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.2,62.2)
(48168043,249247,1,0,0,'0',0,0,0,-1,0,0,4961.4,-1874.2,1322.97,0.81,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.3,58.0)
(48168044,249247,1,0,0,'0',0,0,0,-1,0,0,4947.4,-1877.6,1321.31,4.4,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.4,58.6)
(48168045,249247,1,0,0,'0',0,0,0,-1,0,0,5121.6,-1881.1,1360.17,0.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.5,51.1)
(48168046,249247,1,0,0,'0',0,0,0,-1,0,0,5107.7,-1881.1,1356.26,4.48,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.5,51.7)
(48168047,249247,1,0,0,'0',0,0,0,-1,0,0,4954.4,-1884.6,1323.29,4.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Forgotten Soldier (Wowhead 27.6,58.3)
(48168048,249228,1,0,0,'0',0,0,0,-1,0,0,4874.4,-1580.0,1326.73,1.25,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 18.8,61.7)
(48168049,249228,1,0,0,'0',0,0,0,-1,0,0,4914.2,-1656.2,1326.05,5.32,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 21.0,60.0)
(48168050,249228,1,0,0,'0',0,0,0,-1,0,0,4935.1,-1659.6,1331.84,2.97,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 21.1,59.1)
(48168051,249228,1,0,0,'0',0,0,0,-1,0,0,4962.9,-1663.1,1338.27,0.7,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 21.2,57.9)
(48168052,249228,1,0,0,'0',0,0,0,-1,0,0,5116.3,-1677.0,1340.12,0.66,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 21.6,51.3)
(48168053,249228,1,0,0,'0',0,0,0,-1,0,0,5081.5,-1683.9,1327.97,2.29,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 21.8,52.8)
(48168054,249228,1,0,0,'0',0,0,0,-1,0,0,4990.9,-1683.9,1334.41,0.26,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 21.8,56.7)
(48168055,249228,1,0,0,'0',0,0,0,-1,0,0,5158.1,-1690.8,1354.54,3.35,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.0,49.5)
(48168056,249228,1,0,0,'0',0,0,0,-1,0,0,5030.4,-1690.8,1324.63,2.2,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.0,55.0)
(48168057,249228,1,0,0,'0',0,0,0,-1,0,0,5004.8,-1690.8,1330.33,3.27,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.0,56.1)
(48168058,249228,1,0,0,'0',0,0,0,-1,0,0,5162.8,-1697.7,1348.64,2.92,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.2,49.3)
(48168059,249228,1,0,0,'0',0,0,0,-1,0,0,5100.1,-1704.6,1328.88,4.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.4,52.0)
(48168060,249228,1,0,0,'0',0,0,0,-1,0,0,5044.4,-1704.6,1320.92,3.03,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.4,54.4)
(48168061,249228,1,0,0,'0',0,0,0,-1,0,0,5116.4,-1711.6,1331.71,4.36,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.6,51.3)
(48168062,249228,1,0,0,'0',0,0,0,-1,0,0,5076.9,-1711.6,1328.76,1.22,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.6,53.0)
(48168063,249228,1,0,0,'0',0,0,0,-1,0,0,5244.2,-1718.5,1358.79,5.92,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.8,45.8)
(48168064,249228,1,0,0,'0',0,0,0,-1,0,0,5188.4,-1722.0,1339.23,4.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.9,48.2)
(48168065,249228,1,0,0,'0',0,0,0,-1,0,0,5044.4,-1721.9,1321.76,4.75,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 22.9,54.4)
(48168066,249228,1,0,0,'0',0,0,0,-1,0,0,5167.6,-1728.9,1336.63,5.64,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.1,49.1)
(48168067,249228,1,0,0,'0',0,0,0,-1,0,0,4981.8,-1728.9,1342.63,0.69,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.1,57.1)
(48168068,249228,1,0,0,'0',0,0,0,-1,0,0,5016.6,-1732.3,1322.26,5.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.2,55.6)
(48168069,249228,1,0,0,'0',0,0,0,-1,0,0,5225.6,-1735.8,1345.67,0.52,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.3,46.6)
(48168070,249228,1,0,0,'0',0,0,0,-1,0,0,5151.3,-1739.3,1335.32,5.57,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.4,49.8)
(48168071,249228,1,0,0,'0',0,0,0,-1,0,0,5165.3,-1742.7,1337.36,2.44,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.5,49.2)
(48168072,249228,1,0,0,'0',0,0,0,-1,0,0,5025.9,-1746.2,1321.92,2.47,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.6,55.2)
(48168073,249228,1,0,0,'0',0,0,0,-1,0,0,4988.8,-1753.1,1339.48,2.07,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.8,56.8)
(48168074,249228,1,0,0,'0',0,0,0,-1,0,0,5081.7,-1756.6,1321.64,4.07,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 23.9,52.8)
(48168075,249228,1,0,0,'0',0,0,0,-1,0,0,5144.5,-1770.4,1337.2,0.04,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 24.3,50.1)
(48168076,249228,1,0,0,'0',0,0,0,-1,0,0,5016.7,-1770.4,1323.12,1.48,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 24.3,55.6)
(48168077,249228,1,0,0,'0',0,0,0,-1,0,0,5142.2,-1784.2,1336.98,4.12,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 24.7,50.2)
(48168078,249228,1,0,0,'0',0,0,0,-1,0,0,5091.1,-1794.6,1327.9,1.48,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.0,52.4)
(48168079,249228,1,0,0,'0',0,0,0,-1,0,0,5063.3,-1794.6,1328.59,1.34,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.0,53.6)
(48168080,249228,1,0,0,'0',0,0,0,-1,0,0,5135.3,-1805.0,1348.51,4.7,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.3,50.5)
(48168081,249228,1,0,0,'0',0,0,0,-1,0,0,5000.6,-1805.0,1321.88,1.52,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.3,56.3)
(48168082,249228,1,0,0,'0',0,0,0,-1,0,0,5079.6,-1808.5,1328.45,1.26,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.4,52.9)
(48168083,249228,1,0,0,'0',0,0,0,-1,0,0,5035.4,-1808.4,1322.76,3.69,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.4,54.8)
(48168084,249228,1,0,0,'0',0,0,0,-1,0,0,5133.0,-1815.4,1345.28,4.79,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.6,50.6)
(48168085,249228,1,0,0,'0',0,0,0,-1,0,0,4910.1,-1822.3,1331.66,0.1,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 25.8,60.2)
(48168086,249228,1,0,0,'0',0,0,0,-1,0,0,4998.4,-1829.2,1322.33,3.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.0,56.4)
(48168087,249228,1,0,0,'0',0,0,0,-1,0,0,4963.5,-1832.7,1319.92,5.42,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.1,57.9)
(48168088,249228,1,0,0,'0',0,0,0,-1,0,0,5093.6,-1836.1,1333.0,5.54,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.2,52.3)
(48168089,249228,1,0,0,'0',0,0,0,-1,0,0,5068.1,-1839.6,1333.04,1.66,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.3,53.4)
(48168090,249228,1,0,0,'0',0,0,0,-1,0,0,5054.1,-1839.6,1331.12,5.47,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.3,54.0)
(48168091,249228,1,0,0,'0',0,0,0,-1,0,0,4991.4,-1843.0,1323.82,6.25,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.4,56.7)
(48168092,249228,1,0,0,'0',0,0,0,-1,0,0,5063.4,-1846.5,1334.11,4.37,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.5,53.6)
(48168093,249228,1,0,0,'0',0,0,0,-1,0,0,4996.1,-1853.4,1325.07,3.05,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 26.7,56.5)
(48168094,249228,1,0,0,'0',0,0,0,-1,0,0,5010.1,-1867.3,1328.2,2.03,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 27.1,55.9)
(48168095,249228,1,0,0,'0',0,0,0,-1,0,0,5021.8,-1877.7,1334.19,1.19,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Fleshflay Ravener (Wowhead 27.4,55.4)
(48168096,249551,1,0,0,'0',0,0,0,-1,0,0,5707.2,-3313.8,1592.37,5.52,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 68.9,26.1)
(48168097,249551,1,0,0,'0',0,0,0,-1,0,0,5663.1,-3320.7,1591.19,3.52,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 69.1,28.0)
(48168098,249551,1,0,0,'0',0,0,0,-1,0,0,5193.9,-3320.6,1643.85,3.86,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 69.1,48.2)
(48168099,249551,1,0,0,'0',0,0,0,-1,0,0,5744.4,-3327.6,1603.22,3.13,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 69.3,24.5)
(48168100,249551,1,0,0,'0',0,0,0,-1,0,0,5642.2,-3331.1,1596.36,0.7,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 69.4,28.9)
(48168101,249551,1,0,0,'0',0,0,0,-1,0,0,5170.8,-3331.0,1640.16,0.18,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 69.4,49.2)
(48168102,249551,1,0,0,'0',0,0,0,-1,0,0,5574.9,-3338.0,1582.81,6.02,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 69.6,31.8)
(48168103,249551,1,0,0,'0',0,0,0,-1,0,0,5756.1,-3348.4,1601.55,3.6,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 69.9,24.0)
(48168104,249551,1,0,0,'0',0,0,0,-1,0,0,5730.6,-3358.8,1597.46,3.46,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.2,25.1)
(48168105,249551,1,0,0,'0',0,0,0,-1,0,0,5166.2,-3358.7,1634.16,5.48,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.2,49.4)
(48168106,249551,1,0,0,'0',0,0,0,-1,0,0,5526.2,-3362.2,1576.27,0.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.3,33.9)
(48168107,249551,1,0,0,'0',0,0,0,-1,0,0,5500.7,-3365.7,1580.62,5.16,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.4,35.0)
(48168108,249551,1,0,0,'0',0,0,0,-1,0,0,5161.6,-3365.6,1631.87,1.87,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.4,49.6)
(48168109,249551,1,0,0,'0',0,0,0,-1,0,0,5695.8,-3369.2,1592.96,0.78,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.5,26.6)
(48168110,249551,1,0,0,'0',0,0,0,-1,0,0,5489.1,-3369.1,1583.01,0.6,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.5,35.5)
(48168111,249551,1,0,0,'0',0,0,0,-1,0,0,5535.5,-3372.6,1575.03,4.36,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.6,33.5)
(48168112,249551,1,0,0,'0',0,0,0,-1,0,0,5716.7,-3376.1,1593.99,2.63,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.7,25.7)
(48168113,249551,1,0,0,'0',0,0,0,-1,0,0,5173.2,-3379.5,1629.24,4.72,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.8,49.1)
(48168114,249551,1,0,0,'0',0,0,0,-1,0,0,5133.8,-3379.4,1631.99,3.7,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.8,50.8)
(48168115,249551,1,0,0,'0',0,0,0,-1,0,0,5542.5,-3383.0,1573.94,3.69,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 70.9,33.2)
(48168116,249551,1,0,0,'0',0,0,0,-1,0,0,5661.0,-3386.5,1587.78,3.69,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 71.0,28.1)
(48168117,249551,1,0,0,'0',0,0,0,-1,0,0,5196.5,-3386.4,1630.42,1.7,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 71.0,48.1)
(48168118,249551,1,0,0,'0',0,0,0,-1,0,0,5726.1,-3400.3,1591.92,3.77,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 71.4,25.3)
(48168119,249551,1,0,0,'0',0,0,0,-1,0,0,5435.8,-3400.3,1570.72,5.86,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 71.4,37.8)
(48168120,249551,1,0,0,'0',0,0,0,-1,0,0,5554.2,-3410.7,1573.63,1.2,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 71.7,32.7)
(48168121,249551,1,0,0,'0',0,0,0,-1,0,0,5219.8,-3417.5,1600.4,1.74,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 71.9,47.1)
(48168122,249551,1,0,0,'0',0,0,0,-1,0,0,5203.6,-3417.5,1617.17,0.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 71.9,47.8)
(48168123,249551,1,0,0,'0',0,0,0,-1,0,0,5707.6,-3421.1,1589.67,0.36,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.0,26.1)
(48168124,249551,1,0,0,'0',0,0,0,-1,0,0,5447.4,-3421.0,1564.26,4.0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.0,37.3)
(48168125,249551,1,0,0,'0',0,0,0,-1,0,0,5621.6,-3424.5,1584.04,4.4,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.1,29.8)
(48168126,249551,1,0,0,'0',0,0,0,-1,0,0,5368.5,-3424.5,1587.63,1.02,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.1,40.7)
(48168127,249551,1,0,0,'0',0,0,0,-1,0,0,5596.1,-3428.0,1578.59,2.76,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.2,30.9)
(48168128,249551,1,0,0,'0',0,0,0,-1,0,0,5301.1,-3427.9,1570.96,5.61,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.2,43.6)
(48168129,249551,1,0,0,'0',0,0,0,-1,0,0,5570.6,-3434.9,1576.17,2.64,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.4,32.0)
(48168130,249551,1,0,0,'0',0,0,0,-1,0,0,5466.1,-3438.3,1559.54,4.89,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.5,36.5)
(48168131,249551,1,0,0,'0',0,0,0,-1,0,0,5668.2,-3441.8,1587.23,5.75,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.6,27.8)
(48168132,249551,1,0,0,'0',0,0,0,-1,0,0,5561.3,-3441.8,1573.5,1.56,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.6,32.4)
(48168133,249551,1,0,0,'0',0,0,0,-1,0,0,5422.0,-3441.8,1559.55,4.4,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.6,38.4)
(48168134,249551,1,0,0,'0',0,0,0,-1,0,0,5285.0,-3448.7,1570.97,6.02,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.8,44.3)
(48168135,249551,1,0,0,'0',0,0,0,-1,0,0,5273.4,-3452.1,1571.6,4.22,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.9,44.8)
(48168136,249551,1,0,0,'0',0,0,0,-1,0,0,5226.9,-3452.1,1597.47,6.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 72.9,46.8)
(48168137,249551,1,0,0,'0',0,0,0,-1,0,0,5380.2,-3455.6,1563.37,5.99,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.0,40.2)
(48168138,249551,1,0,0,'0',0,0,0,-1,0,0,5333.8,-3455.6,1572.06,3.96,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.0,42.2)
(48168139,249551,1,0,0,'0',0,0,0,-1,0,0,5724.0,-3459.1,1594.53,6.13,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.1,25.4)
(48168140,249551,1,0,0,'0',0,0,0,-1,0,0,5519.6,-3459.1,1561.3,2.23,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.1,34.2)
(48168141,249551,1,0,0,'0',0,0,0,-1,0,0,5405.8,-3459.1,1557.8,4.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.1,39.1)
(48168142,249551,1,0,0,'0',0,0,0,-1,0,0,5354.7,-3459.1,1570.63,5.18,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.1,41.3)
(48168143,249551,1,0,0,'0',0,0,0,-1,0,0,5308.2,-3459.1,1573.19,5.64,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.1,43.3)
(48168144,249551,1,0,0,'0',0,0,0,-1,0,0,5240.9,-3462.5,1591.9,1.13,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.2,46.2)
(48168145,249551,1,0,0,'0',0,0,0,-1,0,0,5717.0,-3466.1,1595.15,5.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.3,25.7)
(48168146,249551,1,0,0,'0',0,0,0,-1,0,0,5698.4,-3469.5,1591.04,1.32,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.4,26.5)
(48168147,249551,1,0,0,'0',0,0,0,-1,0,0,5593.9,-3469.5,1579.0,4.55,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.4,31.0)
(48168148,249551,1,0,0,'0',0,0,0,-1,0,0,5503.4,-3469.5,1551.77,3.03,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.4,34.9)
(48168149,249551,1,0,0,'0',0,0,0,-1,0,0,5686.9,-3476.4,1588.46,1.31,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.6,27.0)
(48168150,249551,1,0,0,'0',0,0,0,-1,0,0,5531.2,-3476.4,1561.08,2.63,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.6,33.7)
(48168151,249551,1,0,0,'0',0,0,0,-1,0,0,5364.0,-3476.4,1568.91,6.1,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.6,40.9)
(48168152,249551,1,0,0,'0',0,0,0,-1,0,0,5470.9,-3479.9,1458.56,0.79,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.7,36.3)
(48168153,249551,1,0,0,'0',0,0,0,-1,0,0,5675.3,-3483.3,1587.32,2.39,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.8,27.5)
(48168154,249551,1,0,0,'0',0,0,0,-1,0,0,5635.8,-3483.3,1584.02,0.97,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 73.8,29.2)
(48168155,249551,1,0,0,'0',0,0,0,-1,0,0,5610.3,-3490.3,1581.08,4.16,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.0,30.3)
(48168156,249551,1,0,0,'0',0,0,0,-1,0,0,5389.6,-3490.2,1554.19,0.66,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.0,39.8)
(48168157,249551,1,0,0,'0',0,0,0,-1,0,0,5252.6,-3493.7,1594.53,5.85,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.1,45.7)
(48168158,249551,1,0,0,'0',0,0,0,-1,0,0,5700.9,-3497.2,1597.09,5.95,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.2,26.4)
(48168159,249551,1,0,0,'0',0,0,0,-1,0,0,5573.1,-3497.2,1572.55,5.09,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.2,31.9)
(48168160,249551,1,0,0,'0',0,0,0,-1,0,0,5308.4,-3497.1,1577.07,1.3,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.2,43.3)
(48168161,249551,1,0,0,'0',0,0,0,-1,0,0,5549.9,-3500.6,1566.43,3.19,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.3,32.9)
(48168162,249551,1,0,0,'0',0,0,0,-1,0,0,5419.8,-3500.6,1487.82,0.44,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.3,38.5)
(48168163,249551,1,0,0,'0',0,0,0,-1,0,0,5350.2,-3500.6,1571.59,6.14,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.3,41.5)
(48168164,249551,1,0,0,'0',0,0,0,-1,0,0,5266.6,-3507.5,1593.5,1.18,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.5,45.1)
(48168165,249551,1,0,0,'0',0,0,0,-1,0,0,5638.2,-3511.0,1586.6,6.26,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.6,29.1)
(48168166,249551,1,0,0,'0',0,0,0,-1,0,0,5682.3,-3514.5,1603.34,4.25,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.7,27.2)
(48168167,249551,1,0,0,'0',0,0,0,-1,0,0,5234.1,-3514.4,1594.69,0.42,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.7,46.5)
(48168168,249551,1,0,0,'0',0,0,0,-1,0,0,5668.4,-3518.0,1593.92,4.22,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.8,27.8)
(48168169,249551,1,0,0,'0',0,0,0,-1,0,0,5491.9,-3521.4,1526.91,5.31,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 74.9,35.4)
(48168170,249551,1,0,0,'0',0,0,0,-1,0,0,5568.6,-3524.9,1571.33,2.65,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.0,32.1)
(48168171,249551,1,0,0,'0',0,0,0,-1,0,0,5329.4,-3524.8,1576.07,3.01,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.0,42.4)
(48168172,249551,1,0,0,'0',0,0,0,-1,0,0,5255.0,-3524.8,1593.69,4.3,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.0,45.6)
(48168173,249551,1,0,0,'0',0,0,0,-1,0,0,5468.7,-3531.8,1465.77,6.11,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.2,36.4)
(48168174,249551,1,0,0,'0',0,0,0,-1,0,0,5366.5,-3531.7,1567.06,5.91,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.2,40.8)
(48168175,249551,1,0,0,'0',0,0,0,-1,0,0,5392.1,-3538.7,1564.22,6.2,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.4,39.7)
(48168176,249551,1,0,0,'0',0,0,0,-1,0,0,5322.4,-3538.7,1578.0,3.57,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.4,42.7)
(48168177,249551,1,0,0,'0',0,0,0,-1,0,0,5257.4,-3542.1,1593.93,0.37,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.5,45.5)
(48168178,249551,1,0,0,'0',0,0,0,-1,0,0,5552.4,-3545.6,1570.21,4.17,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.6,32.8)
(48168179,249551,1,0,0,'0',0,0,0,-1,0,0,5415.4,-3549.1,1555.95,1.77,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.7,38.7)
(48168180,249551,1,0,0,'0',0,0,0,-1,0,0,5262.1,-3552.5,1593.86,3.13,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.8,45.3)
(48168181,249551,1,0,0,'0',0,0,0,-1,0,0,5336.4,-3556.0,1576.66,0.33,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 75.9,42.1)
(48168182,249551,1,0,0,'0',0,0,0,-1,0,0,5561.7,-3559.5,1572.22,1.42,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.0,32.4)
(48168183,249551,1,0,0,'0',0,0,0,-1,0,0,5306.3,-3562.9,1589.05,5.72,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.1,43.4)
(48168184,249551,1,0,0,'0',0,0,0,-1,0,0,5608.2,-3566.4,1587.37,4.82,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.2,30.4)
(48168185,249551,1,0,0,'0',0,0,0,-1,0,0,5636.1,-3569.9,1599.66,2.46,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.3,29.2)
(48168186,249551,1,0,0,'0',0,0,0,-1,0,0,5529.2,-3569.8,1572.22,1.73,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.3,33.8)
(48168187,249551,1,0,0,'0',0,0,0,-1,0,0,5376.0,-3569.8,1570.74,5.02,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.3,40.4)
(48168188,249551,1,0,0,'0',0,0,0,-1,0,0,5301.6,-3569.8,1592.14,3.35,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.3,43.6)
(48168189,249551,1,0,0,'0',0,0,0,-1,0,0,5594.3,-3573.3,1581.44,4.75,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.4,31.0)
(48168190,249551,1,0,0,'0',0,0,0,-1,0,0,5436.4,-3573.3,1541.05,2.08,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.4,37.8)
(48168191,249551,1,0,0,'0',0,0,0,-1,0,0,5290.1,-3580.2,1594.07,6.05,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.6,44.1)
(48168192,249551,1,0,0,'0',0,0,0,-1,0,0,5571.1,-3587.1,1574.95,3.06,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.8,32.0)
(48168193,249551,1,0,0,'0',0,0,0,-1,0,0,5234.3,-3587.1,1604.07,5.32,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.8,46.5)
(48168194,249551,1,0,0,'0',0,0,0,-1,0,0,5657.1,-3590.6,1629.04,5.68,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.9,28.3)
(48168195,249551,1,0,0,'0',0,0,0,-1,0,0,5545.6,-3590.6,1570.97,5.77,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 76.9,33.1)
(48168196,249551,1,0,0,'0',0,0,0,-1,0,0,5527.0,-3594.1,1570.63,5.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.0,33.9)
(48168197,249551,1,0,0,'0',0,0,0,-1,0,0,5269.2,-3594.0,1594.09,5.09,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.0,45.0)
(48168198,249551,1,0,0,'0',0,0,0,-1,0,0,5513.1,-3601.0,1571.75,1.99,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.2,34.5)
(48168199,249551,1,0,0,'0',0,0,0,-1,0,0,5487.5,-3601.0,1572.23,2.8,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.2,35.6)
(48168200,249551,1,0,0,'0',0,0,0,-1,0,0,5232.1,-3611.3,1605.15,3.78,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.5,46.6)
(48168201,249551,1,0,0,'0',0,0,0,-1,0,0,5541.0,-3614.8,1577.87,4.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.6,33.3)
(48168202,249551,1,0,0,'0',0,0,0,-1,0,0,5499.2,-3614.8,1572.8,6.05,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.6,35.1)
(48168203,249551,1,0,0,'0',0,0,0,-1,0,0,5480.6,-3618.3,1572.55,5.07,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.7,35.9)
(48168204,249551,1,0,0,'0',0,0,0,-1,0,0,5455.1,-3625.2,1568.41,3.48,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.9,37.0)
(48168205,249551,1,0,0,'0',0,0,0,-1,0,0,5392.4,-3625.2,1561.21,4.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 77.9,39.7)
(48168206,249551,1,0,0,'0',0,0,0,-1,0,0,5603.8,-3628.7,1597.14,1.96,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 78.0,30.6)
(48168207,249551,1,0,0,'0',0,0,0,-1,0,0,5260.0,-3628.6,1588.65,5.45,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 78.0,45.4)
(48168208,249551,1,0,0,'0',0,0,0,-1,0,0,5371.5,-3632.1,1560.46,5.9,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 78.1,40.6)
(48168209,249551,1,0,0,'0',0,0,0,-1,0,0,5531.8,-3639.0,1587.44,3.49,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 78.3,33.7)
(48168210,249551,1,0,0,'0',0,0,0,-1,0,0,5220.6,-3649.4,1579.18,0.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 78.6,47.1)
(48168211,249551,1,0,0,'0',0,0,0,-1,0,0,5420.4,-3670.2,1592.6,1.23,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.2,38.5)
(48168212,249551,1,0,0,'0',0,0,0,-1,0,0,5271.8,-3670.1,1593.34,2.65,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.2,44.9)
(48168213,249551,1,0,0,'0',0,0,0,-1,0,0,5390.2,-3673.6,1593.85,4.05,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.3,39.8)
(48168214,249551,1,0,0,'0',0,0,0,-1,0,0,5673.6,-3677.1,1633.0,0.52,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.4,27.6)
(48168215,249551,1,0,0,'0',0,0,0,-1,0,0,5520.3,-3677.1,1594.41,2.66,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.4,34.2)
(48168216,249551,1,0,0,'0',0,0,0,-1,0,0,5453.0,-3677.1,1588.56,3.29,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.4,37.1)
(48168217,249551,1,0,0,'0',0,0,0,-1,0,0,5429.7,-3677.1,1597.99,4.78,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.4,38.1)
(48168218,249551,1,0,0,'0',0,0,0,-1,0,0,5343.8,-3677.1,1593.87,0.1,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.4,41.8)
(48168219,249551,1,0,0,'0',0,0,0,-1,0,0,5313.6,-3677.1,1593.45,2.96,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.4,43.1)
(48168220,249551,1,0,0,'0',0,0,0,-1,0,0,5295.0,-3677.1,1593.69,3.78,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.4,43.9)
(48168221,249551,1,0,0,'0',0,0,0,-1,0,0,5355.4,-3680.5,1593.75,0.93,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.5,41.3)
(48168222,249551,1,0,0,'0',0,0,0,-1,0,0,5425.1,-3684.0,1600.65,4.9,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.6,38.3)
(48168223,249551,1,0,0,'0',0,0,0,-1,0,0,5411.2,-3684.0,1596.41,4.09,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.6,38.9)
(48168224,249551,1,0,0,'0',0,0,0,-1,0,0,5662.0,-3691.0,1628.3,3.49,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.8,28.1)
(48168225,249551,1,0,0,'0',0,0,0,-1,0,0,5378.7,-3694.4,1593.45,4.94,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 79.9,40.3)
(48168226,249551,1,0,0,'0',0,0,0,-1,0,0,5627.2,-3697.9,1616.18,4.82,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 80.0,29.6)
(48168227,249551,1,0,0,'0',0,0,0,-1,0,0,5450.8,-3722.1,1593.47,1.87,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 80.7,37.2)
(48168228,249551,1,0,0,'0',0,0,0,-1,0,0,5411.3,-3722.1,1593.7,0.16,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 80.7,38.9)
(48168229,249551,1,0,0,'0',0,0,0,-1,0,0,5313.8,-3722.1,1602.97,2.72,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 80.7,43.1)
(48168230,249551,1,0,0,'0',0,0,0,-1,0,0,5680.8,-3732.5,1637.53,5.77,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 81.0,27.3)
(48168231,249551,1,0,0,'0',0,0,0,-1,0,0,5474.1,-3732.5,1593.58,1.85,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 81.0,36.2)
(48168232,249551,1,0,0,'0',0,0,0,-1,0,0,5671.5,-3736.0,1629.16,5.81,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 81.1,27.7)
(48168233,249551,1,0,0,'0',0,0,0,-1,0,0,5641.4,-3760.2,1622.11,4.87,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 81.8,29.0)
(48168234,249551,1,0,0,'0',0,0,0,-1,0,0,5687.9,-3780.9,1641.48,0.29,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 82.4,27.0)
(48168235,249551,1,0,0,'0',0,0,0,-1,0,0,5692.6,-3794.8,1651.72,5.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Blackthorne Cultist (Wowhead 82.8,26.8)
(48168236,249230,1,0,0,'0',0,0,0,-1,0,0,5493.4,-2604.4,1484.44,5.29,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 48.4,35.2)
(48168237,249230,1,0,0,'0',0,0,0,-1,0,0,5484.1,-2604.4,1484.48,3.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 48.4,35.6)
(48168238,249230,1,0,0,'0',0,0,0,-1,0,0,5321.5,-2604.4,1494.02,5.36,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 48.4,42.6)
(48168239,249230,1,0,0,'0',0,0,0,-1,0,0,5321.6,-2614.7,1493.5,1.17,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 48.7,42.6)
(48168240,249230,1,0,0,'0',0,0,0,-1,0,0,5470.3,-2632.1,1481.56,4.27,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 49.2,36.2)
(48168241,249230,1,0,0,'0',0,0,0,-1,0,0,5558.5,-2635.6,1482.58,1.37,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 49.3,32.4)
(48168242,249230,1,0,0,'0',0,0,0,-1,0,0,5488.9,-2635.5,1483.08,2.79,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 49.3,35.4)
(48168243,249230,1,0,0,'0',0,0,0,-1,0,0,5512.1,-2639.0,1480.67,5.9,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 49.4,34.4)
(48168244,249230,1,0,0,'0',0,0,0,-1,0,0,5312.4,-2645.9,1495.18,4.51,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 49.6,43.0)
(48168245,249230,1,0,0,'0',0,0,0,-1,0,0,5502.9,-2652.8,1480.81,0.34,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 49.8,34.8)
(48168246,249230,1,0,0,'0',0,0,0,-1,0,0,5300.8,-2656.3,1493.54,5.64,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 49.9,43.5)
(48168247,249230,1,0,0,'0',0,0,0,-1,0,0,5516.8,-2659.8,1480.47,4.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.0,34.2)
(48168248,249230,1,0,0,'0',0,0,0,-1,0,0,5475.0,-2659.8,1483.43,3.48,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.0,36.0)
(48168249,249230,1,0,0,'0',0,0,0,-1,0,0,5535.4,-2666.7,1478.86,0.33,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.2,33.4)
(48168250,249230,1,0,0,'0',0,0,0,-1,0,0,5598.1,-2670.2,1495.57,1.56,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.3,30.7)
(48168251,249230,1,0,0,'0',0,0,0,-1,0,0,5273.0,-2673.6,1501.78,4.57,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.4,44.7)
(48168252,249230,1,0,0,'0',0,0,0,-1,0,0,5484.4,-2684.0,1482.6,3.79,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.7,35.6)
(48168253,249230,1,0,0,'0',0,0,0,-1,0,0,5537.8,-2687.5,1482.51,0.41,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.8,33.3)
(48168254,249230,1,0,0,'0',0,0,0,-1,0,0,5296.3,-2687.4,1497.96,5.99,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 50.8,43.7)
(48168255,249230,1,0,0,'0',0,0,0,-1,0,0,5305.6,-2697.8,1496.81,4.98,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.1,43.3)
(48168256,249230,1,0,0,'0',0,0,0,-1,0,0,5491.4,-2701.3,1486.25,0.71,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.2,35.3)
(48168257,249230,1,0,0,'0',0,0,0,-1,0,0,5582.0,-2708.2,1492.48,3.28,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.4,31.4)
(48168258,249230,1,0,0,'0',0,0,0,-1,0,0,5561.1,-2708.2,1489.68,2.91,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.4,32.3)
(48168259,249230,1,0,0,'0',0,0,0,-1,0,0,5470.6,-2711.7,1487.48,0.01,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.5,36.2)
(48168260,249230,1,0,0,'0',0,0,0,-1,0,0,5442.7,-2715.1,1488.3,4.59,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.6,37.4)
(48168261,249230,1,0,0,'0',0,0,0,-1,0,0,5582.1,-2718.6,1494.1,0.1,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.7,31.4)
(48168262,249230,1,0,0,'0',0,0,0,-1,0,0,5572.8,-2722.1,1492.39,0.95,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.8,31.8)
(48168263,249230,1,0,0,'0',0,0,0,-1,0,0,5298.7,-2722.0,1499.3,4.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.8,43.6)
(48168264,249230,1,0,0,'0',0,0,0,-1,0,0,5326.6,-2725.5,1498.43,1.02,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 51.9,42.4)
(48168265,249230,1,0,0,'0',0,0,0,-1,0,0,5428.8,-2729.0,1491.88,2.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.0,38.0)
(48168266,249230,1,0,0,'0',0,0,0,-1,0,0,5303.4,-2728.9,1499.1,2.03,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.0,43.4)
(48168267,249230,1,0,0,'0',0,0,0,-1,0,0,5496.2,-2732.4,1490.61,4.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.1,35.1)
(48168268,249230,1,0,0,'0',0,0,0,-1,0,0,5403.3,-2742.8,1497.05,2.53,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.4,39.1)
(48168269,249230,1,0,0,'0',0,0,0,-1,0,0,5387.0,-2742.8,1497.26,2.92,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.4,39.8)
(48168270,249230,1,0,0,'0',0,0,0,-1,0,0,5370.8,-2742.8,1496.26,0.99,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.4,40.5)
(48168271,249230,1,0,0,'0',0,0,0,-1,0,0,5412.6,-2746.3,1497.87,2.58,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.5,38.7)
(48168272,249230,1,0,0,'0',0,0,0,-1,0,0,5473.0,-2749.7,1497.81,4.77,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.6,36.1)
(48168273,249230,1,0,0,'0',0,0,0,-1,0,0,5359.2,-2749.7,1500.69,0.98,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.6,41.0)
(48168274,249230,1,0,0,'0',0,0,0,-1,0,0,5375.5,-2753.2,1502.62,1.18,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.7,40.3)
(48168275,249230,1,0,0,'0',0,0,0,-1,0,0,5347.6,-2756.6,1502.78,0.08,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.8,41.5)
(48168276,249230,1,0,0,'0',0,0,0,-1,0,0,5500.9,-2760.1,1499.62,4.84,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 52.9,34.9)
(48168277,249230,1,0,0,'0',0,0,0,-1,0,0,5517.2,-2767.0,1500.65,3.44,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 53.1,34.2)
(48168278,249230,1,0,0,'0',0,0,0,-1,0,0,5501.0,-2784.3,1500.57,4.58,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 53.6,34.9)
(48168279,249230,1,0,0,'0',0,0,0,-1,0,0,5326.8,-2784.3,1511.92,4.47,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 53.6,42.4)
(48168280,249230,1,0,0,'0',0,0,0,-1,0,0,5396.5,-2787.8,1509.95,3.04,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 53.7,39.4)
(48168281,249230,1,0,0,'0',0,0,0,-1,0,0,5384.9,-2794.7,1512.56,0.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 53.9,39.9)
(48168282,249230,1,0,0,'0',0,0,0,-1,0,0,5289.7,-2801.6,1518.12,1.29,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 54.1,44.0)
(48168283,249230,1,0,0,'0',0,0,0,-1,0,0,5308.3,-2812.0,1515.89,5.9,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 54.4,43.2)
(48168284,249230,1,0,0,'0',0,0,0,-1,0,0,5257.2,-2812.0,1527.25,1.0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 54.4,45.4)
(48168285,249230,1,0,0,'0',0,0,0,-1,0,0,5438.4,-2815.5,1514.04,5.04,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 54.5,37.6)
(48168286,249230,1,0,0,'0',0,0,0,-1,0,0,5540.6,-2818.9,1505.73,0.05,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 54.6,33.2)
(48168287,249230,1,0,0,'0',0,0,0,-1,0,0,5489.7,-2874.3,1541.0,2.85,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 56.2,35.4)
(48168288,249230,1,0,0,'0',0,0,0,-1,0,0,5343.4,-2877.7,1523.2,5.42,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 56.3,41.7)
(48168289,249230,1,0,0,'0',0,0,0,-1,0,0,5473.5,-2881.2,1540.19,4.19,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 56.4,36.1)
(48168290,249230,1,0,0,'0',0,0,0,-1,0,0,5515.3,-2884.7,1541.14,0.09,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 56.5,34.3)
(48168291,249230,1,0,0,'0',0,0,0,-1,0,0,5366.6,-2884.7,1529.45,1.84,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 56.5,40.7)
(48168292,249230,1,0,0,'0',0,0,0,-1,0,0,5466.5,-2895.1,1537.32,1.71,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 56.8,36.4)
(48168293,249230,1,0,0,'0',0,0,0,-1,0,0,5343.4,-2895.0,1530.27,4.36,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 56.8,41.7)
(48168294,249230,1,0,0,'0',0,0,0,-1,0,0,5508.4,-2905.4,1539.13,3.53,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 57.1,34.6)
(48168295,249230,1,0,0,'0',0,0,0,-1,0,0,5552.6,-2933.1,1538.22,2.42,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 57.9,32.7)
(48168296,249230,1,0,0,'0',0,0,0,-1,0,0,5489.9,-2936.6,1537.77,2.43,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.0,35.4)
(48168297,249230,1,0,0,'0',0,0,0,-1,0,0,5253.0,-2936.5,1547.36,1.91,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.0,45.6)
(48168298,249230,1,0,0,'0',0,0,0,-1,0,0,5524.8,-2940.1,1537.51,1.46,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.1,33.9)
(48168299,249230,1,0,0,'0',0,0,0,-1,0,0,5654.8,-2943.5,1543.93,0.39,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.2,28.3)
(48168300,249230,1,0,0,'0',0,0,0,-1,0,0,5620.0,-2943.5,1538.67,6.14,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.2,29.8)
(48168301,249230,1,0,0,'0',0,0,0,-1,0,0,5318.1,-2943.5,1538.66,4.69,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.2,42.8)
(48168302,249230,1,0,0,'0',0,0,0,-1,0,0,5452.8,-2947.0,1540.84,4.54,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.3,37.0)
(48168303,249230,1,0,0,'0',0,0,0,-1,0,0,5629.3,-2950.5,1539.9,5.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.4,29.4)
(48168304,249230,1,0,0,'0',0,0,0,-1,0,0,5397.1,-2950.4,1544.3,1.61,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.4,39.4)
(48168305,249230,1,0,0,'0',0,0,0,-1,0,0,5299.5,-2950.4,1541.05,3.78,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.4,43.6)
(48168306,249230,1,0,0,'0',0,0,0,-1,0,0,5650.2,-2957.4,1546.74,4.16,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.6,28.5)
(48168307,249230,1,0,0,'0',0,0,0,-1,0,0,5471.4,-2960.8,1540.54,1.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.7,36.2)
(48168308,249230,1,0,0,'0',0,0,0,-1,0,0,5387.8,-2964.3,1545.14,1.94,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 58.8,39.8)
(48168309,249230,1,0,0,'0',0,0,0,-1,0,0,5615.5,-2978.1,1539.31,5.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.2,30.0)
(48168310,249230,1,0,0,'0',0,0,0,-1,0,0,5501.7,-2981.6,1540.47,2.84,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.3,34.9)
(48168311,249230,1,0,0,'0',0,0,0,-1,0,0,5655.0,-2985.1,1548.77,3.47,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.4,28.3)
(48168312,249230,1,0,0,'0',0,0,0,-1,0,0,5308.9,-2985.0,1546.34,3.13,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.4,43.2)
(48168313,249230,1,0,0,'0',0,0,0,-1,0,0,5648.0,-2992.0,1549.74,2.2,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.6,28.6)
(48168314,249230,1,0,0,'0',0,0,0,-1,0,0,5606.2,-2992.0,1541.71,1.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.6,30.4)
(48168315,249230,1,0,0,'0',0,0,0,-1,0,0,5531.9,-2992.0,1540.12,3.21,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.6,33.6)
(48168316,249230,1,0,0,'0',0,0,0,-1,0,0,5434.4,-2991.9,1552.62,2.92,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.6,37.8)
(48168317,249230,1,0,0,'0',0,0,0,-1,0,0,5383.3,-2991.9,1550.45,2.71,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.6,40.0)
(48168318,249230,1,0,0,'0',0,0,0,-1,0,0,5278.7,-2991.9,1552.14,1.73,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.6,44.5)
(48168319,249230,1,0,0,'0',0,0,0,-1,0,0,5313.6,-2995.4,1548.24,3.48,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.7,43.0)
(48168320,249230,1,0,0,'0',0,0,0,-1,0,0,5209.1,-2995.4,1567.06,3.93,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.7,47.5)
(48168321,249230,1,0,0,'0',0,0,0,-1,0,0,5713.1,-2998.9,1558.76,2.68,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.8,25.8)
(48168322,249230,1,0,0,'0',0,0,0,-1,0,0,5369.3,-2998.9,1549.25,4.28,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.8,40.6)
(48168323,249230,1,0,0,'0',0,0,0,-1,0,0,5327.6,-3002.3,1549.92,4.33,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 59.9,42.4)
(48168324,249230,1,0,0,'0',0,0,0,-1,0,0,5729.4,-3005.8,1561.86,1.35,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.0,25.1)
(48168325,249230,1,0,0,'0',0,0,0,-1,0,0,5541.2,-3005.8,1539.14,5.75,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.0,33.2)
(48168326,249230,1,0,0,'0',0,0,0,-1,0,0,5562.2,-3009.3,1540.69,2.29,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.1,32.3)
(48168327,249230,1,0,0,'0',0,0,0,-1,0,0,5494.8,-3012.7,1547.62,1.76,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.2,35.2)
(48168328,249230,1,0,0,'0',0,0,0,-1,0,0,5478.6,-3012.7,1551.88,0.66,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.2,35.9)
(48168329,249230,1,0,0,'0',0,0,0,-1,0,0,5676.0,-3019.7,1553.29,1.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.4,27.4)
(48168330,249230,1,0,0,'0',0,0,0,-1,0,0,5460.0,-3019.6,1552.37,2.53,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.4,36.7)
(48168331,249230,1,0,0,'0',0,0,0,-1,0,0,5685.3,-3026.6,1555.36,4.85,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.6,27.0)
(48168332,249230,1,0,0,'0',0,0,0,-1,0,0,5441.4,-3026.5,1557.29,4.0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.6,37.5)
(48168333,249230,1,0,0,'0',0,0,0,-1,0,0,5490.2,-3033.5,1557.13,1.57,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.8,35.4)
(48168334,249230,1,0,0,'0',0,0,0,-1,0,0,5529.7,-3036.9,1551.85,2.88,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 60.9,33.7)
(48168335,249230,1,0,0,'0',0,0,0,-1,0,0,5710.9,-3040.4,1564.42,0.71,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.0,25.9)
(48168336,249230,1,0,0,'0',0,0,0,-1,0,0,5211.6,-3040.4,1571.05,2.53,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.0,47.4)
(48168337,249230,1,0,0,'0',0,0,0,-1,0,0,5202.3,-3043.8,1572.74,1.87,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.1,47.8)
(48168338,249230,1,0,0,'0',0,0,0,-1,0,0,5722.5,-3047.4,1565.28,5.0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.2,25.4)
(48168339,249230,1,0,0,'0',0,0,0,-1,0,0,5662.2,-3047.3,1561.51,2.09,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.2,28.0)
(48168340,249230,1,0,0,'0',0,0,0,-1,0,0,5650.6,-3054.3,1559.82,1.68,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.4,28.5)
(48168341,249230,1,0,0,'0',0,0,0,-1,0,0,5583.2,-3054.3,1559.84,5.44,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.4,31.4)
(48168342,249230,1,0,0,'0',0,0,0,-1,0,0,5706.3,-3061.2,1564.52,5.54,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.6,26.1)
(48168343,249230,1,0,0,'0',0,0,0,-1,0,0,5671.5,-3071.6,1564.07,2.2,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 61.9,27.6)
(48168344,249230,1,0,0,'0',0,0,0,-1,0,0,5569.3,-3075.0,1564.86,6.28,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 62.0,32.0)
(48168345,249230,1,0,0,'0',0,0,0,-1,0,0,5690.1,-3082.0,1568.02,1.42,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 62.2,26.8)
(48168346,249230,1,0,0,'0',0,0,0,-1,0,0,5648.3,-3081.9,1565.19,4.26,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 62.2,28.6)
(48168347,249230,1,0,0,'0',0,0,0,-1,0,0,5423.1,-3095.8,1584.13,5.4,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 62.6,38.3)
(48168348,249230,1,0,0,'0',0,0,0,-1,0,0,5662.3,-3102.7,1572.47,0.07,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 62.8,28.0)
(48168349,249230,1,0,0,'0',0,0,0,-1,0,0,5592.7,-3109.6,1568.16,6.1,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.0,31.0)
(48168350,249230,1,0,0,'0',0,0,0,-1,0,0,5564.8,-3109.6,1567.29,1.49,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.0,32.2)
(48168351,249230,1,0,0,'0',0,0,0,-1,0,0,5550.9,-3113.1,1564.63,2.25,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.1,32.8)
(48168352,249230,1,0,0,'0',0,0,0,-1,0,0,5718.1,-3116.6,1580.21,2.37,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.2,25.6)
(48168353,249230,1,0,0,'0',0,0,0,-1,0,0,5632.2,-3116.5,1577.86,2.97,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.2,29.3)
(48168354,249230,1,0,0,'0',0,0,0,-1,0,0,5618.3,-3116.5,1575.08,1.15,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.2,29.9)
(48168355,249230,1,0,0,'0',0,0,0,-1,0,0,5532.4,-3123.5,1562.54,2.88,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.4,33.6)
(48168356,249230,1,0,0,'0',0,0,0,-1,0,0,5590.5,-3133.8,1569.02,4.52,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.7,31.1)
(48168357,249230,1,0,0,'0',0,0,0,-1,0,0,5569.6,-3137.3,1565.99,3.24,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.8,32.0)
(48168358,249230,1,0,0,'0',0,0,0,-1,0,0,5541.7,-3137.3,1562.94,3.12,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.8,33.2)
(48168359,249230,1,0,0,'0',0,0,0,-1,0,0,5516.1,-3137.3,1558.3,5.79,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.8,34.3)
(48168360,249230,1,0,0,'0',0,0,0,-1,0,0,5611.4,-3140.8,1577.61,0.56,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.9,30.2)
(48168361,249230,1,0,0,'0',0,0,0,-1,0,0,5444.2,-3140.7,1576.88,2.35,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.9,37.4)
(48168362,249230,1,0,0,'0',0,0,0,-1,0,0,5397.7,-3140.7,1582.05,6.12,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 63.9,39.4)
(48168363,249230,1,0,0,'0',0,0,0,-1,0,0,5504.6,-3144.2,1561.95,1.91,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 64.0,34.8)
(48168364,249230,1,0,0,'0',0,0,0,-1,0,0,5420.9,-3144.2,1580.33,3.75,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 64.0,38.4)
(48168365,249230,1,0,0,'0',0,0,0,-1,0,0,5479.0,-3154.6,1570.81,2.78,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 64.3,35.9)
(48168366,249230,1,0,0,'0',0,0,0,-1,0,0,5490.7,-3161.5,1577.39,5.77,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 64.5,35.4)
(48168367,249230,1,0,0,'0',0,0,0,-1,0,0,5481.4,-3165.0,1574.96,0.32,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 64.6,35.8)
(48168368,249230,1,0,0,'0',0,0,0,-1,0,0,5444.2,-3165.0,1580.32,2.5,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 64.6,37.4)
(48168369,249230,1,0,0,'0',0,0,0,-1,0,0,5374.6,-3185.7,1597.11,1.1,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 65.2,40.4)
(48168370,249230,1,0,0,'0',0,0,0,-1,0,0,5428.1,-3192.6,1584.65,1.52,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0), -- Defiling Hound (Wowhead 65.4,38.1)
(48168371,249230,1,0,0,'0',0,0,0,-1,0,0,5421.1,-3199.6,1581.95,5.59,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0); -- Defiling Hound (Wowhead 65.6,38.4)

DELETE FROM `gameobject` WHERE `guid` BETWEEN 48168400 AND 48168499;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48168400,650902,1,0,0,'0',0,0,0,-1,5028.5,-2483.2,1442.55,0.59,0,0,0.290740,0.956802,180,255,1,'',NULL,0), -- Tarnished Highfeather Bangle (Wowhead 44.9,55.2)
(48168401,650902,1,0,0,'0',0,0,0,-1,4930.9,-2486.7,1440.12,0.25,0,0,0.124675,0.992198,180,255,1,'',NULL,0), -- Tarnished Highfeather Bangle (Wowhead 45.0,59.4)
(48168402,650902,1,0,0,'0',0,0,0,-1,4931.3,-2580.1,1428.37,2.08,0,0,0.862404,0.506220,180,255,1,'',NULL,0), -- Tarnished Highfeather Bangle (Wowhead 47.7,59.4)
(48168403,650902,1,0,0,'0',0,0,0,-1,4984.8,-2611.2,1424.1,2.12,0,0,0.872355,0.488872,180,255,1,'',NULL,0), -- Tarnished Highfeather Bangle (Wowhead 48.6,57.1)
(48168404,650902,1,0,0,'0',0,0,0,-1,4924.6,-2663.1,1428.43,3.17,0,0,0.999899,-0.014203,180,255,1,'',NULL,0), -- Tarnished Highfeather Bangle (Wowhead 50.1,59.7)
(48168405,650902,1,0,0,'0',0,0,0,-1,4920.2,-2739.3,1430.19,5.52,0,0,0.372399,-0.928073,180,255,1,'',NULL,0), -- Tarnished Highfeather Bangle (Wowhead 52.3,59.9)
(48168406,650902,1,0,0,'0',0,0,0,-1,4906.4,-2770.4,1434.81,4.18,0,0,0.868215,-0.496189,180,255,1,'',NULL,0), -- Tarnished Highfeather Bangle (Wowhead 53.2,60.5)
(48168407,656518,1,0,0,'0',0,0,0,-1,4988.6,-1704.6,1339.6,1.02,0,0,0.488177,0.872745,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 22.4,56.8)
(48168408,656518,1,0,0,'0',0,0,0,-1,5186.1,-1711.6,1340.54,2.94,0,0,0.994924,0.100626,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 22.6,48.3)
(48168409,656518,1,0,0,'0',0,0,0,-1,5139.6,-1715.0,1334.49,3.16,0,0,0.999958,-0.009204,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 22.7,50.3)
(48168410,656518,1,0,0,'0',0,0,0,-1,5227.9,-1718.5,1349.82,2.37,0,0,0.926499,0.376297,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 22.8,46.5)
(48168411,656518,1,0,0,'0',0,0,0,-1,5039.8,-1721.9,1321.63,0.15,0,0,0.074930,0.997189,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 22.9,54.6)
(48168412,656518,1,0,0,'0',0,0,0,-1,5165.3,-1735.8,1335.79,2.24,0,0,0.900100,0.435682,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 23.3,49.2)
(48168413,656518,1,0,0,'0',0,0,0,-1,5123.5,-1735.8,1335.28,2.57,0,0,0.959437,0.281922,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 23.3,51.0)
(48168414,656518,1,0,0,'0',0,0,0,-1,5051.5,-1739.2,1321.97,2.92,0,0,0.993868,0.110570,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 23.4,54.1)
(48168415,656518,1,0,0,'0',0,0,0,-1,5202.4,-1742.7,1341.82,4.35,0,0,0.822955,-0.568107,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 23.5,47.6)
(48168416,656518,1,0,0,'0',0,0,0,-1,5207.1,-1760.0,1347.26,4.28,0,0,0.842330,-0.538961,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 24.0,47.4)
(48168417,656518,1,0,0,'0',0,0,0,-1,5151.4,-1760.0,1336.78,3.05,0,0,0.998952,0.045780,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 24.0,49.8)
(48168418,656518,1,0,0,'0',0,0,0,-1,5088.7,-1770.4,1322.56,0.27,0,0,0.134590,0.990901,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 24.3,52.5)
(48168419,656518,1,0,0,'0',0,0,0,-1,4993.5,-1773.8,1331.45,4.12,0,0,0.882707,-0.469923,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 24.4,56.6)
(48168420,656518,1,0,0,'0',0,0,0,-1,5172.4,-1784.2,1340.55,5.5,0,0,0.381661,-0.924302,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 24.7,48.9)
(48168421,656518,1,0,0,'0',0,0,0,-1,5149.2,-1784.2,1337.27,4.26,0,0,0.847678,-0.530511,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 24.7,49.9)
(48168422,656518,1,0,0,'0',0,0,0,-1,5123.6,-1784.2,1336.78,1.84,0,0,0.795602,0.605820,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 24.7,51.0)
(48168423,656518,1,0,0,'0',0,0,0,-1,5102.8,-1798.1,1331.37,3.26,0,0,0.998248,-0.059169,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 25.1,51.9)
(48168424,656518,1,0,0,'0',0,0,0,-1,4986.6,-1798.1,1320.3,5.11,0,0,0.553526,-0.832832,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 25.1,56.9)
(48168425,656518,1,0,0,'0',0,0,0,-1,5116.8,-1818.8,1335.99,0.75,0,0,0.366273,0.930508,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 25.7,51.3)
(48168426,656518,1,0,0,'0',0,0,0,-1,4979.7,-1818.8,1320.4,5.36,0,0,0.445375,-0.895344,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 25.7,57.2)
(48168427,656518,1,0,0,'0',0,0,0,-1,5065.7,-1822.3,1330.08,3.63,0,0,0.970330,-0.241784,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 25.8,53.5)
(48168428,656518,1,0,0,'0',0,0,0,-1,5010.0,-1839.6,1323.71,5.99,0,0,0.146068,-0.989275,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 26.3,55.9)
(48168429,656518,1,0,0,'0',0,0,0,-1,5091.3,-1843.1,1336.88,5.51,0,0,0.377035,-0.926199,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 26.4,52.4)
(48168430,656518,1,0,0,'0',0,0,0,-1,5003.1,-1870.7,1326.94,2.01,0,0,0.844162,0.536088,180,255,1,'',NULL,0), -- Sun-Bleached Bonepile (Wowhead 27.2,56.2)
(48168431,577746,1,0,0,'0',0,0,0,-1,4614.6,-1687.3,1292.25,3.87,0,0,0.934408,-0.356205,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 21.9,72.9)
(48168432,577746,1,0,0,'0',0,0,0,-1,4427.4,-1932.9,1239.02,1.87,0,0,0.804599,0.593818,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 29.0,81.0)
(48168433,577746,1,0,0,'0',0,0,0,-1,4490.3,-1988.3,1211.9,4.27,0,0,0.845015,-0.534743,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 30.6,78.3)
(48168434,577746,1,0,0,'0',0,0,0,-1,4478.7,-1995.2,1211.42,2.83,0,0,0.987888,0.155167,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 30.8,78.8)
(48168435,577746,1,0,0,'0',0,0,0,-1,4385.9,-2026.3,1218.62,6.11,0,0,0.086484,-0.996253,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 31.7,82.8)
(48168436,577746,1,0,0,'0',0,0,0,-1,4425.5,-2067.9,1157.38,1.53,0,0,0.692537,0.721382,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 32.9,81.1)
(48168437,577746,1,0,0,'0',0,0,0,-1,4674.1,-2078.3,1224.25,5.05,0,0,0.578259,-0.815854,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 33.2,70.4)
(48168438,577746,1,0,0,'0',0,0,0,-1,4500.0,-2102.5,1192.25,2.76,0,0,0.981854,0.189641,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 33.9,77.9)
(48168439,577746,1,0,0,'0',0,0,0,-1,4448.9,-2102.5,1147.56,1.1,0,0,0.522687,0.852525,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 33.9,80.1)
(48168440,577746,1,0,0,'0',0,0,0,-1,4386.2,-2119.8,1198.1,1.17,0,0,0.552199,0.833712,180,255,1,'',NULL,0), -- Hyjal Owl Nest (Wowhead 34.4,82.8)
(48168441,577746,1,0,0,'0',0,0,0,-1,4451.5,-2182.1,1162.54,3.14,0,0,1.000000,0.000796,180,255,1,'',NULL,0); -- Hyjal Owl Nest (Wowhead 36.2,80.0)

-- Givers that Wowhead Forever shows friendly to both the Alliance and the Horde but we had as faction 7 (neutral to all) or 12
-- (hostile to the Horde): Phoebe Highfeather 260825 (96252) and Marrosis 267113 (96957). 35, like Maerion Thaelemaches beside them.
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (260825,267113);
-- Defiling Hounds had no loot id; 97009 needs their Tainted Blood drop (Wowhead: 36%).
UPDATE `creature_template_difficulty` SET `LootID`=249230 WHERE `Entry`=249230 AND `DifficultyID`=0 AND `LootID`=0;

-- WoW Forever: Forever quests players do on the live realm (build 1.60.1.71139) that our world did not have (Mount Hyjal,
-- the quests the spawns above make possible; earlier batches 2026_11_22_80/83/91, 2026_11_25_40, 2026_11_29_90,
-- 2026_12_01_70/72/73). Full live record: title, story, objective line, levels, races, flags, objectives with
-- their live ids, rewards, start item, the giver's progress and reward lines, and the quest item drops they need.
-- Quest records and lines: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS, npcs.
-- Changed: picked and converted to our tables.
-- Who starts and ends each quest, quest chains, story/progress/reward lines EG Link lacks, and quest item drop chances:
-- Icy Veins WoW Forever database (db.icy-veins.com/wow-forever) and Wowhead Forever quest and item pages.
-- Every giver and turn-in here is on both the Wowhead Forever quest page and the Icy Veins page (read 2026-12-01).
-- Only quests whose giver, turn-in and every objective target exist and are spawned in our world are here.
-- Previous-quest locks only where the Icy Veins quest chain and a second source agree. Safe to run again: every row is replaced by key.

DELETE FROM `creature_loot_template` WHERE `Entry`=249230 AND `ItemType`=0 AND `Item`=276100;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249230,0,276100,36,1,1,0,1,1,'quest 97009');

-- 96252 Tarnished Treasures (level 58, min 55, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96252;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96252,2,616,0,0,3,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,275831,1,273164,1,'Tarnished Treasures','Collect $1oa Tarnished Highfeather Bangles from Wormwing Harpy nests.','$C, I would ask a favor of you. One that is deeply personal.

When they ambushed and killed my sisters, the Wormwings took their jewelry claiming these treasures as trophies of battle. What''s worse, they''ve stashed our treasures in their nests with their unborn young; further proof of their depravity.

Please collect my fallen sisters'' treasures. Avoid harming the unhatched eggs if you can, but I''ll lose no sleep over the broken eggs of our enemies.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96252;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472623,96252,1,0,1,273164,8,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96252;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96252,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96252;
DELETE FROM `quest_classic_level` WHERE `ID`=96252;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96252,58,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96252;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96252,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96252;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96252,0,0,0,0,0,0,0,0,'Though they may look like simple bangles to the outsider, each piece is a treasured part of our history, and an important part of a harpy''s coming of age. Only those that have become adults may don ornamentations.

The blood smeared across them pains me, but it will help me remember the travesty that has occurred here. Hopefully when these are passed to the next generation, the weight of the lives lost will not be as heavy as it is today.

Thank you, $c.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96252;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96252,0,0,0,0,'I mourn that my sisters'' blood had not even cooled before these prized possessions were ripped from their bodies.',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96252;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96252;
DELETE FROM `creature_questender` WHERE `quest`=96252;
DELETE FROM `gameobject_questender` WHERE `quest`=96252;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,96252,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,96252,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (260825);

-- 97009 Maerion's Misery (level 59, min 56, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=97009;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97009,2,616,0,97010,5,1.0,0,1.0,0,0,35651592,0,0,0,18446744073709551615,'Maerion''s Misery','Bring $1oa Felhound Spikes to Maerion Thaelemaches in Dae''gun.','Left bleeding and abandoned--thrown aside so an army could flee. I was meant to die buying them moments. 

Instead, I was cursed to endure, forced to watch ever-burning demons finish what steel could not. This is my fate.

But something is changing. Horde and Alliance return to this desecrated mountain, and war stirs again.

My fury answers it. 

If yours does as well, prove it. Bring me two handfuls of felhound spikes from these Defiling Hounds.

The pain will align our wills.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97009;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474726,97009,1,0,0,276100,12,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97009;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97009,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97009;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97009,18400,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97009;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97009,59,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97009;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97009,2,59);
DELETE FROM `quest_offer_reward` WHERE `ID`=97009;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97009,0,0,0,0,0,0,0,0,'A worthy offering.

Wicked protrusions--horns, spines, armor--shatter into cruel shards. Even in ruin, they hunger to wound.

I will bind these spikes and enhance them with my own runic fire. Let the Legion feel their own strength turned against them. Let them feel the fear that they have struck into the hearts of mortal races.

Their pain is my purpose.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=97009;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (97009,0,0,0,0,'Demons are meant to be slain. With their own cruel implements we will hasten their deaths.',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=97009;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97009;
DELETE FROM `creature_questender` WHERE `quest`=97009;
DELETE FROM `gameobject_questender` WHERE `quest`=97009;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97009,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97009,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (267097);

-- 96957 Bone Sweet Bone (level 58, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96957;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96957,2,616,0,0,4,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'Bone Sweet Bone','Collect $1oa Sun-Bleached Bones.','Listen, mortal. Though it may not appear a glorious job, those that are under my wing help keep the natural balance. We return many essential nutrients to the soil, allowing for new life.

These undead have disrupted the cycle here and have driven off those that seek shelter under my wings. While you are out there being the little murderous creature you are, would you collect some bones for me?

I would like to rebuild the nests of my children and followers so we may feast when this blight has ended.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96957;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474606,96957,1,0,0,275927,20,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96957;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96957,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96957;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96957,12788,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96957;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96957,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96957;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96957,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96957;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96957,0,0,0,0,0,0,0,0,'<Marrosis looks pleased as he examines the bones you have brought him.>

I enjoy the variety you have brought me, and I am sure my flock will as well.

I thank you for your help here. Typically mortals fear death, but life and death are two sides of the same feather. I have met few mortals that are willing to help the way you have. You are welcome in my lands, and I will not forget what you have done for Hyjal.

If you must, you can report back to that dusty crow. I''m sure she''ll want the gossip.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96957;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96957,0,0,0,0,'Have you collected the bones I asked for? I am sure it seems like an odd request.

Admittedly it is much slower for one such as myself to collect them. There are only so many bones I can delicately grasp in my talons before I accidentally crush them to powder.

<Marrosis sighs, looking annoyed.>

Before you ask; no, I have no intention of building some kind of shrine. That was HER suggestion. That is the last time I ask for any ideas from her or her flock.',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96957;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96957;
DELETE FROM `creature_questender` WHERE `quest`=96957;
DELETE FROM `gameobject_questender` WHERE `quest`=96957;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267113,96957,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267113,96957,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (267113);

-- 92449 Blight No More (level 58, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=92449;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92449,2,616,0,0,5,1.0,0,1.0,0,0,36700168,0,0,0,6130900294268439629,275438,1,'Blight No More','Eliminate $1oa Forgotten Soldiers and $2oa Fleshflay Raveners.','Ever since we escaped the war we have struggled to secure our safety, surrounded by foes on all sides, beset by constant danger.

Our old holdout to the east is overrun with undead. These scourge meander mindlessly--a sad but dangerous remnant. Without the guidance of their commanders, they are lost... but still deadly.

Though we''ve tried, we have yet to succeed in eliminating their presence. At the very least, with your help, we can push them back to secure our safety... for now.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92449;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472778,92449,0,0,0,249247,3,0,1,NULL,71139),(472459,92449,0,1,4,249228,12,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92449;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92449,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92449;
DELETE FROM `quest_classic_level` WHERE `ID`=92449;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92449,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92449;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92449,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=92449;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (92449,0,0,0,0,0,0,0,0,'We''ve lost many trying to hold our ground. Perhaps this is just enough to make headway in eliminating their presence once and for all.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=92449;
DELETE FROM `creature_queststarter` WHERE `quest`=92449;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92449;
DELETE FROM `creature_questender` WHERE `quest`=92449;
DELETE FROM `gameobject_questender` WHERE `quest`=92449;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92449,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92449,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244517);

-- 95027 Feathers in Flight (level 57, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=95027;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95027,2,616,0,0,5,1.0,0,1.0,0,0,36700168,0,0,0,6130900294268439629,275439,1,'Feathers in Flight','Head south into the valley and collect owl feathers from their nests.','We always need more arrows for hunting and fighting, and for feathers, we use the white feathers of the Hyjal owl. They''re naturally fluffy and soft, but I stiffen them up with a mixture designed to make them perfect for fletching.

You can get feathers from the owls, of course, but they also leave behind feathers in their nests, which you can find all over to the south of here.

Bring back a bundle of feathers, all right?','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95027;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (469624,95027,1,0,0,253341,9,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95027;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95027,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95027;
DELETE FROM `quest_classic_level` WHERE `ID`=95027;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95027,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95027;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95027,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=95027;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (95027,0,0,0,0,0,0,0,0,'Great! I''ll just soak these overnight and they''ll make fine feathered fletching.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=95027;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (95027,0,0,0,0,'Watch for the Hyjal owls flying in the trees. They''re white! Easy to spot against all of the green and brown.',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=95027;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95027;
DELETE FROM `creature_questender` WHERE `quest`=95027;
DELETE FROM `gameobject_questender` WHERE `quest`=95027;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249968,95027,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249968,95027,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (249968);

-- Russian text (ruRU), from Wowhead WoW Forever's Russian quest pages (www.wowhead.com/forever/ru/quest=ID, read 2026-12-01).
-- Line breaks become $B, the reader's name, class and race become $n, $c and $r, and <male/female> pairs become $gmale:female;,
-- as in 2026_11_30_53.
DELETE FROM `quest_template_locale` WHERE `ID`=92449 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(92449,'ruRU','Порча прочь','Устраните 3 забытых солдат и 12 плотоядных глодателей.','Убежав от войны, мы ни на минуту не знали покоя: повсюду в округе враги, жизнь может оборваться в любую минуту.$B$BНашу старую заставу на востоке захватила нежить. Слуги Плети бродят повсюду как пустые куклы: трагичные, но опасные осколки бывшей армии. Без приказов своих командиров им нечем себя занять... Но убивают они не хуже прежнего.$B$BМы пытались избавиться от них, но мало чего добились. Благодаря тебе мы хотя бы оттесним их, чтобы отвести угрозу... пусть и ненадолго.','','','','','','',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=92449 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (92449,'ruRU','Мы потеряли многих бойцов, пытаясь удержать позиции. Возможно, теперь у нас наконец появится перевес, чтобы когда-нибудь истребить нежить раз и навсегда.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95027 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(95027,'ruRU','Перья в полете','Идите на юг в долину и соберите совиные перья из их гнезд.','Мы расходуем много стрел на охоту и сражения, а оперение делаем из белых перьев хиджальской совы. От природы они мягкие и пушистые, но я обрабатываю их специальной смесью – жесткие перья лучше подходят для стрел.$B$BМожешь урвать их с самих сов, а можешь собрать в гнездах, которых много к югу отсюда.$B$BПринеси мне целый пучок, хорошо?','','','','','','',71139);
DELETE FROM `quest_request_items_locale` WHERE `ID`=95027 AND `locale`='ruRU';
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES (95027,'ruRU','Следи за хиджальскими совами среди деревьев. Они белые! Легко заметить на фоне зеленого и коричневого.',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=95027 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (95027,'ruRU','Прекрасно! Я замочу их на ночь, и получится идеальное оперение.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96252 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96252,'ruRU','Потускневшие сокровища','Добудьте 8 |4потускневший браслет:потускневших браслета:потускневших браслетов; Высокопарящих из гнезд гарпий Червивого Крыла.','$c, у меня к тебе просьба. Очень личная.$B$BГарпии Червивого Крыла, убившие моих сестер, забрали их украшения – на память о битве. Что еще хуже, наши сокровища они спрятали в гнездах, рядом со своим будущим потомством, что еще раз доказывает их ущербность.$B$BВерни сокровища моих погибших сестер. Постарайся не причинять вреда яйцам... хотя я не стану слишком уж сильно переживать, если яйца наших врагов разобьются.','','','','','','',71139);
DELETE FROM `quest_request_items_locale` WHERE `ID`=96252 AND `locale`='ruRU';
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES (96252,'ruRU','Как же горько осознавать, что кровь на этих бесценных украшениях была еще теплой, когда их сорвали с моих сестер.',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=96252 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (96252,'ruRU','Непосвященным может показаться, что это простые браслеты, но для нас это бесценная часть истории и символ взросления гарпий. Носить украшения дозволено только взрослым.$B$BМне больно видеть кровь на этих украшениях, зато так я никогда не забуду о том, какое чудовищное злодеяние было здесь совершено. Надеюсь, когда их передадут нашим потомкам, это бремя не будет столь тяжким.$B$BСпасибо, $c.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96957 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96957,'ruRU','На костях','Соберите 20 |4побелевшую кость:побелевшие кости:побелевших костей;.','Вот что, $gсмертный:смертная;... Хотя наше дело не самое почетное, оно помогает поддерживать равновесие в природе. Мы возвращаем ценные питательные вещества в почву, на которой затем зарождается новая жизнь.$B$BНежить нарушила естественный цикл в этих краях и распугала тех, кто искал приюта под моим крылом. Ты, как я вижу, существо кровожадное, хоть и маленькое. Может, соберешь для меня кости?$B$BХочу восстановить гнезда моих детей и последователей, чтобы мы смогли попировать, когда эта чума отступит.','','','','','','',71139);
DELETE FROM `quest_request_items_locale` WHERE `ID`=96957 AND `locale`='ruRU';
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES (96957,'ruRU','Удалось собрать кости? Наверняка просьба кажется тебе странной.$B$BПризнаюсь: мне самому собирать их слишком долго. Я могу унести в когтях лишь немного костей за раз: держать приходится очень бережно, чтобы не раскрошить их случайно в пыль.$B$B<Костозис раздраженно вздыхает.>$B$BЯ знаю, что ты хочешь спросить. Нет, я не собираюсь строить святилище. Это предложила она. Больше не буду обращаться к ней и ее стае за новыми идеями.',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=96957 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (96957,'ruRU','<Костозис довольно осматривает принесенные вами кости.>$B$BКакое разнообразие – мои сородичи оценят.$B$BСпасибо за помощь. Смертные обычно боятся смерти, хотя жизнь и смерть – это два крыла одной птицы. Мало кто из вас соглашается выполнять такие просьбы. Но ты согласился. Тебе всегда будут рады в моих землях, и я не забуду того, что ты сделал для Хиджала.$B$BМожешь вернуться к той вороне и все ей рассказать – она любит сплетни.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97009 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97009,'ruRU','Мучения Маэриона','Принесите 12 |4иглу:иглы:игл; гончих Скверны Маэриону Телемахесу в Даэ''ган.','Меня бросили истекать кровью. Отшвырнули с дороги, чтобы армия могла бежать. Отвели роль жертвы – моя смерть в обмен на драгоценное время.$B$BНо вместо смерти меня обрекли на тяжкие испытания: я беспомощно смотрел, как вечнопылающие демоны добивают тех, кого не прикончила сталь. Такова моя судьба.$B$BНо я чувствую перемены. Орда и Альянс возвращаются на оскверненную гору, и война назревает снова.$B$BМое сердце отвечает яростью.$B$BЕсли твое тоже – докажи. Принеси мне два пучка игл гончих Скверны с псов-осквернителей.$B$BИх боль утешит наши души.','','','','','','',71139);
DELETE FROM `quest_request_items_locale` WHERE `ID`=97009 AND `locale`='ruRU';
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES (97009,'ruRU','Демонов надо убивать. Они встретят скорую смерть от своих же собственных орудий.',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=97009 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (97009,'ruRU','Достойный дар.$B$BМерзкие отростки – рога, шипы, пластины – разбиваются на безжалостные осколки. Даже в последние минуты они жаждут крови.$B$BЯ свяжу эти шипы воедино и усилю их своим руническим огнем. Пусть Легион почувствует, как его собственная сила обращается против него. Пусть демоны ощутят тот страх, который они вселяли в сердца смертных рас.$B$BИх боль – моя цель.',71139);
