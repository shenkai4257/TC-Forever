-- Explosive Trap Effect rank 3 (14315): the blast now takes the enemy area target of ranks 1 and 2 through a spell fix (SpellMgr.cpp),
-- so the target filter script of 2026_12_03_20 is gone.
DELETE FROM `spell_script_names` WHERE `spell_id` = 14315 AND `ScriptName` = 'classic_spell_hun_explosive_trap_enemies';
