-- Ghostmaw 263380 (Riverglades rare crocolisk, BUGS-ALL 470): dev had two of him. 47221000 walks the river (2026_11_30_57,
-- path 472210000, from Wowhead Forever's 40 pins along it); 48151271 (riverglades-live-1127) stood still where Karrz's live
-- sniff saw him, 20 yd from that route's north end. One rare, one Ghostmaw: the sniff caught the walking one on his way, so the
-- standing copy goes. Safe to run again.
DELETE FROM `creature_addon` WHERE `guid`=48151271;
DELETE FROM `creature` WHERE `guid`=48151271 AND `id`=263380;
