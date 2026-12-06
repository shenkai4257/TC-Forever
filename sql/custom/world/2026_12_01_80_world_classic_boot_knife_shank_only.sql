-- Boot Knife 1329286: since the live 70959 hotfix its effect 0 is a proc of 1329285 (the combo points) on any melee ability with no spell
-- class mask, so every builder added Boot Knife's combo points. classic_spell_rog_boot_knife stops the generic proc; the Shank script
-- (classic_spell_rog_shank_talents) rolls the talent on Shank as the tooltip says. Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id`=1329286 AND `ScriptName`='classic_spell_rog_boot_knife';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(1329286, 'classic_spell_rog_boot_knife');
