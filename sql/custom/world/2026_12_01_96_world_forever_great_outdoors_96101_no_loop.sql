-- The Great Outdoors (96101, Shen'dar / Thendal Grove) needed The Adventurer (96638) again, but 96638 is only the breadcrumb for it
-- (BreadcrumbForQuestId 96101, 2026_11_07_96), offered only while 96101 is still open: a loop, so neither could be taken in order
-- (Discord, lilumelody 12-02). 2026_11_07_96 had cleared this PrevQuestID for all seven The Great Outdoors; 2026_11_25_40 set it
-- back for 96101 only. The other six are unchanged and correct. Safe to run again.
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=96101 AND `PrevQuestID`=96638;
