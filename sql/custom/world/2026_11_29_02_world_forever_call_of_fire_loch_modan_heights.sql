-- Call of Fire 94467 (dwarf shaman, Loch Modan): the Brazier of the Dormant Flame 61934 and the Minor Manifestation of Fire 5893
-- were spawned at a guessed height (2026_11_08_60: 476.5 / 476.6). The ground there is at 477.67 (GM .gps on dev, 29 Nov 2026,
-- Loch Modan 64.52 31.79), so both sat about 1.2 yd inside the peak: no brazier to see on the hilltop and the elemental fell
-- through the ground (Discord, Max Yari, 28 Nov). Braldir Ashmantle and the shrine focus at 457.5 were checked at the same time
-- and are right. Each UPDATE only matches the old height, so it is safe to run again.
UPDATE `gameobject` SET `position_z` = 477.67 WHERE `guid` = 21311081 AND `id` = 61934 AND ABS(`position_z` - 476.5) < 0.01;
UPDATE `creature` SET `position_z` = 477.75 WHERE `guid` = 21311080 AND `id` = 5893 AND ABS(`position_z` - 476.6) < 0.01;
