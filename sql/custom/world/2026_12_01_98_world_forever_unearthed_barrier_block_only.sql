-- Unearthed Barrier 286982 (BUGS-ALL 531, dumpins 12-01): live tooltip "Deals 6 to 39 Nature damage every time you block" (Wowhead
-- Forever, read 2026-12-02). Its equip aura 1324686 (proc trigger 1324685) has no hit filter in the spell data, so it fired on every
-- hit taken. Same rule as Aegis of the Scarlet Commander (2026_12_01_54): melee swings and melee abilities taken (0x8 | 0x20) that are
-- blocked (HitMask 0x40 PROC_HIT_BLOCK), every time. The "doubled in swamps" part and the missing model are separate (not here).
DELETE FROM `spell_proc` WHERE `SpellId`=1324686;
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(1324686,0,0,0,0,0,0,0x28,0,0,0,0x40,0,0,0,100,0,0);
