-- WoW Forever: the spawns of Shaper's sniff kits ctmpl-1130 (2026_11_30_42), stalker-1130 (_43), npc1130 (_44), npcs1201
-- (2026_12_01_42) and npcs1201-0002 (_43) set curHealthPct to 100. On this core a non-NULL value overrides the template and logs
-- "curHealthPct 100 but health regeneration is not disabled" at startup (seen on dev for 48166032-48166036). NULL keeps full health
-- and the template's regeneration, as 2026_11_22_94 did for the older spawns. Safe to run again.
UPDATE `creature` SET `curHealthPct`=NULL WHERE `guid` BETWEEN 48165000 AND 48165021 OR `guid` BETWEEN 48166000 AND 48166047;
