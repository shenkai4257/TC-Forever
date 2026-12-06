-- Into Fenris Keep 91861 / Lumina Windsinger 91862 / The Windshaper's Wrath 96204 (Vokshus RU and lin, Discord 2026-11-29, rows 465/466):
-- Lumina Windsinger 248755 stood inside the wall of Fenris Keep at a guessed spot (989.067, 678.0, 59.264), so nobody could reach her
-- or turn in 91861 without a GM teleport, and "the cage with the elf" was missing. Wowhead (WoW Forever): "She is caged in the
-- basement in the keep on Fenris Isle"; her first pin is 65.6 / 23.2 (UiMapAssignment 46731: 1017.1, 694.8). The dev realm's ground
-- heights (.playerbot groundz over the keep, 2026-11-29) show the basement floor at z 53.82 under the east half of the keep, x 1000-
-- 1015, y 685-695, 6 yd below the ground outside. She now stands there, inside the Iron Cage 566038 (door, display 676; it had no
-- spawn), and opens it when the escort starts; it shuts again by itself after its 60 s.
-- The escort route 1100248755 started at the old spot inside the wall. A waypoint path whose first leg cannot be built is walked
-- without pathfinding (WaypointMovementGenerator keeps the legacy straight line), which is why she went through walls and floors.
-- Node 1 is now her cell; nodes 3-7 sit on the ground the heights read (the old z were up to 1 yd off), node 2 and 8 stay.
-- INFERRED: the exact spot in the basement and the cage around her (no sniff). Safe to run again.
UPDATE `creature` SET `position_x`=1012.0, `position_y`=692.0, `position_z`=53.82, `orientation`=3.14159
WHERE `guid`=24875500 AND `id`=248755;

DELETE FROM `gameobject` WHERE `guid`=48162000;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
    `position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,
    `ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48162000,566038,0,0,0,'0',0,0,0,-1,1012.0,692.0,53.82,3.14159,0,0,1,0.000001,60,255,1,'',NULL,0);

UPDATE `waypoint_path_node` SET `PositionX`=1012.0, `PositionY`=692.0, `PositionZ`=53.82 WHERE `PathId`=1100248755 AND `NodeId`=1;
UPDATE `waypoint_path_node` SET `PositionZ`=54.80 WHERE `PathId`=1100248755 AND `NodeId`=3;
UPDATE `waypoint_path_node` SET `PositionZ`=53.50 WHERE `PathId`=1100248755 AND `NodeId`=4;
UPDATE `waypoint_path_node` SET `PositionZ`=53.90 WHERE `PathId`=1100248755 AND `NodeId`=5;
UPDATE `waypoint_path_node` SET `PositionZ`=53.70 WHERE `PathId`=1100248755 AND `NodeId`=6;
UPDATE `waypoint_path_node` SET `PositionZ`=40.30 WHERE `PathId`=1100248755 AND `NodeId`=7;

-- The escort start opens her cage (SMART_ACTION_ACTIVATE_GOBJECT on the Iron Cage within 5 yd).
UPDATE `smart_scripts` SET `link`=14 WHERE `entryorguid`=248755 AND `source_type`=0 AND `id`=11;
DELETE FROM `smart_scripts` WHERE `entryorguid`=248755 AND `source_type`=0 AND `id`=14;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(248755,0,14,0,'',61,0,100,0,0,0,0,0,0,'',9,0,0,0,0,0,0,0,'',15,566038,5,0,0,'',0,0,0,0,'escort 96204 - Linked - Open the Iron Cage');
