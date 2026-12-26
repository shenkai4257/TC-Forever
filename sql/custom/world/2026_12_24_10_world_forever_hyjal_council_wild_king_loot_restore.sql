-- Hyjal Summit: Council of Thorns (Elder Sendariel 250082, LootID 8387011) and The Wild King / Valdrus Blackthorne
-- (250079, LootID 8387015) lost their kill loot when 2026_12_10_90 was applied again on 2026-12-19: its DELETE wiped the
-- 8387011/8387015 creature_loot_template rows from 2026_12_12_89 / 2026_12_13_83 and its re-inserted stand-in difficulty row
-- left 8387015 with LootID 0; 2026_12_17_84 then renumbered that row to 250079. This restores those rows and the LootID links.
-- Safe to run again.
DELETE FROM `creature_loot_template` WHERE (`Entry` = 8387011 AND `ItemType` = 1 AND `Item` = 48181816)
    OR (`Entry` = 8387015 AND `ItemType` = 1 AND `Item` = 48181817)
    OR (`Entry` = 8387015 AND `ItemType` = 0 AND `Item` IN (279024,279025,279026));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387011,1,48181816,100,0,1,0,1,1,'Council of Thorns: 1 item from the list each kill (count INFERRED)'),
(8387015,1,48181817,100,0,1,0,1,1,'The Wild King: 1 item from the list each kill (count INFERRED)'),
(8387015,0,279024,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387015,0,279025,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387015,0,279026,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)');
UPDATE `creature_template_difficulty` SET `LootID` = 8387015 WHERE `Entry` = 250079 AND `DifficultyID` = 0;
UPDATE `creature_template_difficulty` SET `LootID` = 8387011 WHERE `Entry` = 250082 AND `DifficultyID` = 0;
