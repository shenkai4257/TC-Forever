-- Azshara and Blasted Lands (WoW Forever): model data for the seven new displays _80 uses. Without a creature_model_info row
-- a creature does not load ("invalid model ... can't load", dev 2026-12-03), so the Sin'dorei Tome, the blood elves
-- (Arcanists, Suncrest, Lydrea, and Magister Hawkhelm from 2026_11_20_70), Calefactus and Vek'zol never appeared.
-- The displays are in the client's CreatureDisplayInfo (build 70532 file: model and scale below). Sizes come from the
-- displays of the same model our world already has, per 1.0 of display scale (the value most of them share):
--   144435/144437 blood elf male (model 8102) and 130233/144436 blood elf female (model 8103): 0.383 / 1.5 (as 9 and 8 others).
--   118830 Calefactus (model 1451, core hound, scale 1): 0.35 / 4 (all 5 others: 1.05/12 at scale 3 ... 0.35/4 at scale 1).
--   130228 Vek'zol (model 551, display scale 2): 0.9685 / 1 per scale (10 of 15 others) = 1.937 / 2.
--   130536 Sin'dorei Tome of Summoning (model 16152, no other display uses it): 0.5 / 1, INFERRED (a small book NPC).
-- VerifiedBuild -1 marks them as derived. Safe to run again.
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (118830,130228,130233,130536,144435,144436,144437);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(118830,0.35,4,0,-1),
(130228,1.937,2,0,-1),
(130233,0.383,1.5,0,-1),
(130536,0.5,1,0,-1),
(144435,0.383,1.5,0,-1),
(144436,0.383,1.5,0,-1),
(144437,0.383,1.5,0,-1);
