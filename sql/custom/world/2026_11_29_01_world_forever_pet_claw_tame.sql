-- WoW Forever: beasts that teach Claw on live kept no Claw when tamed (player report: Windsong Crawlers never taught Claw).
-- Our tame list (2026_11_10_70, classic_pet_tame_spell) is vanilla only, so the new Forever beasts were not in it, and a few
-- vanilla beasts had no CreatureSpellData row. Ranks and teachers from Wowhead's WoW Forever Claw pages ("Taught by", every
-- rank, read 29 Nov 2026). The 43 other listed teachers already have their rank. Rows we have that Wowhead does not list are kept.
--   rank 1 16827: Swoop 2970, Scrawny Ursera 250926, Highlands Ursera 250928, Ursera Scavenger 250937, Urs'anah 251115
--   rank 2 16828: Elmpaw 248299, Shadowgale Ursera 250927, Windsong Crawler 254588, Ghostfang 276111, Matriarch Bristlefur 276189
--   rank 5 16831: High Plains Buzzard 259269, Low Plains Buzzard 263343
--   rank 8 3009:  Ursius 10806
-- classic_pet_tame_spell is read at startup. Safe to run again.
DELETE FROM `classic_pet_tame_spell` WHERE (`CreatureEntry`,`SpellId`) IN ((2970,16827),(250926,16827),(250928,16827),(250937,16827),(251115,16827),
(248299,16828),(250927,16828),(254588,16828),(276111,16828),(276189,16828),(259269,16831),(263343,16831),(10806,3009));
INSERT INTO `classic_pet_tame_spell` (`CreatureEntry`,`SpellId`) VALUES
(2970,16827),(250926,16827),(250928,16827),(250937,16827),(251115,16827),
(248299,16828),(250927,16828),(254588,16828),(276111,16828),(276189,16828),
(259269,16831),(263343,16831),
(10806,3009);
