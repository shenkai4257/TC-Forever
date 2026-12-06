-- Breadcrumb quests that were never offered (Discord bug-reports 12-02, lin: "Quest Breadcrumb-Cycles" report, found on 4542
-- Message to Freewind Post at Brave Moonhorn). Twelve breadcrumbs point at a follow-up (BreadcrumbForQuestId) while that follow-up
-- needs the breadcrumb done first (PrevQuestID). Player::SatisfyQuestBreadcrumbQuest only offers a breadcrumb while its follow-up
-- can be taken, so each pair waits for the other: no "!" on the giver, the quest can never be had.
--   1680 Tormus Deepforge -> 1681 Ironband's Compound        1820 Speak with Coleman -> 1821 Agamand Heirlooms
--   1825 Speak with Thun'grim -> 1838 Brutal Armor           2205 Seek out SI: 7 -> 2206 Snatch and Grab
--   2241 The Apple Falls -> 2242 Destiny Calls               4542 Message to Freewind Post -> 4841 Pacify the Centaur
--   9035 Roadside Ambush -> 9062 Soaked Pages                10788 Return to Talionia -> 9529 The Stone
--   11481 Crisis at the Sunwell -> 29682 Magisters' Terrace  11573 Orfus of Kamagua -> 11504 The Dead Rise!
--   96408 A Visitor to Dun Morogh -> 96392 Farsen's Watch    96638 The Adventurer -> 96101 The Great Outdoors (also 2026_12_01_96)
-- A breadcrumb only points the way: the follow-up itself needs nothing (as 2026_11_19_67 does for the live-captured ones). So the
-- breadcrumb stays (offered until the follow-up is taken or done) and only the follow-up's lock on it goes. Done for every such
-- pair, not only these twelve, so a later data import can't bring one back unseen. A NextQuestID on the breadcrumb pointing at the
-- follow-up would make it required again (Player::SatisfyQuestDependentPreviousQuests), so that goes too.
-- Check: SELECT a.ID, a.BreadcrumbForQuestId FROM quest_template_addon a JOIN quest_template_addon t ON t.ID = ABS(a.BreadcrumbForQuestId)
--        WHERE a.BreadcrumbForQuestId <> 0 AND (ABS(t.PrevQuestID) = a.ID OR a.NextQuestID = t.ID);   -- 0 rows after this file
-- Safe to run again.
UPDATE `quest_template_addon` `t`
JOIN `quest_template_addon` `a` ON `t`.`ID` = ABS(`a`.`BreadcrumbForQuestId`) AND ABS(`t`.`PrevQuestID`) = `a`.`ID`
SET `t`.`PrevQuestID` = 0
WHERE `a`.`BreadcrumbForQuestId` <> 0;

UPDATE `quest_template_addon` SET `NextQuestID` = 0
WHERE `BreadcrumbForQuestId` <> 0 AND `NextQuestID` = ABS(`BreadcrumbForQuestId`);
