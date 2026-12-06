-- Templar's Bulwark 1311015 (Discord, Dumpins 2026-11-30): "an absorb shield equal to 100% of your maximum health ... Applies
-- Forbearance". The shield absorbed a flat 100 (the percent in the client data) and Forbearance was never applied.
-- classic_spell_pal_templars_bulwark makes the absorb 100% of max health; classic_spell_pal_forbearance (as on Divine Shield)
-- refuses it while Forbearance is up and applies Forbearance 25771.
DELETE FROM `spell_script_names` WHERE `spell_id`=1311015 AND `ScriptName` IN ('classic_spell_pal_templars_bulwark','classic_spell_pal_forbearance');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1311015,'classic_spell_pal_templars_bulwark'),
(1311015,'classic_spell_pal_forbearance');
