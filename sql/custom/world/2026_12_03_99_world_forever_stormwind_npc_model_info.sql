-- Annabella Junelight (274940) and Idrieth Mossgrove (276318), live Stormwind NPCs spawned from the 11-22 sniff (guids 46130017,
-- 46130018), never appeared: their only displays (147963, 148588) have no creature_model_info row, so the server cannot create
-- them (same as the Cozy Sleeping Bag, 2026_11_29_61). Found by the krazore-1203 check (12-03): "not in sight" at their spawns.
-- Both displays are in the 1.15/1.60 client (CreatureDisplayInfo 70532): 147963 uses model 7599, 148588 model 7369. Values are the
-- ones our other displays of the same model use (7599: 639 displays at 0.208 / 1.5; 7369: 270 displays at 0.389 / 1.5).
-- Safe to run again.
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(147963,0.208,1.5,0,0),
(148588,0.389,1.5,0,0);
