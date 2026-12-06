-- Lil Timmy's White Kitten (spawn 20053705) walks with Lil Timmy (spawn 20045501) on his Stormwind canal route
-- (2026_12_02_81). Based on PixelCatt's ForeverCore #482. A formation on these two spawns only: entry 7386 is also the
-- White Kitten companion players summon, so its template keeps its own AI. Safe to run again.
DELETE FROM `creature_formations` WHERE `memberGUID` IN (20045501, 20053705);
INSERT INTO `creature_formations` (`leaderGUID`, `memberGUID`, `dist`, `angle`, `groupAI`, `point_1`, `point_2`) VALUES
(20045501, 20045501, 0, 0, 0, 0, 0),
(20045501, 20053705, 1.5, 180, 0, 0, 0);
UPDATE `creature` SET `MovementType` = 0, `wander_distance` = 0 WHERE `guid` = 20053705 AND `id` = 7386;
