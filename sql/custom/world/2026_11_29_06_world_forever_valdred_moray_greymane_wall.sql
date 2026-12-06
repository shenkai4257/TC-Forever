-- A Husband's Revenge 530 (VempirE, Discord bug-report 2026-11-29, row 464): Valdred Moray 2332 stood inside the Greymane Wall,
-- at the vanilla spot (-704.939, 1574.82, 17.1868), which the wall of this map covers. Wowhead (WoW Forever, npc=2332) pins him at
-- 45.0-47.0 / 82.4-85.6 in Silverpine Forest, wandering "just in front of the Wall"; those pins map (UiMapAssignment 46731) to
-- x -640..-730, y 1476..1560. He now stands on the ground spot of the Haunted Servitor 20018081 (45.3 / 84.8, inside the pins) and
-- wanders 5 yd, as the pins show. Safe to run again.
UPDATE `creature` SET `position_x`=-706.528, `position_y`=1547.19, `position_z`=18.7441, `orientation`=1.69297,
    `wander_distance`=5, `MovementType`=1
WHERE `guid`=20019150 AND `id`=2332;
