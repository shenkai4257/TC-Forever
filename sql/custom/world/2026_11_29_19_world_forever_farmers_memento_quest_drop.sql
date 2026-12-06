-- Riverglades (WoW Forever), BUGS-ALL row 470 (apennismightier: "rare quest drops"): Farmers' Mementos 266148 for 94829 What We
-- Lost ("Collect 5 Farmers' Mementos from Twilight Raiders"). Ours dropped for anyone at 4.86 %, so five took about a hundred kills.
-- Wowhead Forever (item 266148, read 2026-11-30): 8.5 % over all Twilight Raider kills, and Mahanmmi (2026-11-17): it drops from
-- the Twilight Raiders only, "100% of the time if you're on the quest". The 8.5 % fits that: Wowhead counts the kills of players not on the quest too. Each grave takes one
-- memento (Wowhead quest 94829, Zenawi 2026-11-13), so the quest needs five kills. Now a quest drop, every kill while on the
-- quest, and nothing for anyone else. Safe to run again.
UPDATE `creature_loot_template` SET `Chance`=100, `QuestRequired`=1, `GroupId`=0
 WHERE `Item`=266148 AND `ItemType`=0 AND `Entry` IN (256952);
UPDATE `creature_loot_template` l JOIN `creature_template_difficulty` d ON d.`LootID`=l.`Entry` AND d.`Entry`=256952
   SET l.`Chance`=100, l.`QuestRequired`=1, l.`GroupId`=0
 WHERE l.`Item`=266148 AND l.`ItemType`=0;
