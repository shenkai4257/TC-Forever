-- WoW Forever: the Feast of Winter Veil vendors sell what Wowhead's WoW Forever pages list (checked 2026-12-03 for all ten
-- Smokywood Pastures goblins, 13418 and 13420 and 13429-13436).
--   Gift vendors (13420, 13429, 13432, 13433, 13435): 17194, 17196, 17200, 17201, 17202, 17303, 17304, 17307, 17344.
--     Left over from the base world: the later-expansion tailoring patterns 34261, 34262, 34319, and Mistletoe 17195
--     (a VMaNGOS row from 2026_10_25_62; WoW Forever's vendors do not sell it, Winter Revelers hand it out).
--   Food and drink vendors (13418, 13430, 13431, 13434, 13436): 17402-17408.
--     Left over: Graccu's Mince Meat Fruitcake 21215 (WoW Forever has it only from the Extra-Special Gift).
-- Running it again changes nothing.
DELETE FROM `npc_vendor` WHERE `entry` IN (13420, 13429, 13432, 13433, 13435) AND `item` IN (17195, 34261, 34262, 34319);
DELETE FROM `npc_vendor` WHERE `entry` IN (13418, 13430, 13431, 13434, 13436) AND `item` = 21215;
