-- Scarlet Retribution 1293539 (Aegis of the Scarlet Commander, BUGS-ALL 508): Wowhead Forever spell page (read 2026-12-01) gives it
-- a 5 second cooldown; 2026_12_01_54 had Cooldown 0. Same block-only rule as _54 otherwise.
UPDATE `spell_proc` SET `Cooldown`=5000 WHERE `SpellId`=1293539 AND `Cooldown`=0;
