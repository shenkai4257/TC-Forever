-- The player-name token $N -> $n in world text.
-- The vanilla-sourced text (VMaNGOS/cMaNGOS) writes the name as $N; the 1.60 client shows $N as the name in CAPITALS
-- ("THRALLSON" for Thrallson), $n as typed. Blizzard's own text uses $n (hotfixes broadcast_text: ~5400 $n, 9 $N, those 9 are
-- deliberate shouts and are not touched here). Only $N changes: $C/$R/$G keep their case (uppercase = Capitalized).
-- REPLACE() is case-sensitive. Safe to run again. Text added later with $N needs the same treatment.

UPDATE `quest_template` SET `LogDescription` = REPLACE(`LogDescription`, '$N', '$n'), `QuestDescription` = REPLACE(`QuestDescription`, '$N', '$n'), `AreaDescription` = REPLACE(`AreaDescription`, '$N', '$n'), `PortraitGiverText` = REPLACE(`PortraitGiverText`, '$N', '$n'), `PortraitTurnInText` = REPLACE(`PortraitTurnInText`, '$N', '$n'), `QuestCompletionLog` = REPLACE(`QuestCompletionLog`, '$N', '$n') WHERE `LogDescription` LIKE BINARY '%$N%' OR `QuestDescription` LIKE BINARY '%$N%' OR `AreaDescription` LIKE BINARY '%$N%' OR `PortraitGiverText` LIKE BINARY '%$N%' OR `PortraitTurnInText` LIKE BINARY '%$N%' OR `QuestCompletionLog` LIKE BINARY '%$N%';
UPDATE `quest_template_locale` SET `LogDescription` = REPLACE(`LogDescription`, '$N', '$n'), `QuestDescription` = REPLACE(`QuestDescription`, '$N', '$n'), `AreaDescription` = REPLACE(`AreaDescription`, '$N', '$n'), `PortraitGiverText` = REPLACE(`PortraitGiverText`, '$N', '$n'), `PortraitTurnInText` = REPLACE(`PortraitTurnInText`, '$N', '$n'), `QuestCompletionLog` = REPLACE(`QuestCompletionLog`, '$N', '$n') WHERE `LogDescription` LIKE BINARY '%$N%' OR `QuestDescription` LIKE BINARY '%$N%' OR `AreaDescription` LIKE BINARY '%$N%' OR `PortraitGiverText` LIKE BINARY '%$N%' OR `PortraitTurnInText` LIKE BINARY '%$N%' OR `QuestCompletionLog` LIKE BINARY '%$N%';
UPDATE `quest_offer_reward` SET `RewardText` = REPLACE(`RewardText`, '$N', '$n') WHERE `RewardText` LIKE BINARY '%$N%';
UPDATE `quest_offer_reward_locale` SET `RewardText` = REPLACE(`RewardText`, '$N', '$n') WHERE `RewardText` LIKE BINARY '%$N%';
UPDATE `quest_request_items` SET `CompletionText` = REPLACE(`CompletionText`, '$N', '$n') WHERE `CompletionText` LIKE BINARY '%$N%';
UPDATE `quest_request_items_locale` SET `CompletionText` = REPLACE(`CompletionText`, '$N', '$n') WHERE `CompletionText` LIKE BINARY '%$N%';
UPDATE `quest_greeting` SET `Greeting` = REPLACE(`Greeting`, '$N', '$n') WHERE `Greeting` LIKE BINARY '%$N%';
UPDATE `quest_greeting_locale` SET `Greeting` = REPLACE(`Greeting`, '$N', '$n') WHERE `Greeting` LIKE BINARY '%$N%';
UPDATE `creature_text` SET `Text` = REPLACE(`Text`, '$N', '$n') WHERE `Text` LIKE BINARY '%$N%';
UPDATE `creature_text_locale` SET `Text` = REPLACE(`Text`, '$N', '$n') WHERE `Text` LIKE BINARY '%$N%';
UPDATE `page_text` SET `Text` = REPLACE(`Text`, '$N', '$n') WHERE `Text` LIKE BINARY '%$N%';
UPDATE `page_text_locale` SET `Text` = REPLACE(`Text`, '$N', '$n') WHERE `Text` LIKE BINARY '%$N%';
UPDATE `gossip_menu_option` SET `OptionText` = REPLACE(`OptionText`, '$N', '$n'), `BoxText` = REPLACE(`BoxText`, '$N', '$n') WHERE `OptionText` LIKE BINARY '%$N%' OR `BoxText` LIKE BINARY '%$N%';
