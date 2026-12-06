-- Riverglades (WoW Forever): Eastsea Bombardiers 257916 under the water at the pirate ships (apennismightier's audit, BUGS-ALL 470).
-- Everlake's spawns (2026_11_20_96, GPL-3, credit Everlake) put 35 bombardiers over the sea east of the ships (y -6050 to -6353),
-- each on the sea bed (z -19.6 to 6.6), wandering 5 yd. Live, Wowhead Forever npc=257916 (PC read 2026-11-30) pins 32 spots: 24 on
-- the land group we also have (y -5655 to -5796, unchanged here) and only 8 over the water, all on the three ships: 3 on the ship by
-- the southern cannon ammunition (88.3-88.6, 25.4-25.8), 3 on Admiral Lamora's (90.2-90.7, 28.8-29.5) and 2 on Captain Bentcoin's
-- (90.4-90.5, 39.2). The other 27 sea spawns are gone; 8 of the 35 move to those spots, on the deck .playerbot groundz finds there
-- on dev (2026-11-30, bomb1130b): the top deck (12.35-13.54, where the cannon ammunition and the captains stand), Bentcoin's raised
-- deck 16.67 at C1, and the 6.79 platform at B1, the only surface there over the sea bed. They stand still (no wander), so they do
-- not walk off a deck into the sea. Riverglades % to world: X = -6466.666 - 3233.334 * y% / 100, Y = -1891.666 - 4850 * x% / 100.
-- Wowhead comment 2026-11-14: their dynamite has a big radius and pulls more of them, which a few on each deck keeps. Safe to run again.

DELETE FROM `creature` WHERE `id`=257916 AND `guid` IN (920004784,920004803,920004806,920004808,920004810,920004816,920004817,920004818,920004819,
    920004821,920004825,920004833,920004836,920004837,920004839,920004845,920004848,920004851,920004856,920004858,920004859,920004860,920004862,
    920004863,920004865,920004867,920004868);

UPDATE `creature` SET `position_x`=-7300.9, `position_y`=-6174.2, `position_z`=12.69, `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004802 AND `id`=257916;
UPDATE `creature` SET `position_x`=-7291.2, `position_y`=-6183.9, `position_z`=12.53, `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004866 AND `id`=257916;
UPDATE `creature` SET `position_x`=-7287.9, `position_y`=-6188.8, `position_z`=12.35, `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004869 AND `id`=257916;
UPDATE `creature` SET `position_x`=-7397.9, `position_y`=-6266.4, `position_z`=6.79,  `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004853 AND `id`=257916;
UPDATE `creature` SET `position_x`=-7407.6, `position_y`=-6285.8, `position_z`=13.54, `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004844 AND `id`=257916;
UPDATE `creature` SET `position_x`=-7420.5, `position_y`=-6290.6, `position_z`=13.36, `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004800 AND `id`=257916;
UPDATE `creature` SET `position_x`=-7734.1, `position_y`=-6276.1, `position_z`=16.67, `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004814 AND `id`=257916;
UPDATE `creature` SET `position_x`=-7734.1, `position_y`=-6280.9, `position_z`=13.96, `wander_distance`=0, `MovementType`=0 WHERE `guid`=920004785 AND `id`=257916;
