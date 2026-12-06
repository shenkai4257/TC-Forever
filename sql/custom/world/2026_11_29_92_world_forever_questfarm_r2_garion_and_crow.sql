-- WoW Forever: fixes to questfarm batch 2026_11_29_90.
-- 82084 A Lesson in Literacy: Garion Wendell 211033 (Stormwind) is the Alliance giver and turn-in. Icy Veins lists "Owen Thadd, Garion Wendell"
-- for start and end, and the two librarians already share every other spellbook quest in our world.
DELETE FROM `creature_queststarter` WHERE `id`=211033 AND `quest`=82084;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (211033,82084,0);
DELETE FROM `creature_questender` WHERE `id`=211033 AND `quest`=82084;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (211033,82084,0);
-- Curious Crow 257753 (Mount Hyjal) gives Horde quests (94782 The Western Post, Icy Veins "Faction: Horde") and live players of the Horde see it
-- as friendly (Efficient Games creature reactions, CC BY 4.0). Faction 12 (Stormwind) made it hostile to the Horde.
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=257753;
