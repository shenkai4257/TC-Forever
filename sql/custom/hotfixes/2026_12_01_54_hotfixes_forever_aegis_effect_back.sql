-- Aegis of the Scarlet Commander 7726 (BUGS-ALL 508): put item effect 99085082 (Scarlet Retribution 1293539) back. 2026_12_01_53
-- dropped it as a duplicate, but aegis-r2-1201 (2026-12-01) then showed no aura at all: this row is the item's only source. The
-- doubled aura seen before comes from somewhere else (every proc aura of 2026_12_01_50 showed twice; under investigation).
-- Block-only stays with world 2026_12_01_54 (spell_proc). Same row as in _50. Safe to run again.
DELETE FROM `item_effect` WHERE `ID`=99085082;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(99085082,0,1,0,-1,-1,0,1293539,0,0,0);
DELETE FROM `item_x_item_effect` WHERE `ID`=99085082;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(99085082,99085082,7726,0);
