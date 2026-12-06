-- Classic 1.60: Explosive Trap rank 3's blast (14315 effect 0) targets "units by entry" in the client data, so it hit the hunter, the
-- party and friendly NPCs. classic_spell_hun_explosive_trap_enemies keeps only the units the trap may attack, as ranks 1 and 2 do.
DELETE FROM `spell_script_names` WHERE `spell_id` = 14315 AND `ScriptName` = 'classic_spell_hun_explosive_trap_enemies';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (14315, 'classic_spell_hun_explosive_trap_enemies');
