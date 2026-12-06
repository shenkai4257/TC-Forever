-- Class limits for the Forever "Saving the Best for Last" quests at Deliana and Mokvar, as 2026_12_01_73 did for An Earnest
-- Proposition and Just Compensation. Each takes one class's tier 0 chest and legs, and the classic twin quest with the same pieces
-- (9004, 9006/9013, 9011) is limited to that class; without it every character saw all of them. 97414 and 97450 already had theirs.
UPDATE `quest_template_addon` SET `AllowableClasses`=1 WHERE `ID` IN (84202,84210);
UPDATE `quest_template_addon` SET `AllowableClasses`=8 WHERE `ID`=84200;
UPDATE `quest_template_addon` SET `AllowableClasses`=64 WHERE `ID`=84208;
