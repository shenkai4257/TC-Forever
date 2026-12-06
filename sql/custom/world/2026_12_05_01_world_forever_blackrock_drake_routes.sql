-- Blackrock Mountain: the two Blackrock Drakes (8964) on Blackrock Mountain fly their routes in circles. The routes already
-- exist in this core (waypoint_path 800033430 and 800033440, from VMaNGOS 1.12, loaded by the forever baseline), but the spawns
-- were not linked to them: creature_addon had no PathId, so the spawns with MovementType 2 stayed in place. This links each
-- spawn to its route. The drakes are already floating (StaticFlags1 0x20000000 in creature_template_difficulty), so they fly.
-- Spawn 20003343 (near -7562, -1120) is the centre drake; spawn 20003344 (near -7687, -1122) is the perimeter drake.
DELETE FROM `creature_addon` WHERE `guid` IN (20003343, 20003344);
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(20003343, 800033440, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, NULL),
(20003344, 800033430, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, NULL);
