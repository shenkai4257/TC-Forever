-- WoW Forever: weapon chance-on-hit rates measured in the Forever Warcraft Logs sweeps, procs per minute on the hitting weapon's base
-- speed (Player::CastItemCombatSpell). wowsims/forever (MIT, tools/database/overrides/weapon_procs.go; docs/evidence EV-0136, EV-0177).
-- They replace the VMaNGOS rate of 2026_10_11_25_world_classic_item_proc_ppm.sql for Julie's Dagger (5) and its 0 for the other three
-- (the weapon-speed fallback, about 1 a minute and on white swings only).
--   Julie's Dagger 6660 (8348): 1, 136 wearers of four classes. Grimclaw 1481 (1292158): 2. Claw of the Shadowmancer 2912 (16409): 1.
--   The Lobotomizer 19324 (1290950): 0.5.
-- Safe to run again.
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES
(6660,1),
(1481,2),
(2912,1),
(19324,0.5)
ON DUPLICATE KEY UPDATE `SpellPPMChance` = VALUES(`SpellPPMChance`);
