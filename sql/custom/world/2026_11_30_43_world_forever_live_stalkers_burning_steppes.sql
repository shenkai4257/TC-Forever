-- WoW Forever: live's "Stalker" 229485 spawns, from Karrz's live capture of 30 November 2026 20:43 (client 1.60.1.71139). Our world has
-- the template but no spawn. Live has 23 on the Burning Steppes slopes below Blackrock Mountain (x -7317 to -7656, z 150-267), one in
-- Blackrock Mountain, 3 on the Searing Gorge side and one in Arathi Highlands (-1565.1, -1916.7). Each is an invisible unit (model 11686)
-- standing still that keeps aura 462387 on itself; live shows that aura's effect going off about every 1.2 s (722 times while Karrz
-- flew past), so these are scenery effects. Positions and facing are live's, exact.
-- Live values: level 60, faction 14, aura 462387, no movement.
-- INFERRED: not selectable and immune to players and creatures, and flagged as a trigger, so players and bots never target it
-- (live shows no flags on it, but it is invisible and hostile there too); respawn 300 s.
-- Creature guids 48166000-48166027. Safe to run again.
UPDATE `creature_template` SET `faction`=14, `unit_flags`=`unit_flags`|0x02000300, `flags_extra`=`flags_extra`|128 WHERE `entry`=229485;
DELETE FROM `creature_template_addon` WHERE `entry`=229485;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(229485,0,0,0,0,0,0,1,0,0,0,0,0,0,'462387');
DELETE FROM `creature_classic_level` WHERE `entry`=229485;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (229485,60,60);
DELETE FROM `creature` WHERE `guid` BETWEEN 48166000 AND 48166027;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48166000,229485,0,45,0,'0',0,0,0,-1,0,0,-1565.089,-1916.738,52.420,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166001,229485,0,46,254,'0',0,0,0,-1,0,0,-7656.337,-1586.267,150.384,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166002,229485,0,46,0,'0',0,0,0,-1,0,0,-7653.132,-1741.425,151.044,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166003,229485,0,46,0,'0',0,0,0,-1,0,0,-7634.096,-1582.366,163.240,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166004,229485,0,46,0,'0',0,0,0,-1,0,0,-7633.219,-1752.330,163.761,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166005,229485,0,46,0,'0',0,0,0,-1,0,0,-7625.549,-1566.587,181.101,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166006,229485,0,46,0,'0',0,0,0,-1,0,0,-7616.863,-1667.288,200.719,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166007,229485,0,46,0,'0',0,0,0,-1,0,0,-7605.912,-1754.924,197.378,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166008,229485,0,46,0,'0',0,0,0,-1,0,0,-7601.554,-1585.609,201.439,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166009,229485,0,46,0,'0',0,0,0,-1,0,0,-7590.851,-1685.556,201.577,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166010,229485,0,46,0,'0',0,0,0,-1,0,0,-7590.531,-1647.090,199.915,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166011,229485,0,46,0,'0',0,0,0,-1,0,0,-7553.212,-1695.023,218.549,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166012,229485,0,46,0,'0',0,0,0,-1,0,0,-7549.722,-1638.731,218.251,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166013,229485,0,46,0,'0',0,0,0,-1,0,0,-7545.552,-1817.385,228.739,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166014,229485,0,46,0,'0',0,0,0,-1,0,0,-7528.241,-1812.924,231.424,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166015,229485,0,46,0,'0',0,0,0,-1,0,0,-7523.085,-1781.677,224.222,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166016,229485,0,46,0,'0',0,0,0,-1,0,0,-7515.601,-1799.252,227.900,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166017,229485,0,46,0,'0',0,0,0,-1,0,0,-7483.481,-1837.217,229.636,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166018,229485,0,46,0,'0',0,0,0,-1,0,0,-7481.561,-1849.384,230.706,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166019,229485,0,46,0,'0',0,0,0,-1,0,0,-7481.193,-1842.927,233.058,6.0830,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166020,229485,0,46,0,'0',0,0,0,-1,0,0,-7461.500,-1586.754,263.461,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166021,229485,0,46,0,'0',0,0,0,-1,0,0,-7459.057,-1621.733,263.623,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166022,229485,0,46,0,'0',0,0,0,-1,0,0,-7435.476,-1634.002,267.167,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166023,229485,0,46,0,'0',0,0,0,-1,0,0,-7318.878,-1794.210,245.350,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166024,229485,0,46,0,'0',0,0,0,-1,0,0,-7317.191,-1804.868,245.604,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166025,229485,0,51,1444,'0',0,0,0,-1,0,0,-7256.747,-1778.519,247.109,0.0000,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166026,229485,0,51,1444,'0',0,0,0,-1,0,0,-7235.000,-1737.955,244.503,4.4537,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166027,229485,0,51,1444,'0',0,0,0,-1,0,0,-7227.837,-1749.844,244.142,0.6593,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139);
