-- Three quest reports from Discord, 2 Dec 2026 (BUGS-ALL 533, 535, 538). Safe to run again.
--
-- 1) Remember That I Love You 95161 (mansen): the quest log files it under Riverglades. QuestSortID was 16591 (Riverglades, AreaTable),
--    set by 2026_10_30_20. Wowhead's WoW Forever page lists it as Ruins of Lordaeron (16611), the same as its first part 92415, which
--    already has 16611 (2026_11_08_61).
UPDATE `quest_template` SET `QuestSortID` = 16611 WHERE `ID` = 95161 AND `QuestSortID` = 16591;
--
-- 2) A Taste of Darkness 95771 (mansen): any class could take it from Ada Gelhardt, and it had no text. It is the hidden paladin quest
--    (Wowhead WoW Forever quest 95771 and its comments: paladin only). It had no quest_template_addon row, so no class limit.
--    Completion text from Wowhead's WoW Forever page (live has no description shown for it there, so none is set here).
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`) VALUES (95771, 2)
ON DUPLICATE KEY UPDATE `AllowableClasses` = 2;
DELETE FROM `quest_offer_reward` WHERE `ID` = 95771;
INSERT INTO `quest_offer_reward` (`ID`, `RewardText`, `VerifiedBuild`) VALUES
(95771, 'It''s clear that you are a great fighter. However, such strength is wasted by serving the Light. There are powers beyond what the brothers in the cathedral can show you. Powers of shadow, and the damned. Perhaps after you''ve seen enough of the world, you will come to understand this as I have.$B$BHere, take this. This was passed to me as I am now passing it to you. Perhaps a taste of this power will change your perspective.', 0);
--
-- 3) A Last Request 93927 (ordure_bizarre): Peacekeeper Vaaniel 252155 lies dead (Permanent Feign Death 29266 in his addon) and gives
--    the quest, but his body turned to face the player on every click. Cannot Turn (CREATURE_STATIC_FLAG_3_CANNOT_TURN 0x02000000,
--    which ObjectMgr turns into UNIT_FLAG2_CANNOT_TURN) keeps the body still.
UPDATE `creature_template_difficulty` SET `StaticFlags3` = `StaticFlags3` | 0x02000000 WHERE `Entry` = 252155;
