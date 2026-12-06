-- 2026_12_01_58 (apennismightier's V6 spawns) wrote `curHealthPct` 100 on its 398 new mobs. The loader only takes a value there for a
-- creature whose template has health regeneration off; for the rest it logs "with `curHealthPct` 100, but health regeneration is not
-- disabled" (dev DBErrors after af147) and ignores it. NULL means "full health", as 2026_11_30_51 did for the V3 spawns. Safe to run again.
UPDATE `creature` SET `curHealthPct`=NULL WHERE `guid` BETWEEN 987601001 AND 987603999 AND `curHealthPct`=100;
