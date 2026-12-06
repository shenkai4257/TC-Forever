-- Healer weapons: live gives healing AND a third as much spell damage (BUGS-ALL 507, dumpins). Wowhead Forever tooltips
-- (items-1201-wowhead.json, 2026-12-01) say e.g. "Increases healing done by up to 94 and damage done by up to 31". Live builds these
-- from the client's "Hybrid Healing/Spell Dam H/D" spells (list: hybridsp-1201-wowhead.json). Our 2026_11_20_41/42 rows gave only
-- "Increase Healing" spells, so these weapons lacked their spell damage; four of them (7721, 18717, 22333, 276069) had those rows.
-- Each part below keeps the healing value of the old part and swaps it for the hybrid spell of that healing value where one
-- exists, so the sums land exactly on the tooltip:
--   7721 Hand of Righteousness 94/31  = 1214407 (92/31) + 7675 (healing 2)               [rows 9900219, 9900220]
--   18717 Hammer of the Grand Crusader 135/45 = 1214416 (106/35) + 467828 (29/10)        [rows 9900268, 9900269]
--   22333 Hammer of Divine Might 135/45 = 1214416 (106/35) + 467828 (29/10)              [rows 9900286, 9900287]
--   276069 Gravetoll Gavel 127/42 = 1214432 (112/37) + 467830 (15/5)                     [rows 9900152, 9900153]
--   274430 Rock Sentinel Slicer 94/31 = 1214407 (92/31) + 7675 (healing 2)               (new; its proc is in 2026_12_01_50)
--   11923 The Hammer of Grace 124/41 = 1214416 (106/35) + 1214395 (18/6)                 (new; its proc is in 2026_12_01_50)
--   22315 Hammer of Revitalization 131/43 = 1214413 (103/35) + 1214398 (24/8) + 7676 (healing 4)  (new; INFERRED split, no
--         single hybrid or pair of hybrids sums to 131/43; the totals match the tooltip)
-- The UPDATEs only touch rows still holding the old spell, so they are safe to run again.
UPDATE `item_effect` SET `SpellID`=1214407 WHERE `ID`=9900219 AND `SpellID`=23593;
UPDATE `item_effect` SET `SpellID`=1214416 WHERE `ID` IN (9900268,9900286) AND `SpellID`=23264;
UPDATE `item_effect` SET `SpellID`=467828 WHERE `ID` IN (9900269,9900287) AND `SpellID`=9316;
UPDATE `item_effect` SET `SpellID`=1214432 WHERE `ID`=9900152 AND `SpellID`=461951;
UPDATE `item_effect` SET `SpellID`=467830 WHERE `ID`=9900153 AND `SpellID`=7681;
DELETE FROM `item_effect` WHERE `ID` BETWEEN 99085083 AND 99085089;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(99085083,0,1,0,-1,-1,0,1214407,0,0,0),
(99085084,0,1,0,-1,-1,0,7675,0,0,0),
(99085085,0,1,0,-1,-1,0,1214416,0,0,0),
(99085086,0,1,0,-1,-1,0,1214395,0,0,0),
(99085087,0,1,0,-1,-1,0,1214413,0,0,0),
(99085088,0,1,0,-1,-1,0,1214398,0,0,0),
(99085089,0,1,0,-1,-1,0,7676,0,0,0);
DELETE FROM `item_x_item_effect` WHERE `ID` BETWEEN 99085083 AND 99085089;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(99085083,99085083,274430,0),
(99085084,99085084,274430,0),
(99085085,99085085,11923,0),
(99085086,99085086,11923,0),
(99085087,99085087,22315,0),
(99085088,99085088,22315,0),
(99085089,99085089,22315,0);
