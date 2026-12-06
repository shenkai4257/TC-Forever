-- Riverglades (WoW Forever), 96082 Doctor's Orderly (BUGS-ALL row 470). With the PvP flag (2026_11_29_13) the bandage lands: on dev
-- 2026-11-30 the soldier left and came back as 2026_11_29_12 says, but the quest got no credit. 2026_11_29_12 let the soldier cast
-- the client's "[DNT] Wounded Soldier Quest Dummy" 1290241 on the bandager; that spell's only effect (kill credit 2, 263614) names
-- no target in the client data, and the core hands such an effect no target at all (SpellInfo effect table: 134 has
-- EFFECT_IMPLICIT_TARGET_NONE), so Spell::EffectKillCredit never sees the player. The soldier now gives the credit to the
-- bandager himself. Safe to run again.
UPDATE `smart_scripts` SET `action_type`=33, `action_param1`=263614, `action_param2`=0,
    `comment`='Wounded Soldier - On spell hit Apply Bandage - Quest credit Wounded Soldier treated (Doctor''s Orderly 96082) to the bandager'
 WHERE `entryorguid`=263614 AND `source_type`=0 AND `id`=0;
