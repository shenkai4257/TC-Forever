-- WoW Forever: Blizzard rolls Arcane Concentration once per cast, at the share of the talent's chance the rank keeps for its level
-- (classic_spell_mage_blizzard_concentration; wowsims/forever, MIT, docs/evidence EV-0116). Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_mage_blizzard_concentration';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(10, 'classic_spell_mage_blizzard_concentration'),
(6141, 'classic_spell_mage_blizzard_concentration'),
(8427, 'classic_spell_mage_blizzard_concentration'),
(10185, 'classic_spell_mage_blizzard_concentration'),
(10186, 'classic_spell_mage_blizzard_concentration'),
(10187, 'classic_spell_mage_blizzard_concentration');
