-- Cozy Sleeping Bag 211527 (BUGS-ALL row 338, VoldemarGreed "bugs 11": "does not appear on the ground"). Its Unfurl spell 429961
-- gives the rest aura (works) and summons the Cozy Sleeping Bag 214589 (display 116110). Display 116110 had no
-- creature_model_info row, and a creature whose model has no model info cannot be created ("has invalid model ... can't load"),
-- so the summon failed every time and the bag never showed.
-- INFERRED: bounding radius / combat reach (no live sniff of this display); it never fights, so they only size its hit box.
-- Safe to run again (only adds the row if it is missing, never overwrites a real one).
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(116110,0.5,1.0,0,0);
