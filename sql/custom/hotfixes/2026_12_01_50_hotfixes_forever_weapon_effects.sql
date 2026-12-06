-- Weapon and shield effects players never got (dumpins, bug-reports 1576397296759742545, BUGS-ALL 507/508). Each line below is
-- on the WoW Forever tooltip (Wowhead Forever, read 2026-12-01, items-1201-wowhead.json); the spell is the one the tooltip links
-- for a proc, and for spell damage and healing the client spell of that exact value our earlier rows use (2026_11_20_41/42).
-- Dev had no item effect for any of these items (PC 2026-12-01: hotfixes item_effect rows only for 7721, 18717, 22333, 276069).
-- Same kind as 2026_11_29_00 (Scepter of the Abandoned): the client keeps these effects in encrypted sections. Server-only rows.
-- Not here yet: the healing/damage split of Hand of Righteousness, Rock Sentinel Slicer, Hammer of Grace, Hammer of Revitalization,
-- Hammer of the Grand Crusader, Gravetoll Gavel and Hammer of Divine Might (live: e.g. healing 94 and damage 31) needs live's
-- "Hybrid Healing/Spell Dam" spells, being looked up. Safe to run again.
-- 273637 Blade of Silverlaine: 14127 (Increase Spell Dam 28)
-- 273827 Debt Collector: 18052 (Increase Spell Dam 34)
-- 273827 Debt Collector: 1292594 (health and mana when a spell is resisted)
-- 9419 Galgann's Firehammer: 1214379 (Increase Spell Dam 54)
-- 9419 Galgann's Firehammer: 1293980 (chance on harmful spell to blast 64-90 Fire)
-- 274658 Dune Hacker: 1214379 (Increase Spell Dam 54)
-- 18321 Energetic Rod: 26227 (Increase Spell Dam 68)
-- 18321 Energetic Rod: 1302190 (chance on damaging spell to restore 48 mana)
-- 22332 Blade of Necromancy: 26395 (Increase Spell Dam 72)
-- 22332 Blade of Necromancy: 1302108 (killing an enemy may raise a Skeleton)
-- 274430 Rock Sentinel Slicer: 1294064 (healing spells may grant an ally 300 armor)
-- 11923 The Hammer of Grace: 1300890 (dying heals the party for 1082-1270)
-- 7726 Aegis of the Scarlet Commander: 1293539 (13-15 Holy damage every time you block)
DELETE FROM `item_effect` WHERE `ID` IN (99085070,99085071,99085072,99085073,99085074,99085075,99085076,99085077,99085078,99085079,99085080,99085081,99085082);
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(99085070,0,1,0,-1,-1,0,14127,0,0,0),
(99085071,0,1,0,-1,-1,0,18052,0,0,0),
(99085072,0,1,0,-1,-1,0,1292594,0,0,0),
(99085073,0,1,0,-1,-1,0,1214379,0,0,0),
(99085074,0,1,0,-1,-1,0,1293980,0,0,0),
(99085075,0,1,0,-1,-1,0,1214379,0,0,0),
(99085076,0,1,0,-1,-1,0,26227,0,0,0),
(99085077,0,1,0,-1,-1,0,1302190,0,0,0),
(99085078,0,1,0,-1,-1,0,26395,0,0,0),
(99085079,0,1,0,-1,-1,0,1302108,0,0,0),
(99085080,0,1,0,-1,-1,0,1294064,0,0,0),
(99085081,0,1,0,-1,-1,0,1300890,0,0,0),
(99085082,0,1,0,-1,-1,0,1293539,0,0,0);
DELETE FROM `item_x_item_effect` WHERE `ID` IN (99085070,99085071,99085072,99085073,99085074,99085075,99085076,99085077,99085078,99085079,99085080,99085081,99085082);
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(99085070,99085070,273637,0),
(99085071,99085071,273827,0),
(99085072,99085072,273827,0),
(99085073,99085073,9419,0),
(99085074,99085074,9419,0),
(99085075,99085075,274658,0),
(99085076,99085076,18321,0),
(99085077,99085077,18321,0),
(99085078,99085078,22332,0),
(99085079,99085079,22332,0),
(99085080,99085080,274430,0),
(99085081,99085081,11923,0),
(99085082,99085082,7726,0);
