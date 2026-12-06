-- Riverglades (WoW Forever): quest objects inside or under the ground (apennismightier, Discord bug-report 2026-11-29, BUGS-ALL
-- row 470: "quests where you have to loot items sitting on the ground are unreachable, due to them being below the ground").
-- Every spawn of every Riverglades quest object (QuestSortID 16591 objectives and their loot objects, 227 spawns) was checked on dev
-- against the terrain and every model surface under it (.playerbot groundz, 2026-11-29). These 23 stood more than 0.15 yd under
-- the nearest surface or floated more than 0.6 yd over it; each goes onto that surface. The worst were four of the six Bundles of
-- Wood of High Stakes 96009, 20 to 32 yd under the hillside, and the Rotflesh Mushroom, 2 yd in the ground. The Discarded Doll
-- (All That's Left 94858) lay on the terrain under the house floor: it goes onto the floor (32.83), the lowest surface over it.
-- Left for a later file: the Burned Memorial Candle 642517 (In Memoriam 95615, a chapel with three floors) and the Cubic Draconia
-- 648590 (Proof of Profit 95934, 80 yd under every surface), whose floor needs the live spot.
-- Safe to run again (each row is set by guid and object id).
UPDATE `gameobject` SET `position_z`=25.52 WHERE `guid`=920001055 AND `id`=616740; -- Feed Satchel, was 25.09
UPDATE `gameobject` SET `position_z`=32.83 WHERE `guid`=920001057 AND `id`=622001; -- Discarded Doll, was 31.67
UPDATE `gameobject` SET `position_z`=24.26 WHERE `guid`=47210001 AND `id`=623246; -- Twilight Page, was 24.07
UPDATE `gameobject` SET `position_z`=23.77 WHERE `guid`=47210006 AND `id`=626594; -- Fresh Manure, was 23.15
UPDATE `gameobject` SET `position_z`=24.34 WHERE `guid`=47210008 AND `id`=626594; -- Fresh Manure, was 23.28
UPDATE `gameobject` SET `position_z`=24.61 WHERE `guid`=47210009 AND `id`=626594; -- Fresh Manure, was 23.45
UPDATE `gameobject` SET `position_z`=61.63 WHERE `guid`=47610090 AND `id`=629451; -- Powder Keg, was 61.07
UPDATE `gameobject` SET `position_z`=61.12 WHERE `guid`=47610096 AND `id`=629451; -- Powder Keg, was 60.55
UPDATE `gameobject` SET `position_z`=61.12 WHERE `guid`=47610097 AND `id`=629451; -- Powder Keg, was 60.55
UPDATE `gameobject` SET `position_z`=27.04 WHERE `guid`=47210012 AND `id`=629484; -- Hay Bale, was 29.0
UPDATE `gameobject` SET `position_z`=27.27 WHERE `guid`=47210013 AND `id`=629484; -- Hay Bale, was 28.99
UPDATE `gameobject` SET `position_z`=118.75 WHERE `guid`=920001060 AND `id`=630588; -- Rotflesh Mushroom, was 116.54
UPDATE `gameobject` SET `position_z`=39.15 WHERE `guid`=47210014 AND `id`=645233; -- Fresh Apple, was 38.9
UPDATE `gameobject` SET `position_z`=40.26 WHERE `guid`=47210016 AND `id`=645233; -- Fresh Apple, was 39.68
UPDATE `gameobject` SET `position_z`=36.28 WHERE `guid`=47210019 AND `id`=645233; -- Fresh Apple, was 37.44
UPDATE `gameobject` SET `position_z`=35.64 WHERE `guid`=47210022 AND `id`=645516; -- Bundle of Wood, was 13.09
UPDATE `gameobject` SET `position_z`=45.83 WHERE `guid`=47210023 AND `id`=645516; -- Bundle of Wood, was 16.08
UPDATE `gameobject` SET `position_z`=34.89 WHERE `guid`=47210024 AND `id`=645516; -- Bundle of Wood, was 13.1
UPDATE `gameobject` SET `position_z`=48.0 WHERE `guid`=47210025 AND `id`=645516; -- Bundle of Wood, was 16.16
UPDATE `gameobject` SET `position_z`=12.91 WHERE `guid`=47210026 AND `id`=645516; -- Bundle of Wood, was 12.74
UPDATE `gameobject` SET `position_z`=24.81 WHERE `guid`=47210028 AND `id`=649232; -- Marsh Gas Vent, was 25.6
UPDATE `gameobject` SET `position_z`=24.59 WHERE `guid`=47210030 AND `id`=649232; -- Marsh Gas Vent, was 25.41
UPDATE `gameobject` SET `position_z`=22.58 WHERE `guid`=47210033 AND `id`=649232; -- Marsh Gas Vent, was 23.18
