-- Bundle of Scrolls (277651), made by the mage spell Study (1302508) at a library for one Light Feather, opened empty: we had no
-- loot for it (bayshorian, Discord bug-report 1577108604811612292, row 506). Contents and rates from Wowhead Forever item=277651
-- (read 2026-12-03): 25 scrolls, 6200 opens, each scroll 1 per drop; chance = times seen / 6200 opens, about 2.3 scrolls a bundle.
-- Each scroll rolls on its own (GroupId 0) as the per-scroll counts show; whether live also forces at least one is not known
-- (INFERRED: independent rolls leave about 8 % of bundles empty). Safe to run again.
DELETE FROM `item_loot_template` WHERE `Entry`=277651;
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(277651,0,213564,34.02,0,1,0,1,1,'Bundle of Scrolls - Scroll of Minor Evocation (Wowhead Forever)'),
(277651,0,274947,26.24,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Lesser Flame (Wowhead Forever)'),
(277651,0,275069,25.39,0,1,0,1,1,'Bundle of Scrolls - Scroll of Rat Familiar (Wowhead Forever)'),
(277651,0,217495,15.63,0,1,0,1,1,'Bundle of Scrolls - Scroll of Cryoblast (Wowhead Forever)'),
(277651,0,275067,15.08,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Chillknife (Wowhead Forever)'),
(277651,0,213550,14.79,0,1,0,1,1,'Bundle of Scrolls - Scroll of Polymorph: Odd Melon (Wowhead Forever)'),
(277651,0,277483,11.48,0,1,0,1,1,'Bundle of Scrolls - Scroll of Frog Familiar (Wowhead Forever)'),
(277651,0,277484,11.16,0,1,0,1,1,'Bundle of Scrolls - Scroll of Confuse Beast (Wowhead Forever)'),
(277651,0,213548,7.42,0,1,0,1,1,'Bundle of Scrolls - Scroll of Liminal Passage (Wowhead Forever)'),
(277651,0,277491,7.24,0,1,0,1,1,'Bundle of Scrolls - Scroll of Rebuke Elemental (Wowhead Forever)'),
(277651,0,277493,7.18,0,1,0,1,1,'Bundle of Scrolls - Scroll of Cat Familiar (Wowhead Forever)'),
(277651,0,277489,6.55,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Spark (Wowhead Forever)'),
(277651,0,277485,6.42,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Frost (Wowhead Forever)'),
(277651,0,277488,6.24,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Iceknife (Wowhead Forever)'),
(277651,0,277486,6.08,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Striking (Wowhead Forever)'),
(277651,0,277487,5.58,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Baleflame (Wowhead Forever)'),
(277651,0,277498,4.16,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Manablade (Wowhead Forever)'),
(277651,0,277492,4.05,0,1,0,1,1,'Bundle of Scrolls - Scroll of Khadgar''s Unlocking (Wowhead Forever)'),
(277651,0,277494,4.05,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Accuracy (Wowhead Forever)'),
(277651,0,277496,3.87,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Balefrost (Wowhead Forever)'),
(277651,0,277495,3.73,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Quickening (Wowhead Forever)'),
(277651,0,277497,3.66,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Flame (Wowhead Forever)'),
(277651,0,277499,0.55,0,1,0,1,1,'Bundle of Scrolls - Scroll of Greater Cryoblast (Wowhead Forever)'),
(277651,0,277502,0.27,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Precision (Wowhead Forever)'),
(277651,0,277500,0.26,0,1,0,1,1,'Bundle of Scrolls - Scroll of Imbue Greater Flame (Wowhead Forever)');
