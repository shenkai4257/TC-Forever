-- Scepter of the Abandoned 271216 (drops from The Abandoned): the WoW Forever tooltip says
-- Equip: Increases damage and healing done by magical spells and effects by up to 24.
-- The client gets that line from an encrypted ItemEffect/ItemXItemEffect section, so the server had no equip spell and the
-- bonus never applied (same as 2026_11_20_40/41/42). Spell 24595 "Increase Spell Dam 24" is in the client spell data and
-- matches the tooltip (also used for 3851 Solid Iron Maul in 2026_11_20_42).
-- Server only (no hotfix_data): our own IDs, the client already shows the effect from its own data.
DELETE FROM `item_effect` WHERE `ID` = 9908452;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(9908452,0,1,0,-1,-1,0,24595,0,0,0);
DELETE FROM `item_x_item_effect` WHERE `ID` = 9908452;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(9908452,9908452,271216,0);
