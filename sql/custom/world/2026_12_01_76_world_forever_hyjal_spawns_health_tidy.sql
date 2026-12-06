-- Tidy-up for 2026_12_01_74: its Hyjal spawns (guids 48168000-48168371) set curHealthPct 100, which the core only accepts for
-- creatures whose health does not regenerate; the Forgotten Soldiers (249247) do, so every start logged a line per spawn.
-- No stored health is the normal case (full health).
UPDATE `creature` SET `curHealthPct`=NULL WHERE `guid` BETWEEN 48168000 AND 48168371;
