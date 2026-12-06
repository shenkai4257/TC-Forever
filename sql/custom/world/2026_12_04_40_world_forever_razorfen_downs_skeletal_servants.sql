-- Razorfen Downs: Skeletal Servant 8477 spawns (dungeons thread, kit rfd-1204).
-- Live (Classic 1.60 build 71139, capture of 3 Dec 20:14) had 11 Skeletal Servants already standing in the
-- instance when the group zoned in, wandering a few yards around their spots. We had none.
-- Live level 33-34 (faction 152 as ours). The entry's classic level is 57-58 (VMaNGOS), so these spawns get
-- their RFD level in creature_classic_level_spawn.
-- Positions are where each one was first seen. Respawn and wander match the other RFD trash. Safe to run again.

DELETE FROM `creature` WHERE `guid` BETWEEN 48177000 AND 48177010;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48177000,8477,129,0,0,'1',0,0,0,-1,0,0,2529.50,938.80,49.90,5.00,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177001,8477,129,0,0,'1',0,0,0,-1,0,0,2505.40,925.50,47.30,5.27,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177002,8477,129,0,0,'1',0,0,0,-1,0,0,2545.00,905.10,46.90,0.60,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177003,8477,129,0,0,'1',0,0,0,-1,0,0,2537.80,881.20,47.90,5.31,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177004,8477,129,0,0,'1',0,0,0,-1,0,0,2551.60,861.40,52.20,5.43,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177005,8477,129,0,0,'1',0,0,0,-1,0,0,2507.70,853.00,47.80,0.50,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177006,8477,129,0,0,'1',0,0,0,-1,0,0,2487.50,823.30,43.70,0.36,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177007,8477,129,0,0,'1',0,0,0,-1,0,0,2531.80,790.30,46.60,1.65,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177008,8477,129,0,0,'1',0,0,0,-1,0,0,2489.10,793.40,41.10,0.74,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177009,8477,129,0,0,'1',0,0,0,-1,0,0,2492.10,765.00,46.20,6.13,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48177010,8477,129,0,0,'1',0,0,0,-1,0,0,2533.70,759.30,56.20,5.35,7200,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139);

DELETE FROM `creature_classic_level_spawn` WHERE `guid` BETWEEN 48177000 AND 48177010;
INSERT INTO `creature_classic_level_spawn` (`guid`,`level_min`,`level_max`) VALUES
(48177000,33,34),
(48177001,33,34),
(48177002,33,34),
(48177003,33,34),
(48177004,33,34),
(48177005,33,34),
(48177006,33,34),
(48177007,33,34),
(48177008,33,34),
(48177009,33,34),
(48177010,33,34);
