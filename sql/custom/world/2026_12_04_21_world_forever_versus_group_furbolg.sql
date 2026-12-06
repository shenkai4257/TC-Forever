-- WoW Forever: the Furbolg group (16384) of creature_versus_group, for Scented Runewood Brooch 269741 (2026_12_04_20): the furbolg
-- tribes of Kalimdor and Forever's Blackmaw, humanoid or unspecified creatures that are spawned or in the classic range. The same rule as
-- tools/classic_versus_groups/versus_groups.py (FURBOLG), so a regenerated 2026_11_21_61 carries them too. Other groups of a creature stay.
-- Safe to run again.
INSERT INTO `creature_versus_group` (`entry`, `groups`)
SELECT ct.`entry`, 16384 FROM `creature_template` ct
WHERE ct.`type` IN (7, 10)
  AND (ct.`name` REGEXP '\\b(furbolg|timbermaw|gnarlpine|blackwood|foulweald|thistlefur|deadwood|winterfall|blackmaw)\\b'
       OR ct.`name` IN ('Ursal the Mauler', 'Overlord Ror'))
  AND ct.`name` NOT REGEXP '\\b(trigger|credit|marker|target|costume|unused|test)\\b'
  AND (ct.`entry` < 25000 OR EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` = ct.`entry`))
ON DUPLICATE KEY UPDATE `groups` = `groups` | 16384;
