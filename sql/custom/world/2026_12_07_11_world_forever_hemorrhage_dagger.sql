-- Hemorrhage 16511 (Forever rogue talent): "deals $s4% weapon damage ($s5% if a Dagger is equipped)". Effect 4, the dagger percent, is a
-- dummy nothing read, so a dagger hit for the lower weapon percent (100% instead of 145% in client 71139; 145% -> 210% with the
-- 7 December 2026 hotfixes). C++: classic_spell_rog_dagger_weapon_percent (Ghostly Strike's dagger script, with Hemorrhage's effects 3 and 4)
-- in Custom/Classic/world/talents/classic_talents_warrior_rogue_hunter.cpp. Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` = 16511 AND `ScriptName` = 'classic_spell_rog_hemorrhage';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(16511, 'classic_spell_rog_hemorrhage');
