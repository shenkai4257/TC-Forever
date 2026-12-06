-- WoW Forever: Head Scratcher 92446 (Mount Hyjal, Horde), the real fix to kit 6, and the hold (2026_12_05_85) lifted.
-- Head Scratcher 251199 uses display 136876, which had no creature_model_info row. Without one a creature cannot be created
-- (ObjectMgr::GetCreatureModelRandomGender returns nothing, as with the Azshara displays in 2026_12_03_83), so on dev af183 even a
-- GM ".npc add temp" of 251199 made nothing, and the carcass summon (1253108 -> 1253298) had nothing to place.
-- 136876 is bear model 83 at display scale 1.5 (client CreatureDisplayInfo, build 70532 file). Size: the usual bear values per 1.0
-- of display scale (0.347 bounding radius, 1.5 combat reach) times 1.5 = 0.5205 / 2.25, INFERRED, so VerifiedBuild -1.
-- With the bear able to appear, the hold row for 92446 goes.
-- Safe to run again.
DELETE FROM `creature_model_info` WHERE `DisplayID`=136876;
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(136876,0.5205,2.25,0,-1);
DELETE FROM `disables` WHERE `sourceType`=1 AND `entry`=92446;
