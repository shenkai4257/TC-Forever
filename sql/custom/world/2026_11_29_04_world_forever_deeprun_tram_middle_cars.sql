-- Deeprun Tram: the middle car of each train still drove into the station wall (Mansen and Nimlos, 0.1.40). 2026_11_22_12 grouped
-- the six Subway cars into trains by their rotation, but the client moves each car along its own TransportAnimation path
-- (71139: TransportAnimation.db2), and the paths say otherwise:
--   176080, 176081, 176085 move -y (toward Stormwind) and start 0 / 433 / 867 ms apart: the train at the Ironforge end
--   176084, 176082, 176083 move +y (toward Ironforge) and start 0 / 433 / 867 ms apart: the train at the Stormwind end
-- The first car to start is the one in front. Played from these spots, each train keeps its cars 19-20 yards apart for the whole
-- 143.3 s loop and stops inside both stations; from the old spots 176081 ran 2480 yards past Stormwind and 176084 past Ironforge.
-- So 176081 and 176084 swap spots: 176081 to the middle of the Ironforge train, 176084 to the front of the Stormwind train.
-- Rotations stay as they are. Each UPDATE only matches while the row still has its old spot.
UPDATE `gameobject` SET `position_x` = -45.4005, `position_y` = 2492.79 WHERE `guid` = 30018803 AND `id` = 176081 AND `map` = 369 AND ABS(`position_y` - 8.43529) < 0.01;
UPDATE `gameobject` SET `position_x` = 4.58065, `position_y` = 28.2097 WHERE `guid` = 30018806 AND `id` = 176084 AND `map` = 369 AND ABS(`position_y` - 2492.79) < 0.01;
