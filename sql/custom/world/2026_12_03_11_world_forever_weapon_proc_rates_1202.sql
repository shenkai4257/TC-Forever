-- Classic 1.60: chance-on-hit rates of four weapons as measured on live (wowsims/forever, MIT, with credit: 12-02 proc sweep, EV-0136
-- and EV-0247). Each rate is the whole-dataset all-hits rate rounded to 0.05, paladin wearers left out. Before this they used the
-- spell's proc chance or the weapon-speed fallback (SpellPPMChance 0 in 2026_10_11_25). Safe to run again.
--   Taran Icebreaker 2915: 1 (measured)   Glacial Blade 19099: 1.35 (measured)
--   Twilight Maul 273841: 1.85 (measured) Shadowfang 1482: 1.95 (observed)
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES
(2915,1),
(19099,1.35),
(273841,1.85),
(1482,1.95)
ON DUPLICATE KEY UPDATE `SpellPPMChance` = VALUES(`SpellPPMChance`);
