-- WoW Forever: creatures from Karrz's live capture of 1 December 2026 22:06 (client 1.60.1.71139, Elwynn Forest and Stormwind).
--   Corbett Schneider 1433, Stormwind: our data has his whole errand script (Rema Schneider's knitted goods, path 11465, talks
--     at the bazaar and with Elaine Trias) but no spawn, so he never appeared. Live has him standing at the shop door
--     (-8774.27, 717.61), level 5, display 5550, faction 12, and later walking that errand. Spawned there; his script starts the
--     walk as before.
--   Farmer Bessey 277295, Elwynn (area 63): level 15, faction 12, mage class, display 148846, standing. Template from
--     2026_11_20_70; had no spawn.
--   Botika Montes 277765, Stormwind (area 1519): level 21, faction 12 (ours had the ESTIMATED 16, hostile), mage class, display
--     149022, standing. Had no spawn.
--   Rumbler 248463, the earth elemental Nimsy calls in Fargodeep Mine (2026_11_08_32 gave it a look-alike model and Nimsy's
--     faction 17): live shows display 9587 and faction 26, level 6, health 138.
-- creature_model_info for the two displays that had none, with what our data uses for most other displays of the same model
-- at the same scale (149022: 0.208, as 650 others; 148846: 0.306, as 1124). INFERRED: respawn 300 s.
-- Creature guids 48166048-48166050, curHealthPct NULL. Safe to run again.
UPDATE `creature_template` SET `faction`=26, `VerifiedBuild`=71139 WHERE `entry`=248463;
UPDATE `creature_template_model` SET `CreatureDisplayID`=9587, `VerifiedBuild`=71139 WHERE `CreatureID`=248463 AND `Idx`=0;
UPDATE `creature_template` SET `faction`=12, `VerifiedBuild`=71139 WHERE `entry`=277765;
DELETE FROM `creature_classic_level` WHERE `entry`=277765;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (277765,21,21);
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (149022,148846);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(149022,0.208,1.5,0,71139),
(148846,0.306,1.5,0,71139);
DELETE FROM `creature` WHERE `guid` BETWEEN 48166048 AND 48166050;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48166048,1433,0,1519,1519,'0',0,0,0,-1,0,0,-8774.271,717.605,99.717,4.3110,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166049,277295,0,12,63,'0',0,0,0,-1,0,0,-9967.584,376.063,35.607,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166050,277765,0,1519,1519,'0',0,0,0,-1,0,0,-8980.685,763.113,104.794,3.3011,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139);
