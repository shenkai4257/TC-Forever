-- Scarlet Retribution 1293539 (Aegis of the Scarlet Commander 7726, BUGS-ALL 508): live tooltip "Deals 13 to 15 Holy damage every
-- time you block" (Wowhead Forever, items-1201-wowhead.json). On dev it fired on plain hits (aegisfight-1201, 2026-12-01: Ghostmaw's
-- first swing for 81, not blocked, triggered it): its spell data proc rule has no hit filter. Proc on melee swings and melee
-- abilities taken (0x8 | 0x20) that are blocked (HitMask 0x40 PROC_HIT_BLOCK, partial or full), every time (Chance 100).
DELETE FROM `spell_proc` WHERE `SpellId`=1293539;
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(1293539,0,0,0,0,0,0,0x28,0,0,0,0x40,0,0,0,100,0,0);
