-- A Simple Request (8233, rogue level 50, the start of the Ravenholdt / Azure Key chain): on WoW Forever the rogue trainers
-- Anishar (4215, Darnassus), Ormyr Flinteye (5166, Ironforge) and Lord Tony Romano (13283, Stormwind) offer it too; ours offered
-- it only at five other trainers, so rogues who use those three never saw the chain (Discord RU report, 4 Dec).
-- Source: QuestieDB (Questie team, GPL-3.0) data/Forever/foreverQuestDB.lua, givers seen on the live realm.
-- The existing givers stay. Safe to run again.

DELETE FROM `creature_queststarter` WHERE `quest` = 8233 AND `id` IN (4215, 5166, 13283);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(4215, 8233, 0),
(5166, 8233, 0),
(13283, 8233, 0);
