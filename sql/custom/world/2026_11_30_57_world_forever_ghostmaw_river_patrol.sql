-- Ghostmaw 263380 (Riverglades rare crocolisk, BUGS-ALL 470): ours wandered 30 yd around one spot (guid 47221000). Wowhead
-- Forever pins him at 40 places along the river from 64,36 to 51,75 on the Riverglades map, so live walks him up and down it.
-- Route: 24 of those pins, in river order, starting at the south end next to his old spot, walked there and back (path flag 1).
-- Heights: dev's own floor at each pin (ghostmaw-z-1130, .gps FloorZ, af136). INFERRED: the route between pins (pathfinding
-- picks it) and the order of pins; live's sniff of him is on the wish list. Safe to run again.
UPDATE `creature` SET `position_x`=-8878.73, `position_y`=-4384.57, `position_z`=10.41, `wander_distance`=0, `MovementType`=2
WHERE `guid`=47221000 AND `id`=263380;
DELETE FROM `creature_addon` WHERE `guid`=47221000;
INSERT INTO `creature_addon` (`guid`,`PathId`) VALUES (47221000,472210000);
DELETE FROM `waypoint_path_node` WHERE `PathId`=472210000;
DELETE FROM `waypoint_path` WHERE `PathId`=472210000;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(472210000,0,1,NULL,'Ghostmaw 263380: up and down the Riverglades river (Wowhead Forever pins, INFERRED order)');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(472210000,1,-8878.73,-4384.57,10.41,NULL,0),
(472210000,2,-8675.03,-4447.62,11.79,NULL,0),
(472210000,3,-8623.30,-4437.92,9.42,NULL,0),
(472210000,4,-8644.32,-4357.89,9.92,NULL,0),
(472210000,5,-8633.00,-4248.77,11.77,NULL,0),
(472210000,6,-8652.40,-4209.97,10.87,NULL,0),
(472210000,7,-8642.70,-4045.07,10.49,NULL,0),
(472210000,8,-8610.37,-4006.27,10.46,NULL,0),
(472210000,9,-8626.53,-3948.07,8.62,NULL,0),
(472210000,10,-8578.03,-3928.67,9.66,NULL,0),
(472210000,11,-8510.13,-3972.32,10.18,NULL,0),
(472210000,12,-8248.23,-4200.27,9.88,NULL,0),
(472210000,13,-8196.50,-4408.82,21.67,NULL,0),
(472210000,14,-8096.27,-4559.17,11.22,NULL,0),
(472210000,15,-7983.10,-4544.62,14.87,NULL,0),
(472210000,16,-7934.60,-4568.87,10.70,NULL,0),
(472210000,17,-7863.47,-4622.22,10.69,NULL,0),
(472210000,18,-7824.67,-4685.27,10.35,NULL,0),
(472210000,19,-7811.73,-4743.47,10.72,NULL,0),
(472210000,20,-7808.50,-4791.97,11.17,NULL,0),
(472210000,21,-7818.20,-4830.77,9.80,NULL,0),
(472210000,22,-7675.93,-4918.07,12.11,NULL,0),
(472210000,23,-7669.47,-4966.57,9.92,NULL,0),
(472210000,24,-7640.37,-5010.22,9.83,NULL,0);
