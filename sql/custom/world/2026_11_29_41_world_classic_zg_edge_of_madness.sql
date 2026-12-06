-- Zul'Gurub, Edge of Madness: Gurubashi Mojo Madness (19931) opens the Brazier of Madness (180327) with Extinguish
-- (24264), and the madness boss of the active Edge of Madness event (game_event 29-32) rises beside it.
-- Script: src/server/scripts/Custom/Classic/instances/zulgurub/classic_zulgurub_edge_of_madness.cpp. INFERRED (no
-- source says how live brings the boss in); the spot is the one VMaNGOS's switched-off SpawnRandomBoss() names.
DELETE FROM `spell_script_names` WHERE `spell_id` = 24264 AND `ScriptName` = 'classic_spell_zg_brazier_of_madness';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(24264, 'classic_spell_zg_brazier_of_madness');
