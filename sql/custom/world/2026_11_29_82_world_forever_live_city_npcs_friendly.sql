-- Five NPCs from the live captures stand in Alliance cities but have the estimated faction 16 (hostile to everyone): their
-- templates come from 2026_11_20_70_world_forever_eg_live_npc_templates.sql (faction ESTIMATED), and 0.1.40 spawned them
-- (2026_11_22_15_world_forever_live_sniff_1122b.sql and the next capture). Brother Romulus attacks players in the Stormwind
-- Cathedral. Wowhead Forever (read 2026-11-29): all five friendly to the Alliance ("react" [1, null]). Faction as their
-- neighbours: Stormwind 12, Darnassus 80. Safe to run again (only changes faction 16).
UPDATE `creature_template` SET `faction` = 12 WHERE `entry` IN (205278, 274940, 276318, 277721) AND `faction` = 16; -- Brother Romulus, Annabella Junelight, Idrieth Mossgrove, Krazore (Stormwind)
UPDATE `creature_template` SET `faction` = 80 WHERE `entry` = 277042 AND `faction` = 16;                             -- Teuren Vineshade, Barber (Darnassus)
