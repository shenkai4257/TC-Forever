-- WoW Forever: Feast of Winter Veil fixes from the wv-1203 run on dev (3 Dec) and Wowhead's WoW Forever pages.
-- 1. Horde 6983 "You're a Mean One..." was flagged repeatable (quest_template_addon SpecialFlags 1, Alliance 7043 has 0). A
--    repeatable quest is never stored as rewarded, so its follow-up 6984 "A Smokywood Pastures' Thank You!" (PrevQuestID 6983)
--    could never be taken. One-time like 7043.
-- 2. "The Hero of the Day" 8763 (Alliance) / 8799 (Horde) asked for Cooking 300. WoW Forever's quest pages show no profession
--    requirement (level 40, 1 Deeprock Salt and 5 gold, hand in at a Holly Preserver), so the skill requirement goes.
-- 3. The Abominable Greench 13602 still had the template of a later-expansion NPC called "Racksum Greep": wrong name, a quest
--    giver flag, humanoid type, and quest 7042 ending at him. WoW Forever: "The Abominable Greench", hostile level 36 elite beast;
--    7042 ends only at the Strange Snowman 13636.
-- Running it again changes nothing.
UPDATE `quest_template_addon` SET `SpecialFlags` = 0 WHERE `ID` = 6983;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (8763, 8762), (8799, 8746)
    ON DUPLICATE KEY UPDATE `RequiredSkillID` = 0, `RequiredSkillPoints` = 0;
UPDATE `creature_template` SET `name` = 'The Abominable Greench', `subname` = '', `npcflag` = 0, `type` = 1 WHERE `entry` = 13602;
DELETE FROM `creature_questender` WHERE `id` = 13602 AND `quest` = 7042;
