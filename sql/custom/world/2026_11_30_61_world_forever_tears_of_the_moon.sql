-- Tears of the Moon 2518 (Discord, Beastmade 2026-11-30): Priestess A'moora 7313 (Temple of the Moon, Darnassus) did not offer it
-- to a level 11 night elf priest. 2026_10_25_81 gave it PrevQuestID 2519 (The Temple of the Moon, Sister Aquinne 7316) from the
-- VMaNGOS 1.12 data, so it only showed after that quest. On the live classic realms it does not need 2519: Questie (classic DB,
-- built from live) lists no previous quest for 2518, and shows it at A'moora for a player who has not done 2519, as here.
-- The Temple of the Moon only sends you to A'moora, so it becomes the breadcrumb for 2518: it goes away once 2518 is taken.
-- Sathrah's Sacrifice 2520 still follows 2518.
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=2518 AND `PrevQuestID`=2519;
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId`=2518 WHERE `ID`=2519;
