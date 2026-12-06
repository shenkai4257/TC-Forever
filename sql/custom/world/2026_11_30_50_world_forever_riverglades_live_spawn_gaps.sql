-- Riverglades: creatures Karrz's live capture of 2026-11-30 20:15 (a Horde rogue riding through, 20:23-20:29) saw where our world has
-- no spawn of the same creature within 15 yd (riverglades-live-gap-1130, 107 sightings). Live beats map pins and estimates.
-- Positions and facing are where live showed each one when it came into view, so a walker can be a few yards off its spawn
-- point. Movement: seen standing = no movement; seen moving = random movement 5 yd (10 yd where live's own wander was 10).
-- INFERRED: respawn 300 s (our Riverglades spawns' value) and the movement of walkers.
-- 1. Where 2026_11_30_88 (apennismightier's QuestieDB spots, an estimated count) put a Rog'mar Poacher, Roving Tallstrider or
--    Shore Crawler, the nearest of those moves onto the live spot instead of adding one more (12 moved).
-- 2. Sergeant Riftan, a single NPC, stood 15 yd from live: moved there.
-- 3. The other sightings are new spawns, guids 48165100 and up (only for a creature our world has a template for).
-- Not here: Ghostmaw (live saw him on his patrol; Wowhead Forever: he walks the river from the waterfall at 64,36 to the south
-- coast, ~2 min respawn; a path of his own is a separate fix). Safe to run again.

-- 1.
UPDATE `creature` SET `position_x`=-8107.75, `position_y`=-5019.81, `position_z`=40.01, `orientation`=0.869, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600111 AND `id`=259052;   -- Rog'mar Poacher, was 68 yd away
UPDATE `creature` SET `position_x`=-8091.58, `position_y`=-5003.66, `position_z`=36.44, `orientation`=1.071, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600112 AND `id`=259052;   -- Rog'mar Poacher, was 88 yd away
UPDATE `creature` SET `position_x`=-8082.83, `position_y`=-5049.55, `position_z`=41.17, `orientation`=3.4, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600114 AND `id`=259052;   -- Rog'mar Poacher, was 87 yd away
UPDATE `creature` SET `position_x`=-8078.66, `position_y`=-4973.08, `position_z`=28.32, `orientation`=4.054, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600115 AND `id`=259052;   -- Rog'mar Poacher, was 88 yd away
UPDATE `creature` SET `position_x`=-8070.66, `position_y`=-5017.65, `position_z`=34.01, `orientation`=5.511, `wander_distance`=0, `MovementType`=0 WHERE `guid`=987600113 AND `id`=259052;   -- Rog'mar Poacher, was 136 yd away
UPDATE `creature` SET `position_x`=-8058.28, `position_y`=-4948.99, `position_z`=26.0, `orientation`=4.4, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600107 AND `id`=259052;   -- Rog'mar Poacher, was 262 yd away
UPDATE `creature` SET `position_x`=-8036.19, `position_y`=-5054.77, `position_z`=39.55, `orientation`=2.362, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600108 AND `id`=259052;   -- Rog'mar Poacher, was 263 yd away
UPDATE `creature` SET `position_x`=-8025.13, `position_y`=-4998.94, `position_z`=35.97, `orientation`=5.528, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600104 AND `id`=259052;   -- Rog'mar Poacher, was 347 yd away
UPDATE `creature` SET `position_x`=-8221.12, `position_y`=-5119.08, `position_z`=38.11, `orientation`=5.684, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600221 AND `id`=263348;   -- Roving Tallstrider, was 27 yd away
UPDATE `creature` SET `position_x`=-8204.09, `position_y`=-5191.48, `position_z`=36.99, `orientation`=4.171, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600224 AND `id`=263348;   -- Roving Tallstrider, was 28 yd away
UPDATE `creature` SET `position_x`=-7996.88, `position_y`=-5141.28, `position_z`=40.94, `orientation`=1.728, `wander_distance`=5, `MovementType`=1 WHERE `guid`=987600228 AND `id`=263348;   -- Roving Tallstrider, was 152 yd away
UPDATE `creature` SET `position_x`=-8056.18, `position_y`=-5756.44, `position_z`=0.48, `orientation`=1.478, `wander_distance`=10.0, `MovementType`=1 WHERE `guid`=987600936 AND `id`=256807;   -- Shore Crawler, was 1 yd away

-- 2.
UPDATE `creature` SET `position_x`=-8053.08, `position_y`=-3381.36, `position_z`=165.76, `orientation`=2.376 WHERE `guid`=25802300 AND `id`=258023;

-- 3. 93 new spawns.
DELETE FROM `creature` WHERE `guid` BETWEEN 48165100 AND 48165192;
DROP TEMPORARY TABLE IF EXISTS `tmp_rglive`;
CREATE TEMPORARY TABLE `tmp_rglive` SELECT * FROM `creature` WHERE 0;
INSERT INTO `tmp_rglive` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48165100,272313,0,0,0,'0',0,0,0,-1,0,0,-8321.25,-5775.5,-21.44,2.436,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Brineshell Clacker
(48165101,272315,0,0,0,'0',0,0,0,-1,0,0,-8173.98,-5800.33,-13.89,0.973,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Brineshell Snapper
(48165102,258686,0,0,0,'0',0,0,0,-1,0,0,-8095.82,-3344.5,161.85,2.573,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Farholde Lookout
(48165103,258686,0,0,0,'0',0,0,0,-1,0,0,-8092.49,-3336.89,162.85,2.746,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Farholde Lookout
(48165104,13321,0,0,0,'0',0,0,0,-1,0,0,-7828.81,-4086.87,121.78,5.716,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Frog
(48165105,13321,0,0,0,'0',0,0,0,-1,0,0,-7793.32,-4094.49,119.68,5.807,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Frog
(48165106,13321,0,0,0,'0',0,0,0,-1,0,0,-7762.36,-4150.87,121.12,5.561,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Frog
(48165107,13321,0,0,0,'0',0,0,0,-1,0,0,-7758.07,-4102.29,118.65,5.807,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Frog
(48165108,13321,0,0,0,'0',0,0,0,-1,0,0,-7741.72,-4146.27,119.71,5.807,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Frog
(48165109,263369,0,0,0,'0',0,0,0,-1,0,0,-8040.47,-5201.97,41.25,2.513,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- G45-B4G
(48165110,263307,0,0,0,'0',0,0,0,-1,0,0,-8262.59,-4966.66,22.91,6.105,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Glade Viper
(48165111,259269,0,0,0,'0',0,0,0,-1,0,0,-8615.79,-3151.01,201.05,5.67,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165112,259269,0,0,0,'0',0,0,0,-1,0,0,-8473.13,-3131.31,188.22,0.051,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165113,259269,0,0,0,'0',0,0,0,-1,0,0,-8400.4,-3158.39,188.88,2.625,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165114,259269,0,0,0,'0',0,0,0,-1,0,0,-8283.5,-3286.67,155.94,2.815,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165115,259269,0,0,0,'0',0,0,0,-1,0,0,-8259.2,-3356.36,151.17,3.73,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165116,259269,0,0,0,'0',0,0,0,-1,0,0,-8249.52,-3418.75,163.58,1.795,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165117,259269,0,0,0,'0',0,0,0,-1,0,0,-8163.32,-3455.02,153.48,2.407,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165118,259269,0,0,0,'0',0,0,0,-1,0,0,-8152.24,-3350.46,150.25,0.164,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165119,259269,0,0,0,'0',0,0,0,-1,0,0,-8131.88,-3284.3,158.12,2.337,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165120,259269,0,0,0,'0',0,0,0,-1,0,0,-8068.93,-3255.56,159.36,1.277,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165121,259269,0,0,0,'0',0,0,0,-1,0,0,-8006.0,-3595.94,135.19,4.237,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165122,259269,0,0,0,'0',0,0,0,-1,0,0,-7997.63,-3689.17,104.56,3.949,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- High Plains Buzzard
(48165123,258588,0,0,0,'0',0,0,0,-1,0,0,-7930.05,-4582.05,9.81,5.313,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Jumbo Crawfish
(48165124,263343,0,0,0,'0',0,0,0,-1,0,0,-8257.1,-5031.48,30.38,6.197,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Low Plains Buzzard
(48165125,263343,0,0,0,'0',0,0,0,-1,0,0,-8178.07,-5081.51,37.55,4.624,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Low Plains Buzzard
(48165126,263343,0,0,0,'0',0,0,0,-1,0,0,-8177.94,-4967.61,23.07,2.91,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Low Plains Buzzard
(48165127,263343,0,0,0,'0',0,0,0,-1,0,0,-8111.16,-5115.55,41.38,3.163,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Low Plains Buzzard
(48165128,263343,0,0,0,'0',0,0,0,-1,0,0,-8066.9,-5277.86,43.21,4.308,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Low Plains Buzzard
(48165129,255851,0,0,0,'0',0,0,0,-1,0,0,-8114.58,-5431.41,36.25,3.779,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165130,255851,0,0,0,'0',0,0,0,-1,0,0,-8071.95,-5376.09,43.54,6.279,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165131,255851,0,0,0,'0',0,0,0,-1,0,0,-8049.5,-5548.84,15.13,5.7,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165132,255851,0,0,0,'0',0,0,0,-1,0,0,-8044.74,-5375.81,47.68,1.434,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165133,255851,0,0,0,'0',0,0,0,-1,0,0,-8036.73,-5365.29,49.11,2.876,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165134,255851,0,0,0,'0',0,0,0,-1,0,0,-7803.46,-4107.94,122.55,3.223,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165135,255851,0,0,0,'0',0,0,0,-1,0,0,-7802.74,-4057.86,127.34,4.009,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165136,255851,0,0,0,'0',0,0,0,-1,0,0,-7788.7,-3965.49,135.92,5.353,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165137,255851,0,0,0,'0',0,0,0,-1,0,0,-7787.88,-4010.77,133.86,5.542,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165138,255851,0,0,0,'0',0,0,0,-1,0,0,-7787.58,-4169.96,123.17,2.464,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165139,255851,0,0,0,'0',0,0,0,-1,0,0,-7776.5,-4263.32,112.39,5.739,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165140,255851,0,0,0,'0',0,0,0,-1,0,0,-7751.03,-4289.43,111.42,6.138,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165141,255851,0,0,0,'0',0,0,0,-1,0,0,-7719.15,-4426.35,75.89,3.891,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Mature Paletusk
(48165142,255890,0,0,0,'0',0,0,0,-1,0,0,-8228.67,-5782.74,6.04,0.07,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165143,255890,0,0,0,'0',0,0,0,-1,0,0,-8223.16,-5708.79,6.11,5.546,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165144,255890,0,0,0,'0',0,0,0,-1,0,0,-8220.24,-5787.08,6.1,2.697,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165145,255890,0,0,0,'0',0,0,0,-1,0,0,-8215.07,-5776.02,5.81,3.592,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165146,255890,0,0,0,'0',0,0,0,-1,0,0,-8193.47,-5738.66,4.09,1.81,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165147,255890,0,0,0,'0',0,0,0,-1,0,0,-8187.72,-5719.25,3.27,1.49,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165148,255890,0,0,0,'0',0,0,0,-1,0,0,-8181.75,-5640.27,3.15,0.157,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165149,255890,0,0,0,'0',0,0,0,-1,0,0,-8175.97,-5620.27,4.19,0.733,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165150,255890,0,0,0,'0',0,0,0,-1,0,0,-8170.37,-5572.24,3.58,6.115,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165151,255890,0,0,0,'0',0,0,0,-1,0,0,-8164.42,-5690.35,3.24,3.77,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165152,255890,0,0,0,'0',0,0,0,-1,0,0,-8152.31,-5727.57,3.26,2.007,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165153,255890,0,0,0,'0',0,0,0,-1,0,0,-8130.17,-5760.71,3.43,3.282,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165154,255890,0,0,0,'0',0,0,0,-1,0,0,-8128.57,-5657.52,3.66,2.427,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165155,255890,0,0,0,'0',0,0,0,-1,0,0,-8125.61,-5652.15,3.92,2.887,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165156,255890,0,0,0,'0',0,0,0,-1,0,0,-8100.66,-5737.8,1.29,1.728,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Powderfuse Bruiser
(48165157,721,0,0,0,'0',0,0,0,-1,0,0,-8616.52,-3172.32,204.35,3.604,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165158,721,0,0,0,'0',0,0,0,-1,0,0,-8445.99,-3153.7,188.83,6.225,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165159,721,0,0,0,'0',0,0,0,-1,0,0,-8398.81,-3155.74,188.53,4.683,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165160,721,0,0,0,'0',0,0,0,-1,0,0,-8148.77,-5257.39,39.64,4.294,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165161,721,0,0,0,'0',0,0,0,-1,0,0,-8049.24,-5356.0,45.18,0.87,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165162,721,0,0,0,'0',0,0,0,-1,0,0,-8002.42,-3699.29,103.72,0.113,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165163,721,0,0,0,'0',0,0,0,-1,0,0,-7862.64,-4521.77,36.25,1.211,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165164,721,0,0,0,'0',0,0,0,-1,0,0,-7801.16,-4051.66,127.58,4.685,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165165,721,0,0,0,'0',0,0,0,-1,0,0,-7772.48,-4172.88,123.18,0.666,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165166,721,0,0,0,'0',0,0,0,-1,0,0,-7767.01,-4279.24,111.26,2.337,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165167,721,0,0,0,'0',0,0,0,-1,0,0,-7756.28,-4312.57,109.27,3.746,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165168,721,0,0,0,'0',0,0,0,-1,0,0,-7741.84,-4383.48,91.25,1.62,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165169,721,0,0,0,'0',0,0,0,-1,0,0,-7725.52,-4452.22,68.45,2.946,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rabbit
(48165170,4075,0,0,0,'0',0,0,0,-1,0,0,-7919.84,-4493.15,33.61,0.54,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rat
(48165171,255774,0,0,0,'0',0,0,0,-1,0,0,-8518.96,-3026.27,189.01,1.924,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Redridge Scout
(48165172,255774,0,0,0,'0',0,0,0,-1,0,0,-8338.36,-3278.01,166.02,2.348,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Redridge Scout
(48165173,255774,0,0,0,'0',0,0,0,-1,0,0,-8302.11,-3325.87,155.83,2.524,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Redridge Scout
(48165174,255774,0,0,0,'0',0,0,0,-1,0,0,-8194.27,-3446.07,159.19,5.268,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Redridge Scout
(48165175,255772,0,0,0,'0',0,0,0,-1,0,0,-8537.51,-3008.16,189.03,2.355,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Redridge Trapper
(48165176,255996,0,0,0,'0',0,0,0,-1,0,0,-7952.84,-4706.22,23.94,4.568,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rog'mar Grunt
(48165177,255996,0,0,0,'0',0,0,0,-1,0,0,-7910.51,-4749.37,20.11,6.254,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Rog'mar Grunt
(48165178,260569,0,0,0,'0',0,0,0,-1,0,0,-8134.62,-5768.54,3.43,0.509,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Shady Smuggler
(48165179,260569,0,0,0,'0',0,0,0,-1,0,0,-8133.09,-5767.81,3.48,3.553,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Shady Smuggler
(48165180,260569,0,0,0,'0',0,0,0,-1,0,0,-8121.09,-5699.57,3.93,4.413,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Shady Smuggler
(48165181,1412,0,0,0,'0',0,0,0,-1,0,0,-7802.53,-3988.47,135.57,1.105,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Squirrel
(48165182,1412,0,0,0,'0',0,0,0,-1,0,0,-7749.62,-4020.81,136.01,1.246,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Squirrel
(48165183,1420,0,0,0,'0',0,0,0,-1,0,0,-7982.79,-4590.29,10.34,0.558,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Toad
(48165184,1420,0,0,0,'0',0,0,0,-1,0,0,-7916.26,-4580.72,10.7,1.791,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Toad
(48165185,256798,0,0,0,'0',0,0,0,-1,0,0,-7917.51,-4478.34,32.79,4.054,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Twilight Neophyte
(48165186,256798,0,0,0,'0',0,0,0,-1,0,0,-7886.73,-4466.9,32.21,1.116,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Twilight Neophyte
(48165187,256952,0,0,0,'0',0,0,0,-1,0,0,-7923.61,-4497.9,32.97,4.797,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),   -- Twilight Raider
(48165188,258331,0,0,0,'0',0,0,0,-1,0,0,-8572.4,-3160.19,199.06,2.451,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Young Paletusk
(48165189,258331,0,0,0,'0',0,0,0,-1,0,0,-8499.09,-3067.53,187.09,2.383,300,10.0,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Young Paletusk
(48165190,258331,0,0,0,'0',0,0,0,-1,0,0,-8442.22,-3143.85,188.09,4.338,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Young Paletusk
(48165191,258331,0,0,0,'0',0,0,0,-1,0,0,-8433.81,-3094.09,187.64,5.034,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),   -- Young Paletusk
(48165192,258331,0,0,0,'0',0,0,0,-1,0,0,-8406.79,-3204.79,182.94,3.191,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0);   -- Young Paletusk
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT t.`guid`,t.`id`,t.`map`,t.`zoneId`,t.`areaId`,t.`spawnDifficulties`,t.`phaseUseFlags`,t.`PhaseId`,t.`PhaseGroup`,t.`terrainSwapMap`,t.`modelid`,t.`equipment_id`,t.`position_x`,t.`position_y`,t.`position_z`,t.`orientation`,t.`spawntimesecs`,t.`wander_distance`,t.`currentwaypoint`,t.`curHealthPct`,t.`MovementType`,t.`npcflag`,t.`unit_flags`,t.`unit_flags2`,t.`unit_flags3`,t.`ScriptName`,t.`StringId`,t.`VerifiedBuild`
FROM `tmp_rglive` t WHERE EXISTS (SELECT 1 FROM `creature_template` c WHERE c.`entry`=t.`id`);
DROP TEMPORARY TABLE `tmp_rglive`;
