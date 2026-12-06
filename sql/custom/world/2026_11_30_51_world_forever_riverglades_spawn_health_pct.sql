-- 2026_11_30_50 (Riverglades live spawn gaps) and 2026_11_30_88 (apennismightier's V3 spawns) wrote `curHealthPct` 100 on their new
-- spawns. The loader only takes a value there for a creature whose template has health regeneration off; for the rest it logs
-- "with `curHealthPct` 100, but health regeneration is not disabled" (dev DBErrors after af134, 30 lines for the _50 guids) and
-- ignores it. NULL means "full health", the value our other spawns use. Safe to run again.
UPDATE `creature` SET `curHealthPct`=NULL WHERE `guid` BETWEEN 48165100 AND 48165192 AND `curHealthPct`=100;
UPDATE `creature` SET `curHealthPct`=NULL WHERE `guid` BETWEEN 987600001 AND 987600951 AND `curHealthPct`=100;
