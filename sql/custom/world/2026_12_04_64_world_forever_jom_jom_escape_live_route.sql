-- Jom-jom's Escape (94556, Discord manuTEVI 2026-12-04, BUGS-ALL row 561). The quest completes on an event (quest flag 0x2) and
-- Jom-jom (258048) had no escort, so it could be taken but never finished. Now taking it from Jom-jom starts his walk to
-- Clugfist (255829) at Bolder'ok; reaching him completes the quest for the escorting player and the group nearby; his death, or
-- the player falling more than 60 yards behind, fails it. He leaves 10 s after arriving and is back at his spot after 300 s.
-- Route: Karrz walked it on live on 4 Dec (capture dump_1.60.1.71139_2026-12-04_13-19-34, client 1.60.1.71139): 63 ground
-- points about 20 yards apart, every one flagged TouchingGround, so the heights are live's ground. It is Karrz's line, not a
-- recorded escort; replace it with a capture of the escort itself when we have one.
-- The path is an exact spline (waypoint_path Flags 2: no pathfinding). The server's terrain in Riverglades does not match live
-- (at Jom-jom our map ground reads 129-155 where live's is 63-66), so pathfinding there would send him to ground the game
-- client does not show. The live points keep him on the client's ground.
-- Also from the same capture: Jom-jom and Clugfist at live's spots, both faction 3608 (live), Clugfist level 50.
-- Replaces the stand-in 2026_12_04_62/_63 (pulled again). Safe to run again.

UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=258048 AND `ScriptName`='';
UPDATE `creature_template` SET `faction`=3608 WHERE `entry` IN (258048,255829);
UPDATE `creature` SET `position_x`=-7267.366,`position_y`=-5448.368,`position_z`=64.331,`orientation`=5.1535 WHERE `guid`=920010015 AND `id`=258048;
UPDATE `creature` SET `position_x`=-6941.599,`position_y`=-5019.906,`position_z`=90.148,`orientation`=3.5957 WHERE `guid`=25582900 AND `id`=255829;
UPDATE `creature_classic_level` SET `level_min`=50,`level_max`=50 WHERE `entry`=255829;

DELETE FROM `waypoint_path` WHERE `PathId`=1100258048;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(1100258048,0,2,NULL,'Jom-jom, Jom-jom''s Escape 94556 escort to Clugfist (Karrz''s live walk 2026-12-04, exact spline)');
DELETE FROM `waypoint_path_node` WHERE `PathId`=1100258048;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(1100258048,1,-7268.542,-5464.007,63.436,NULL,0),
(1100258048,2,-7267.130,-5483.991,66.507,NULL,0),
(1100258048,3,-7288.074,-5490.973,64.834,NULL,0),
(1100258048,4,-7301.753,-5506.318,65.862,NULL,0),
(1100258048,5,-7318.075,-5519.475,68.970,NULL,0),
(1100258048,6,-7338.284,-5523.960,69.808,NULL,0),
(1100258048,7,-7358.300,-5533.642,70.526,NULL,0),
(1100258048,8,-7349.389,-5552.048,72.108,NULL,0),
(1100258048,9,-7331.380,-5560.942,71.111,NULL,0),
(1100258048,10,-7327.305,-5580.732,71.285,NULL,0),
(1100258048,11,-7330.566,-5602.844,76.525,NULL,0),
(1100258048,12,-7338.376,-5622.338,76.229,NULL,0),
(1100258048,13,-7349.320,-5639.922,74.574,NULL,0),
(1100258048,14,-7369.805,-5642.224,78.009,NULL,0),
(1100258048,15,-7389.710,-5639.720,65.289,NULL,0),
(1100258048,16,-7404.854,-5653.542,62.367,NULL,0),
(1100258048,17,-7424.480,-5642.626,58.978,NULL,0),
(1100258048,18,-7435.530,-5621.291,59.151,NULL,0),
(1100258048,19,-7442.021,-5601.210,58.450,NULL,0),
(1100258048,20,-7449.792,-5577.023,59.355,NULL,0),
(1100258048,21,-7460.491,-5559.533,59.826,NULL,0),
(1100258048,22,-7474.062,-5540.733,59.243,NULL,0),
(1100258048,23,-7489.291,-5524.310,59.339,NULL,0),
(1100258048,24,-7504.521,-5507.884,58.580,NULL,0),
(1100258048,25,-7510.869,-5487.729,58.761,NULL,0),
(1100258048,26,-7513.512,-5467.301,58.058,NULL,0),
(1100258048,27,-7516.524,-5446.119,58.180,NULL,0),
(1100258048,28,-7517.310,-5426.094,57.273,NULL,0),
(1100258048,29,-7500.047,-5410.473,58.352,NULL,0),
(1100258048,30,-7483.594,-5395.288,60.123,NULL,0),
(1100258048,31,-7467.141,-5380.104,60.823,NULL,0),
(1100258048,32,-7450.346,-5363.199,60.497,NULL,0),
(1100258048,33,-7436.924,-5346.867,59.285,NULL,0),
(1100258048,34,-7422.015,-5328.287,57.182,NULL,0),
(1100258048,35,-7407.995,-5310.816,57.331,NULL,0),
(1100258048,36,-7393.983,-5293.354,57.267,NULL,0),
(1100258048,37,-7379.972,-5275.894,57.926,NULL,0),
(1100258048,38,-7365.455,-5259.826,58.268,NULL,0),
(1100258048,39,-7350.122,-5243.523,58.506,NULL,0),
(1100258048,40,-7332.766,-5231.588,59.087,NULL,0),
(1100258048,41,-7319.052,-5210.629,60.075,NULL,0),
(1100258048,42,-7306.105,-5194.218,62.532,NULL,0),
(1100258048,43,-7305.065,-5170.172,63.220,NULL,0),
(1100258048,44,-7307.331,-5148.667,62.791,NULL,0),
(1100258048,45,-7300.281,-5126.255,63.698,NULL,0),
(1100258048,46,-7290.497,-5108.351,63.614,NULL,0),
(1100258048,47,-7272.554,-5097.131,64.604,NULL,0),
(1100258048,48,-7251.814,-5093.533,68.419,NULL,0),
(1100258048,49,-7229.574,-5090.855,73.585,NULL,0),
(1100258048,50,-7206.280,-5094.089,74.616,NULL,0),
(1100258048,51,-7182.734,-5093.714,74.723,NULL,0),
(1100258048,52,-7160.994,-5089.136,74.626,NULL,0),
(1100258048,53,-7145.547,-5076.377,73.684,NULL,0),
(1100258048,54,-7121.444,-5068.587,71.534,NULL,0),
(1100258048,55,-7097.904,-5060.498,71.536,NULL,0),
(1100258048,56,-7079.099,-5053.342,76.280,NULL,0),
(1100258048,57,-7062.306,-5040.957,81.509,NULL,0),
(1100258048,58,-7050.776,-5022.768,85.190,NULL,0),
(1100258048,59,-7031.117,-5026.738,87.827,NULL,0),
(1100258048,60,-7011.663,-5034.494,90.215,NULL,0),
(1100258048,61,-6986.510,-5032.962,90.677,NULL,0),
(1100258048,62,-6963.507,-5026.730,91.525,NULL,0),
(1100258048,63,-6943.777,-5022.493,90.065,NULL,0);

-- Taking the quest starts the escort with the player as its target: SmartAI gives the credit at the end, fails the quest on his
-- death or when the player is too far, and takes the quest-giver flag off while he walks. 10 s despawn at the end.
DELETE FROM `smart_scripts` WHERE `entryorguid`=258048 AND `source_type`=0 AND `id`=20;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_param1`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`comment`) VALUES
(258048,0,20,0,19,100,94556,53,0,1100258048,0,94556,10000,7,'Jom-jom - On quest 94556 accepted - Start the escort to Clugfist (Jom-jom''s Escape)');
