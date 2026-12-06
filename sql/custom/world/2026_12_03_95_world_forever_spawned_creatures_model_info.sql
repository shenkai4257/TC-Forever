-- Spawned creatures that never appear: the display their creature_template_model lists has no creature_model_info row, so the server
-- cannot create them (same cause as Annabella Junelight / Idrieth Mossgrove, 2026_12_03_99, and the Cozy Sleeping Bag, 2026_11_29_61).
-- List from the dev world DB (missing-model-info-1203.txt, 12-03 20:45, 19 rows; 147963 and 148588 are in 2026_12_03_99).
-- Every display is in the 1.15/1.60 client (CreatureDisplayInfo 70532). Values: the radius and reach our other displays of the same
-- client model use, per unit of CreatureModelScale, times this display's scale (most common value among them). The two goods
-- baskets/crates use a model no other display shares, so they get a small-object 0.5 / 1.0 (INFERRED).
--   114451 211764 Gefell; model 7661 scale 1.0: 1138 of 1241 displays of that model -> 0.306 / 1.5
--   114452 211765 Gemela; model 7599 scale 1.0: 655 of 702 displays of that model -> 0.208 / 1.5
--   117131 217588 Arbor Tarantula; model 63 scale 0.1: 9 of 27 displays of that model -> 0.2462 / 0.125
--   118042 221267 Shredder 9000; model 176 scale 3.5: 4 of 5 displays of that model -> 1.19 / 7.0
--   119778 221334 Ghamoo-Raja; model 173 scale 1.5: 16 of 20 displays of that model -> 0.525 / 1.2
--   137433 252457 Mazzogore (Hyjal elite demon); model 551 scale 1.3: 7 of 15 displays of that model -> 1.2589 / 1.3
--   139815 256738 Basket of Alchemy Goods, 256741 Basket of Textile Supplies; single-display model, no reference: INFERRED small object -> 0.5 / 1.0
--   139816 256739 Crate of Blacksmithing Goods; single-display model, no reference: INFERRED small object -> 0.5 / 1.0
--   144954 267065 Syndicate Smuggler; model 7661 scale 1.0: 1138 of 1241 displays of that model -> 0.306 / 1.5
--   149297 267182 Ve'ho Manyhorns; model 7369 scale 1.0: 298 of 314 displays of that model -> 0.389 / 1.5
--   147042 272377 Methuselah Crab; model 132 scale 2.0: 6 of 24 displays of that model -> 2.0 / 2.5
--   148733 276799 Gabrandal Matters; model 7661 scale 1.0: 1138 of 1241 displays of that model -> 0.306 / 1.5
--   149026 277042 Teuren Vineshade; model 7369 scale 1.0: 298 of 314 displays of that model -> 0.389 / 1.5
--   148845 277287 Dwyer; model 5408 scale 1.0: 717 of 765 displays of that model -> 0.347 / 1.5
--   149118 277881 Bloodwing Bat; model 411 scale 0.51: 8 of 20 displays of that model -> 0.1785 / 0.765
-- Safe to run again.
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(114451,0.306,1.5,0,0),
(114452,0.208,1.5,0,0),
(117131,0.2462,0.125,0,0),
(118042,1.19,7.0,0,0),
(119778,0.525,1.2,0,0),
(137433,1.2589,1.3,0,0),
(139815,0.5,1.0,0,0),
(139816,0.5,1.0,0,0),
(144954,0.306,1.5,0,0),
(149297,0.389,1.5,0,0),
(147042,2.0,2.5,0,0),
(148733,0.306,1.5,0,0),
(149026,0.389,1.5,0,0),
(148845,0.347,1.5,0,0),
(149118,0.1785,0.765,0,0);
