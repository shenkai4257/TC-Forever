-- Shadowy Assassin 2434 (Hillsbrad Foothills, BUGS-ALL 443): live keeps them as standing spawns in and around Southshore. Karrz's
-- live capture of 1 December 2026 12:57 (sniff-1201-1257-facts.txt) shows 13 at once, all area 271, each idling and stepping a few
-- yards about its spot (the capture notes list no Southshore Crier event); the 29 November capture showed two more the same way at
-- -915,-416 (outside this group). Dev has none since 2026_11_22_32 (the six of the 11-02 restore were event summons made permanent
-- in the town centre; that file stays right for those). These are live's own 13 spots. Stealth on idle and the 5 yd wander come
-- from 2026_11_30_40. INFERRED: respawn 300 s (not in the capture). Safe to run again.
DELETE FROM `creature` WHERE `guid` BETWEEN 48167001 AND 48167013;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48167001,2434,0,267,271,'0',0,0,0,-1,0,0,-720.01,-637.15,20.91,5.4978,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167002,2434,0,267,271,'0',0,0,0,-1,0,0,-721.86,-628.32,21.22,3.5954,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167003,2434,0,267,271,'0',0,0,0,-1,0,0,-779.11,-443.65,21.21,3.4383,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167004,2434,0,267,271,'0',0,0,0,-1,0,0,-780.34,-442.51,21.13,3.6128,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167005,2434,0,267,271,'0',0,0,0,-1,0,0,-780.92,-522.37,18.43,5.3226,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167006,2434,0,267,271,'0',0,0,0,-1,0,0,-796.35,-598.43,15.22,3.3227,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167007,2434,0,267,271,'0',0,0,0,-1,0,0,-807.33,-601.85,14.92,3.5047,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167008,2434,0,267,271,'0',0,0,0,-1,0,0,-827.93,-521.59,12.68,5.7207,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167009,2434,0,267,271,'0',0,0,0,-1,0,0,-850.20,-553.31,11.80,1.1495,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167010,2434,0,267,271,'0',0,0,0,-1,0,0,-853.67,-576.41,11.80,5.5764,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167011,2434,0,267,271,'0',0,0,0,-1,0,0,-861.12,-541.01,9.09,5.9176,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167012,2434,0,267,271,'0',0,0,0,-1,0,0,-861.98,-546.14,10.23,0.2976,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48167013,2434,0,267,271,'0',0,0,0,-1,0,0,-863.79,-534.03,8.87,0.4313,300,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139);
