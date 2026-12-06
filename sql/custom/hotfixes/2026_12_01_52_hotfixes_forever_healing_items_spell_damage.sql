-- The other healing-only items of 2026_11_20_41/42 (BUGS-ALL 507 follow-up): live gives each of them healing AND about a third as
-- much spell damage. Every total below is the Wowhead Forever tooltip (healonly-1201-wowhead.json, read 2026-12-01). Live builds
-- these from the client's "Hybrid Healing/Spell Dam H/D" spells (hybridsp-1201-wowhead.json); there is not one for every total.
-- Where a hybrid of the same healing value exists, the old part is swapped for it (rows kept). Where not, the item's old rows
-- are replaced by a new set of 2-3 spells whose healing and damage add up exactly to the tooltip (INFERRED split, totals exact).
-- Not here: Argent Crusader's "+11 spell damage against Undead" and Fist of Revelation's "+0% hit" tooltip lines (not checked).
--   263937 Skyseeker's Greatstaff 15/5: rows 9900106 now spells 467830
--   274948 Bottle of Powderfuse Port 63/21: rows 9900140,9900141 replaced by 99085100-99085101 = spells 467830 + 469481
--   275291 Staff of the Deeproar 94/31: rows 9900144,9900145 now spells 1214407 + 7675
--   275698 Yaely's Mending Tool 94/31: rows 9900149,9900150 now spells 1214407 + 7675
--   276404 Masterwork Crimson Hammer 127/42: rows 9900155,9900156 now spells 1214432 + 467830
--   279874 The Stitcher 30/10: rows 9900162,9900163 replaced by 99085102-99085104 = spells 7675 + 467443 + 1214389
--   280077 Fist of Revelation 124/41: rows 9900166,9900167 now spells 1214416 + 1214395
--   281750 Murloc Oracle's Dagger 56/18: rows 9900174,9900175,9900176 replaced by 99085105-99085107 = spells 7676 + 469481 + 1214390
--   3415 Staff of the Friar 52/17: rows 9900194,9900195 replaced by 99085108-99085110 = spells 7675 + 469481 + 1214389
--   3902 Staff of Nobles 22/7: rows 9900199 replaced by 99085111-99085112 = spells 7675 + 1214397
--   5194 Taskmaster Axe 45/15: rows 9900204,9900205,9900206 replaced by 99085113-99085115 = spells 7676 + 467143 + 1214390
--   6318 Odo's Ley Staff 52/17: rows 9900210,9900211 replaced by 99085116-99085118 = spells 7675 + 469481 + 1214389
--   6689 Wind Spirit Staff 71/23: rows 9900213,9900214 replaced by 99085119-99085121 = spells 7675 + 468590 + 1214395
--   6803 Prophetic Cane 18/6: rows 9900216 now spells 1214395
--   9457 Royal Diplomatic Scepter 75/25: rows 9900222 now spells 467549
--   11262 Orb of Lorica 18/6: rows 9900230 now spells 1214395
--   13249 Argent Crusader 135/45: rows 9900241,9900242 now spells 1214416 + 467828
--   13360 Gift of the Elven Magi 135/45: rows 9900243,9900244 now spells 1214416 + 467828
--   13958 Wyrmthalak's Shackles 20/7: rows 9900245 now spells 1214397
--   15443 Kris of Orgrimmar 33/11: rows 9900249 now spells 467647
--   15805 Penelope's Rose 22/7: rows 9900252 replaced by 99085122-99085123 = spells 7675 + 1214397
--   15827 Jadescale Breastplate 15/5: rows 9900254 now spells 467830
--   15858 Freewind Gloves 20/7: rows 9900256 now spells 1214397
--   18022 Royal Seal of Alexis 22/7: rows 9900265 replaced by 99085124-99085125 = spells 7675 + 1214397
--   21523 Fang of Korialstrasz 195/65: rows 9900282,9900283,9900284 replaced by 99085126-99085127 = spells 468592 + 1214422
--   22380 Simone's Cultivating Hammer 139/46: rows 9900290,9900291 replaced by 99085128-99085129 = spells 467647 + 1214416
--   22394 Staff of Metanoia 135/45: rows 9900294,9900295 now spells 1214416 + 467828
-- Guarded on the old spell / item, safe to run again.
UPDATE `item_effect` SET `SpellID`=467830 WHERE `ID`=9900106 AND `SpellID`=7681;
UPDATE `item_effect` SET `SpellID`=1214407 WHERE `ID`=9900144 AND `SpellID`=23593;
UPDATE `item_effect` SET `SpellID`=1214407 WHERE `ID`=9900149 AND `SpellID`=23593;
UPDATE `item_effect` SET `SpellID`=1214432 WHERE `ID`=9900155 AND `SpellID`=461951;
UPDATE `item_effect` SET `SpellID`=467830 WHERE `ID`=9900156 AND `SpellID`=7681;
UPDATE `item_effect` SET `SpellID`=1214416 WHERE `ID`=9900166 AND `SpellID`=23264;
UPDATE `item_effect` SET `SpellID`=1214395 WHERE `ID`=9900167 AND `SpellID`=9406;
UPDATE `item_effect` SET `SpellID`=1214395 WHERE `ID`=9900216 AND `SpellID`=9406;
UPDATE `item_effect` SET `SpellID`=467549 WHERE `ID`=9900222 AND `SpellID`=18045;
UPDATE `item_effect` SET `SpellID`=1214395 WHERE `ID`=9900230 AND `SpellID`=9406;
UPDATE `item_effect` SET `SpellID`=1214416 WHERE `ID`=9900241 AND `SpellID`=23264;
UPDATE `item_effect` SET `SpellID`=467828 WHERE `ID`=9900242 AND `SpellID`=9316;
UPDATE `item_effect` SET `SpellID`=1214416 WHERE `ID`=9900243 AND `SpellID`=23264;
UPDATE `item_effect` SET `SpellID`=467828 WHERE `ID`=9900244 AND `SpellID`=9316;
UPDATE `item_effect` SET `SpellID`=1214397 WHERE `ID`=9900245 AND `SpellID`=9407;
UPDATE `item_effect` SET `SpellID`=467647 WHERE `ID`=9900249 AND `SpellID`=9318;
UPDATE `item_effect` SET `SpellID`=467830 WHERE `ID`=9900254 AND `SpellID`=7681;
UPDATE `item_effect` SET `SpellID`=1214397 WHERE `ID`=9900256 AND `SpellID`=9407;
UPDATE `item_effect` SET `SpellID`=1214416 WHERE `ID`=9900294 AND `SpellID`=23264;
UPDATE `item_effect` SET `SpellID`=467828 WHERE `ID`=9900295 AND `SpellID`=9316;
DELETE FROM `item_effect` WHERE `ID` IN (9900140,9900141) AND `SpellID` IN (18038,7676);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900140,9900141) AND `ItemID`=274948;
DELETE FROM `item_effect` WHERE `ID` IN (9900162,9900163) AND `SpellID` IN (9315,7676);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900162,9900163) AND `ItemID`=279874;
DELETE FROM `item_effect` WHERE `ID` IN (9900174,9900175,9900176) AND `SpellID` IN (18031,7678,7677);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900174,9900175,9900176) AND `ItemID`=281750;
DELETE FROM `item_effect` WHERE `ID` IN (9900194,9900195) AND `SpellID` IN (18034,7676);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900194,9900195) AND `ItemID`=3415;
DELETE FROM `item_effect` WHERE `ID` IN (9900199) AND `SpellID` IN (9408);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900199) AND `ItemID`=3902;
DELETE FROM `item_effect` WHERE `ID` IN (9900204,9900205,9900206) AND `SpellID` IN (9316,7678,7677);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900204,9900205,9900206) AND `ItemID`=5194;
DELETE FROM `item_effect` WHERE `ID` IN (9900210,9900211) AND `SpellID` IN (18034,7676);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900210,9900211) AND `ItemID`=6318;
DELETE FROM `item_effect` WHERE `ID` IN (9900213,9900214) AND `SpellID` IN (18040,7677);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900213,9900214) AND `ItemID`=6689;
DELETE FROM `item_effect` WHERE `ID` IN (9900252) AND `SpellID` IN (9408);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900252) AND `ItemID`=15805;
DELETE FROM `item_effect` WHERE `ID` IN (9900265) AND `SpellID` IN (9408);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900265) AND `ItemID`=18022;
DELETE FROM `item_effect` WHERE `ID` IN (9900282,9900283,9900284) AND `SpellID` IN (28736,7681,7675);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900282,9900283,9900284) AND `ItemID`=21523;
DELETE FROM `item_effect` WHERE `ID` IN (9900290,9900291) AND `SpellID` IN (26228,9406);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (9900290,9900291) AND `ItemID`=22380;
DELETE FROM `item_effect` WHERE `ID` BETWEEN 99085100 AND 99085129;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(99085100,0,1,0,-1,-1,0,467830,0,0,0),
(99085101,0,1,0,-1,-1,0,469481,0,0,0),
(99085102,0,1,0,-1,-1,0,7675,0,0,0),
(99085103,0,1,0,-1,-1,0,467443,0,0,0),
(99085104,0,1,0,-1,-1,0,1214389,0,0,0),
(99085105,0,1,0,-1,-1,0,7676,0,0,0),
(99085106,0,1,0,-1,-1,0,469481,0,0,0),
(99085107,0,1,0,-1,-1,0,1214390,0,0,0),
(99085108,0,1,0,-1,-1,0,7675,0,0,0),
(99085109,0,1,0,-1,-1,0,469481,0,0,0),
(99085110,0,1,0,-1,-1,0,1214389,0,0,0),
(99085111,0,1,0,-1,-1,0,7675,0,0,0),
(99085112,0,1,0,-1,-1,0,1214397,0,0,0),
(99085113,0,1,0,-1,-1,0,7676,0,0,0),
(99085114,0,1,0,-1,-1,0,467143,0,0,0),
(99085115,0,1,0,-1,-1,0,1214390,0,0,0),
(99085116,0,1,0,-1,-1,0,7675,0,0,0),
(99085117,0,1,0,-1,-1,0,469481,0,0,0),
(99085118,0,1,0,-1,-1,0,1214389,0,0,0),
(99085119,0,1,0,-1,-1,0,7675,0,0,0),
(99085120,0,1,0,-1,-1,0,468590,0,0,0),
(99085121,0,1,0,-1,-1,0,1214395,0,0,0),
(99085122,0,1,0,-1,-1,0,7675,0,0,0),
(99085123,0,1,0,-1,-1,0,1214397,0,0,0),
(99085124,0,1,0,-1,-1,0,7675,0,0,0),
(99085125,0,1,0,-1,-1,0,1214397,0,0,0),
(99085126,0,1,0,-1,-1,0,468592,0,0,0),
(99085127,0,1,0,-1,-1,0,1214422,0,0,0),
(99085128,0,1,0,-1,-1,0,467647,0,0,0),
(99085129,0,1,0,-1,-1,0,1214416,0,0,0);
DELETE FROM `item_x_item_effect` WHERE `ID` BETWEEN 99085100 AND 99085129;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(99085100,99085100,274948,0),
(99085101,99085101,274948,0),
(99085102,99085102,279874,0),
(99085103,99085103,279874,0),
(99085104,99085104,279874,0),
(99085105,99085105,281750,0),
(99085106,99085106,281750,0),
(99085107,99085107,281750,0),
(99085108,99085108,3415,0),
(99085109,99085109,3415,0),
(99085110,99085110,3415,0),
(99085111,99085111,3902,0),
(99085112,99085112,3902,0),
(99085113,99085113,5194,0),
(99085114,99085114,5194,0),
(99085115,99085115,5194,0),
(99085116,99085116,6318,0),
(99085117,99085117,6318,0),
(99085118,99085118,6318,0),
(99085119,99085119,6689,0),
(99085120,99085120,6689,0),
(99085121,99085121,6689,0),
(99085122,99085122,15805,0),
(99085123,99085123,15805,0),
(99085124,99085124,18022,0),
(99085125,99085125,18022,0),
(99085126,99085126,21523,0),
(99085127,99085127,21523,0),
(99085128,99085128,22380,0),
(99085129,99085129,22380,0);
