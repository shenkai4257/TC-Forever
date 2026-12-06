-- WoW Forever: Scented Runewood Brooch 269741, "Harmful spell casts and attacks against Furbolg have a chance to deal 105 Nature damage".
-- The client gives its equip aura 1318323 a 100% chance and no rate, and nothing in the spell limits it to Furbolgs, so it hit everything
-- with 1318324 on every swing and spell. Live: 1.6 procs a minute, and only on Furbolgs (289 procs on 5,120 hits against Blackmaw
-- creatures, 45 wearers; wowsims/forever, MIT, docs/evidence EV-0136). The row prices weapon hits on the weapon's speed and spell landings
-- on their cast time, 1.5 s at least (Aura::CalcProcChance); harmful spells that land, with or without damage (spell type 1 | 4), on the
-- hit phase; ProcFlags 0 and Cooldown 0 keep the client's flags (swings, melee and ranged abilities, harmful spells).
-- spell_versus_bonus kind 3 (ProcOnly, ClassicVersusBonus.h): it procs only against the Furbolg group (16384, 2026_12_04_21).
-- Safe to run again.
DELETE FROM `spell_proc` WHERE `SpellId` = 1318323;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(1318323, 0, 0, 0, 0, 0, 0, 0, 0, 5, 2, 0, 0, 0, 1.6, 0, 0, 0);
DELETE FROM `spell_versus_bonus` WHERE `spell_id` = 1318323;
INSERT INTO `spell_versus_bonus` (`spell_id`, `kind`, `source_spell`, `source_effect`, `factor`, `versus_groups`, `versus_types`, `comment`) VALUES
(1318323, 3, 1318323, 0, 0, 16384, 0, 'Scented Runewood Brooch 269741: attacks against Furbolg have a chance to deal 105 Nature damage (1318324)');
