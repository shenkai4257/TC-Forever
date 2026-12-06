-- WoW Forever: fixes for 2026_12_01_70 (96797 The Orphan, 96798 Into the Darkness).
-- Orphan Matron Aria 34365 stands in Forever's Dalaran (Alterac Mountains 21.6,73.0 on Icy Veins; our spawn is at that spot) all year
-- round on live: she gives 96797. Our spawn was tied to Children's Week (game event 10), so she was only there that week.
DELETE FROM `game_event_creature` WHERE `guid`=3436500 AND `eventEntry`=10;
-- Lieutenant Connar 266524 and Sergeant Danneth 266508 (Nethergarde Keep) are friendly to the Alliance on live (Wowhead WoW Forever map
-- data; Icy Veins lists their quests as Alliance). Faction 1630 made them hostile to everyone. 1575 is the faction of the other
-- Nethergarde soldiers next to them (friendly to the Alliance, hostile to the Horde; Wowhead shows Connar as neutral to the Horde).
UPDATE `creature_template` SET `faction`=1575 WHERE `entry` IN (266524,266508);
