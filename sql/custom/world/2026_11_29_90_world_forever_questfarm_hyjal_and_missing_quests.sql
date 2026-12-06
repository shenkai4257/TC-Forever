-- WoW Forever: Forever quests players do on the live realm (build 1.60.1.71091) that our world did not have (fifth batch;
-- earlier batches 2026_11_22_80/83/91 and 2026_11_29_22). Full live record: title, story, objective line, levels, races, flags, objectives with
-- their live ids, rewards, start item, the giver's progress and reward lines, and the quest item drops they need.
-- Quest records and lines: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS, npcs.
-- Changed: picked and converted to our tables.
-- Who starts and ends each quest, quest chains, story/progress/reward lines EG Link lacks, and quest item drop chances:
-- Icy Veins WoW Forever database (db.icy-veins.com/wow-forever) and Wowhead Forever quest and item pages.
-- Only quests whose giver, turn-in and every objective target exist and are spawned in our world are here.
-- Previous-quest locks only where the Icy Veins quest chain and a second source agree. Safe to run again: every row is replaced by key.


-- 93617 Prey and Predator (level 57, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=93617;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93617,2,616,0,0,3,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,276339,1,'Prey and Predator','Dissuade stags from acting as predators.','The hierarchy of the Wild Gods is bent. Now, all is in motion, and the nature of the world is as malleable as clay!

No more will my kin suffer the fangs of predators, for now, we shall prey upon all who have devoured us!

Tremble, fragile creature, for you have neither the strength nor the speed to dissuade us!','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=93617;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (467752,93617,0,0,0,256809,6,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=93617;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93617,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93617;
DELETE FROM `quest_classic_level` WHERE `ID`=93617;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93617,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93617;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93617,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=93617;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93617,0,0,0,0,0,0,0,0,'Enough! You have proven my kin and I are no match for your brutality.

You seek to return us to our meek lives and violent deaths? So be it. Even so, this is MY domain, and though you have shown you have no trouble harming my kin you are not welcome to openly prey on them. You would do best to leave this place, mortal.

Go then, scurry back to your dark-feathered master. Tell her we will relent... for now.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=93617;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93617,0,0,0,0,'We are no mere prey animals any longer!',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=93617;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93617;
DELETE FROM `creature_questender` WHERE `quest`=93617;
DELETE FROM `gameobject_questender` WHERE `quest`=93617;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (255693,93617,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (255693,93617,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (255693);

-- 93848 Work Well Done (level 60, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=93848;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93848,2,616,0,0,5,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,275739,1,275740,1,275741,1,275736,1,275737,1,2765,6,0,'Work Well Done','Return to Ketharas and inform him of what occurred at the Summit of Eternity.','The magic that Ketharas was able to craft to counteract this threat was vital to this victory. Our druids should be able to replicate the magic and use it to dispel the wards empowering the Blackthorne Pact at scale.

You should go back to Ketharas and let him know what transpired here. Tell him that he has the thanks of the Guardians of Hyjal and the Cenarion Circle. He should know that he is always welcome amongst us should he desire a place alongside his fellow druids once again.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=93848;
DELETE FROM `quest_template_addon` WHERE `ID`=93848;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93848,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93848;
DELETE FROM `quest_classic_level` WHERE `ID`=93848;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93848,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93848;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93848,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=93848;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93848,0,0,0,0,0,0,0,0,'I am relieved to know that the magic we created was effective. It seems that this "oldstone" had at least one more bit of useful magic inside of him. I will also consider Tiala''s offer... perhaps. 

We have done good work together, and I hope that you will not forget this lesson: the wilds are bounteous, and beautiful, and they are worth protecting.

I give you one last gift, a memento of our time together.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=93848;
DELETE FROM `creature_queststarter` WHERE `quest`=93848;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93848;
DELETE FROM `creature_questender` WHERE `quest`=93848;
DELETE FROM `gameobject_questender` WHERE `quest`=93848;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,93848,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,93848,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (40833,256222);

-- 94782 The Western Post (level 57, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=94782;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94782,2,616,0,0,1,1.0,0,1.0,0,0,36700168,0,0,0,12261800583900083122,'The Western Post','Meet Zet''gan at the outpost.','With the warlocks under control, I''d say this area''s well in wing.

<The crow nods sagely, looking pleased.>

Though our work here is done, there are other areas that could use your help and as an underwing of mine I would like you to go see what all the fuss is about.

Follow the path northwest up the road to the old outpost. An old friend awaits!','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=94782;
DELETE FROM `quest_template_addon` WHERE `ID`=94782;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (94782,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=94782;
DELETE FROM `quest_classic_level` WHERE `ID`=94782;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94782,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94782;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94782,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=94782;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (94782,0,0,0,0,0,0,0,0,'How many Scourge you have ta kill on da way here? Never mind, we just don''t see too many people out here. Da village been trapped in dis corner of da mountain for a long time.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=94782;
DELETE FROM `creature_queststarter` WHERE `quest`=94782;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94782;
DELETE FROM `creature_questender` WHERE `quest`=94782;
DELETE FROM `gameobject_questender` WHERE `quest`=94782;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,94782,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,94782,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244511,257753);

-- 96025 As the Crow Flies (level 59, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=96025;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96025,2,616,0,0,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'As the Crow Flies','Meet Elaena''s friend at the summit in Hyjal.','Thank you for your help, $n. A dear friend of mine awaits your arrival at the summit.

You can find her up the road to the east.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=96025;
DELETE FROM `quest_template_addon` WHERE `ID`=96025;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96025,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96025;
DELETE FROM `quest_classic_level` WHERE `ID`=96025;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96025,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96025;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96025,2,59);
DELETE FROM `quest_offer_reward` WHERE `ID`=96025;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96025,0,0,0,0,0,0,0,0,'You''ve certainly earned quite the reputation here. Pleasure to finally meet you.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=96025;
DELETE FROM `creature_queststarter` WHERE `quest`=96025;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96025;
DELETE FROM `creature_questender` WHERE `quest`=96025;
DELETE FROM `gameobject_questender` WHERE `quest`=96025;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263406,96025,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,96025,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (254915,263406);

-- 96209 The Ancient, Orokai (level 58, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=96209;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96209,2,2361,0,95006,1,1.0,0,1.0,0,0,36700160,0,0,0,18446744073709551615,'The Ancient, Orokai','Seek out Orokai in Moonglade.','The ancient, Orokai, stands vigil just outside of town. Take this to him. The ancients are wondrous and wise. Provided this branch has not been separated from its parent tree for too long, he will be able to "speak" with it to learn what tales it has to tell.

You can find Orokai to the southwest of the town, not too far away.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=96209;
DELETE FROM `quest_template_addon` WHERE `ID`=96209;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96209,0,0,92612,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96209;
DELETE FROM `quest_classic_level` WHERE `ID`=96209;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96209,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96209;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96209,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96209;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96209,0,0,0,0,0,0,0,0,'What is this, little mortal? A branch? How curious...',71037);
DELETE FROM `quest_request_items` WHERE `ID`=96209;
DELETE FROM `creature_queststarter` WHERE `quest`=96209;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96209;
DELETE FROM `creature_questender` WHERE `quest`=96209;
DELETE FROM `gameobject_questender` WHERE `quest`=96209;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11802,96209,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (216289,96209,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11802,216289);

-- 96930 The Capricious Corvid (level 58, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=96930;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96930,2,616,0,96931,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'The Capricious Corvid','Return to the Curious Crow.','We need powerful magic indeed to counter the strength that Ve''han Talongrasp now commands. The staff Velician snatched might just be the key.

My powers as a druid are not what they once were. We will need aid from the divine denizens of the mountain in order to stop this evil.

Return to the crow you met up the mountain. She is wise but the spirits of the wilds are ever-capricious, even in the face of dire threats. She may be challenging, but we will need her help.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=96930;
DELETE FROM `quest_template_addon` WHERE `ID`=96930;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96930,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96930;
DELETE FROM `quest_classic_level` WHERE `ID`=96930;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96930,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96930;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96930,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96930;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96930,0,0,0,0,0,0,0,0,'Greetings again, Dirtwalker! You are still alive, it seems. It would also seem you''ve talked to that oldstone-in-the-cave, Ketharas.

So, what have you learned since last we spoke, hmm?

<The crow listens intently as you explain the journey Ketharas has sent you on thus far.>

A mortal... did this? Yes, yes, yes. You will need the aid of the other gods of Hyjal, indeed. Luckily for you, I think I may know just the benevolent bird to get your flight started!',71037);
DELETE FROM `quest_request_items` WHERE `ID`=96930;
DELETE FROM `creature_queststarter` WHERE `quest`=96930;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96930;
DELETE FROM `creature_questender` WHERE `quest`=96930;
DELETE FROM `gameobject_questender` WHERE `quest`=96930;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,96930,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96930,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (256222,257753);

-- 96931 Heading Up the Mountain (level 58, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=96931;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96931,2,616,0,92335,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'Heading Up the Mountain','Touch the Crow Effigy on the bridge overlooking the Cradle of Tranquility to call the Wild God, Jereman.','Listen, dirtwalker. I am, of course, known for my intellect and wit but there is one that is even more majestic and powerful than I.

Naturally, I am speaking of cleverest, most cunning, and comely of the Wild Gods, Jereman! Every bird knows her name, and she is wise beyond her wingspan. She certainly will know what is needed for that oldstone''s magic.

She nests up in what you dirtwalkers call the Cradle of Tranquility. Touch the crow effigy on the old bridge and she may appear!','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=96931;
DELETE FROM `quest_template_addon` WHERE `ID`=96931;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96931,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96931;
DELETE FROM `quest_classic_level` WHERE `ID`=96931;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96931,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96931;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96931,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96931;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96931,0,0,0,0,0,0,0,0,'Ah, dirtwa-, I mean mortal! What has brought you to my domain?

<Jereman listens to you as you recount your adventure on Hyjal with what appears to be a bemused expression.>

I see you have met the brightest and most clever bird of my flock. She is, of course, beloved by all. Only second to myself, naturally.

She was right to send you to me. So, that oldstone needs to draw upon the power of the Wild Gods, does he? Very well, then.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=96931;
DELETE FROM `creature_queststarter` WHERE `quest`=96931;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96931;
DELETE FROM `creature_questender` WHERE `quest`=96931;
DELETE FROM `gameobject_questender` WHERE `quest`=96931;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96931,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96931,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (257753,267158);

-- 96939 The Balance of Life and Death (level 58, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=96939;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96939,2,616,0,92317,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'The Balance of Life and Death','Speak to the Wild God, Marrosis.','I believe one of my good friends may have an idea for an additional source of power for Ketharas''s gambit.

He is close friend, of course, and he will be thrilled to lend his aid to an agent of my will such as yourself!

You can find that old stinkfeather in the area south of here that is crawling with undead. Mourning''s Rest I think you mortals call it?

Make sure you mention that I sent you! He will LOVE that... most certainly!','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=96939;
DELETE FROM `quest_template_addon` WHERE `ID`=96939;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96939,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96939;
DELETE FROM `quest_classic_level` WHERE `ID`=96939;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96939,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96939;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96939,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96939;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96939,0,0,0,0,0,0,0,0,'What have we here? An $r that speaks? Well this is... new. I''m not used to my food speaking to me by choice. Curious. I do wonder what could have possibly possessed you to come to me. You realize I eat corpses.

<Marrosis stares down his beak at you with a dour, and almost tired expression.>

Oh. You were sent here by HER weren''t you? I do hope she didn''t accompany you.

<He looks to the sky with the closest expression to a scowl a bird can make.>

The last thing I need is for that old crow to stick her talons in my business again.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=96939;
DELETE FROM `creature_queststarter` WHERE `quest`=96939;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96939;
DELETE FROM `creature_questender` WHERE `quest`=96939;
DELETE FROM `gameobject_questender` WHERE `quest`=96939;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96939,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267113,96939,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (267113,267158);

-- 96964 A Clever Creature (level 59, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=96964;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96964,2,616,0,92335,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'A Clever Creature','Speak to the Wild God Renalard.','If the hermit truly wants his little gambit to leave the nest and fly, it will likely need a potent energy source. One that can sustain itself without collapse.

<Jereman looks to the sky and clacks her beak together as she considers.>

Ah, yes. I know just the clever creature we can consult. Go north into the area you mortals refer to as Dae''gun, the one with the demons, and seek out the fox Wild God Renalard. I believe he will have a solution to our little puzzle.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=96964;
DELETE FROM `quest_template_addon` WHERE `ID`=96964;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96964,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96964;
DELETE FROM `quest_classic_level` WHERE `ID`=96964;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96964,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96964;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96964,2,59);
DELETE FROM `quest_offer_reward` WHERE `ID`=96964;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96964,0,0,0,0,0,0,0,0,'Well, well, well. How unexpected! A mortal here on Hyjal that is willing to risk life and limb to come and visit me in my abode. What brings you to my lands, hmm?

<Renalard''s mischievous expression grows and he bares his teeth in what appears to be a wide grin.>

Ah, so it was Jereman who sent you! Well, why didn''t you say so sooner? My, it has been some time since she came flapping about here last. Naturally I do have the answers to this little puzzle she has sent my way.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=96964;
DELETE FROM `creature_queststarter` WHERE `quest`=96964;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96964;
DELETE FROM `creature_questender` WHERE `quest`=96964;
DELETE FROM `gameobject_questender` WHERE `quest`=96964;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96964,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (259695,96964,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (259695,267158);

-- 92346 Beneath Nordrassil (level 55, min 45, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=92346;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92346,2,16,0,92343,1,1.0,0,1.0,0,0,36700168,0,0,0,12261800583900083122,'Beneath Nordrassil','Speak to Nara Wildmane at Elder Rise in Thunder Bluff.','You may have noticed the furbolg and satyr northeast of here, fighting over some burrow. The conflict does not interest me as much as what''s inside. That burrow seems to lead beneath the world tree, and who knows what could be under there?

We''re spread too thin to investigate ourselves, but I know a tauren who may appreciate the tip. Her name is Nara Wildmane, a druid in Thunder Bluff. Tell her Jediga sent you. Always good to have someone owe you a favor.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=92346;
DELETE FROM `quest_template_addon` WHERE `ID`=92346;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92346,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92346;
DELETE FROM `quest_classic_level` WHERE `ID`=92346;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92346,55,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92346;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92346,2,55);
DELETE FROM `quest_offer_reward` WHERE `ID`=92346;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (92346,0,0,0,0,0,0,0,0,'You''ve found a tunnel beneath the world tree? Alright, I''m listening.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=92346;
DELETE FROM `creature_queststarter` WHERE `quest`=92346;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92346;
DELETE FROM `creature_questender` WHERE `quest`=92346;
DELETE FROM `gameobject_questender` WHERE `quest`=92346;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (8587,92346,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (5770,92346,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (5770,8587);

-- 97540 Oasis (level 50, min 40, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=97540;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97540,2,440,0,0,4,1.0,0,1.0,0,0,0,0,0,0,18446744073709551615,'Oasis','Show the newly quenched Tooga the way back to his wife, Torta.','Oh, this fresh water smells so good... 

I''m going to stop for a moment and have a quick swim and a drink.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=97540;
DELETE FROM `quest_template_addon` WHERE `ID`=97540;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97540,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97540;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97540,6213,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97540;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97540,50,40,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97540;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97540,2,50);
DELETE FROM `quest_offer_reward` WHERE `ID`=97540;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97540,0,0,0,0,0,0,0,0,'Let''s continue on to Torta.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=97540;
DELETE FROM `creature_queststarter` WHERE `quest`=97540;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97540;
DELETE FROM `creature_questender` WHERE `quest`=97540;
DELETE FROM `gameobject_questender` WHERE `quest`=97540;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (5955,97540,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (5955,97540,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (5955);

-- 99670 Return to Jereman (level 60, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=99670;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99670,2,616,0,0,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,275738,1,2765,6,0,'Return to Jereman','Return to Jereman at the Cradle of Tranquility.','Jereman is fortunate to be alive. It sounds like she fled from the lodge in quite the hurry, no doubt thrilled to be freed from her predicament. 

She will wish to speak with you. Go, find her.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=99670;
DELETE FROM `quest_template_addon` WHERE `ID`=99670;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99670,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99670;
DELETE FROM `quest_classic_level` WHERE `ID`=99670;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99670,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99670;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99670,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=99670;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (99670,0,0,0,0,0,0,0,0,'Underwing!

I owe you a debt of gratitude it seems, my young friend. I admit I may have gotten in a bit over my wings with that last adventure. It may seem we Wild Gods are aloof, but we are immortal spirits of the wilds. Many threats do little to scare us.

Having experienced what happened to Velician first-talon however, I now know the danger lurking right under our beaks.

I must account for the other demigods at Hyjal''s summit. They have been too silent, and I fear the worst.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=99670;
DELETE FROM `creature_queststarter` WHERE `quest`=99670;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99670;
DELETE FROM `creature_questender` WHERE `quest`=99670;
DELETE FROM `gameobject_questender` WHERE `quest`=99670;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,99670,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,99670,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (40833,267158);

-- 82084 A Lesson in Literacy (level 45, min 42, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=82084;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (82084,2,0,0,0,5,1.0,0,1.0,0,0,3145992,0,0,0,18446744073709551615,221344,1,'A Lesson in Literacy','Track down and collect the spellbook materials requested by the librarian.','Your progress in the arcane arts has been exemplary, $n. I think you are ready to author a spellbook of your own.

Let''s see... a quill from the Owlbeasts of the Hinterlands, and ink derived from silithid resin... yes, that will do. And for the pages, the finest Farraki Papyrus!','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=82084;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (449288,82084,1,0,0,221359,1,0,1,NULL,71037),(449289,82084,1,1,1,221361,5,0,1,NULL,71037),(449290,82084,1,2,2,221360,8,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=82084;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (82084,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=82084;
DELETE FROM `quest_classic_level` WHERE `ID`=82084;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (82084,45,42,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=82084;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (82084,2,45);
DELETE FROM `quest_offer_reward` WHERE `ID`=82084;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (82084,0,0,0,0,0,0,0,0,'Your spellbook is ready, $N. May you fill its pages with arcane secrets to rival the ancient libraries of Elun''dris and Zuldazar.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=82084;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (82084,0,0,0,0,'Those spellbook materials will take you on quite a journey!',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=82084;
DELETE FROM `gameobject_queststarter` WHERE `quest`=82084;
DELETE FROM `creature_questender` WHERE `quest`=82084;
DELETE FROM `gameobject_questender` WHERE `quest`=82084;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (211022,82084,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (211022,82084,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (211022);

-- 90647 The Staff of the Mountain (level 57, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=90647;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (90647,2,616,0,92169,5,1.0,0,1.0,0,267079,36700160,0,0,0,18446744073709551615,'The Staff of the Mountain','Bring the Staff of the Mountain to Tiala Whitemane at the Summit of Eternity.','With all of the ingredients you assembled I was able infuse the staff you recovered with a new magic. You should now be able to bring this to bear to counteract the magic of the Wild Gods that Ve''han has so brazenly stolen.

We will need to test it, however. Bring this to the druid known as Tiala Whitemane at the Summit of Eternity. She may be able to help.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=90647;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480565,90647,1,0,3,267079,1,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=90647;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (90647,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=90647;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (90647,17719,0);
DELETE FROM `quest_classic_level` WHERE `ID`=90647;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (90647,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=90647;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (90647,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=90647;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (90647,0,0,0,0,0,0,0,0,'<Tiala studies the enchanted wand as you relay what has occurred in your journey so far.>

Ketharas created this... to combat Ve''han Talongrasp? This is incredibly fortuitous timing, $N. Ve''han and his Blackthorn Pact forces have been wreaking havoc here at the peak as of late.

I think I know just the way to test this magic.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=90647;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (90647,0,0,0,0,'What brings you to the summit, $c?',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=90647;
DELETE FROM `gameobject_queststarter` WHERE `quest`=90647;
DELETE FROM `creature_questender` WHERE `quest`=90647;
DELETE FROM `gameobject_questender` WHERE `quest`=90647;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,90647,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,90647,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (40833,256222);

-- 92147 Highfeather Helper (level 58, min 55, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=92147;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92147,2,616,0,0,5,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'Highfeather Helper','Slay $1oa Wormwing harpies on Mount Hyjal and bring their feathers to Phoebe Highfeather.','I am one of the last of the Highfeathers, the true followers of Aviana. We respect and revere the Matron of the Skies, and we call the Druids of the Talon our allies.

The Wormwing harpies have overrun much of this plateau. They reject our protector Aviana, and seek only to despoil the lands around us.

Blood has been spilled and must be repaid. Scatter their feathers to the wind.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=92147;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (470470,92147,1,0,3,268997,18,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=92147;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92147,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92147;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92147,20029,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92147;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92147,58,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92147;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92147,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=92147;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (92147,0,0,0,0,0,0,0,0,'With these losses, the Wormwings will surely be think twice about their brazen attacks. It is my hope that someday they submit themselves to the judgement of Aviana and atone for their crimes. Until then, we will not suffer them to live.

Remain vigilant, $c. They are likely to continue to be hostile, especially after we have returned their aggression.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=92147;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (92147,0,0,0,0,'You can find the nests of the Wormwings all over this plateau. Bring me their feathers as proof of your strikes against them.',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=92147;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92147;
DELETE FROM `creature_questender` WHERE `quest`=92147;
DELETE FROM `gameobject_questender` WHERE `quest`=92147;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,92147,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,92147,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (260825);

-- 92609 Feathers in Flight (level 57, min 54, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=92609;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92609,2,616,0,0,5,1.0,0,1.0,0,0,36700168,0,0,0,12261800583900083122,275441,1,'Feathers in Flight','Gather $1oa Hyjal Owl Feathers for Zet''gan.','We been tryin'' ta leave many a time, but keep gettin'' pulled back ta defend our brothas an'' sistas. Wit our defenses dwindlin'', it''s time we get ta restockin''.

Today we be needin'' arrows. Lots an'' lots o'' dem.

Find dem big, beautiful birds and bring us back dem long feathers for da straight shootin'' arrows.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=92609;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465205,92609,1,0,0,253341,9,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=92609;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92609,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92609;
DELETE FROM `quest_classic_level` WHERE `ID`=92609;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92609,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92609;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92609,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=92609;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (92609,0,0,0,0,0,0,0,0,'Dem do just fine.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=92609;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (92609,0,0,0,0,'You be findin'' dem nice, long feathers now, hm?',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=92609;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92609;
DELETE FROM `creature_questender` WHERE `quest`=92609;
DELETE FROM `gameobject_questender` WHERE `quest`=92609;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92609,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92609,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244511);

-- 93269 Top of the Post (level 58, min 56, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=93269;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93269,2,616,0,0,1,1.0,0,1.0,0,257809,36700160,0,0,0,18446744073709551615,260307,1,260308,1,'Top of the Post','Take mail from Everlook up to Innkeeper Sebelia on the summit of Mount Hyjal.','Now that you''ve recovered all the mail, you can take it all back with you to Mount Hyjal!

Should be no problem, right?','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=93269;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473280,93269,1,0,1,257809,1,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=93269;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93269,0,0,93406,1);
DELETE FROM `quest_classic_money` WHERE `ID`=93269;
DELETE FROM `quest_classic_level` WHERE `ID`=93269;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93269,58,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93269;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93269,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=93269;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93269,0,0,0,0,0,0,0,0,'Ah, you''ve returned with mail from abroad! I''ll make sure this is distributed to the correct people. Thank you so much.

We''ve all been so busy with problems up here that nobody has time for the mundane details!',71037);
DELETE FROM `quest_request_items` WHERE `ID`=93269;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93269,0,0,0,0,'Have you finished the trip?',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=93269;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93269;
DELETE FROM `creature_questender` WHERE `quest`=93269;
DELETE FROM `gameobject_questender` WHERE `quest`=93269;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11118,93269,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (243815,93269,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11118,243815);

-- 93041 Facing the Truth (level 38, min 35, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=93041;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93041,2,16651,0,93044,2,1.0,0,1.0,0,255941,36700160,0,0,0,18446744073709551615,92,0,50000,93,0,-250000,'Facing the Truth','Maintain your reputation with the Gelkis Clan, and bring an Accursed Skull and Gelkis Necromantic Garb to Uthek the Wise in Gelkis Village.','This discovery is devastating for our clan, but it is in our best interest to keep this only to those who need to know. Uthek is one such person who needs to be aware of what is going on here. I suspect she will know how to proceed.

Take this to show her. For good measure, we should also bring evidence of the necromancy itself to her. Find a skull that looks recently cursed. I suspect they may be hoarding them in the maws of one of the goliath''s skeletons.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=93041;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465987,93041,1,0,0,255945,1,0,1,NULL,71037),(465988,93041,1,1,1,255941,1,0,1,NULL,71037),(465989,93041,6,2,-1,92,9000,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=93041;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93041,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=93041;
DELETE FROM `quest_classic_level` WHERE `ID`=93041;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93041,38,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93041;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93041,2,38);
DELETE FROM `quest_offer_reward` WHERE `ID`=93041;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93041,0,0,0,0,0,0,0,0,'<Uthek listened to your explanation with an expression of doubt, until you presented the material evidence.>

I noticed our dwindling numbers, $N, but never would I have expected this! Necromancy... shamelessly wielded by those foul Magram. Now I learn that my clan is involved too?

<Uthek spits, only narrowly away from your direction.>

I will speak with the Khan. For now, you will prepare to return to the front lines.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=93041;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93041,0,0,0,0,'I did not expect to see you back so soon. Is this a bad omen?',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=93041;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93041;
DELETE FROM `creature_questender` WHERE `quest`=93041;
DELETE FROM `gameobject_questender` WHERE `quest`=93041;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (253177,93041,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (5397,93041,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (5397,253177);

-- Hand-added rows (drop chances from the Wowhead WoW Forever item pages, read 2026-11-29; who drops it agrees with Icy Veins)
-- 82084 A Lesson in Literacy: class quest. EG Link category 161 and Icy Veins "Category: Mage" agree, so it is mage only.
UPDATE `quest_template` SET `QuestSortID`=-161 WHERE `ID`=82084;
UPDATE `quest_template_addon` SET `AllowableClasses`=128 WHERE `ID`=82084;
-- 82084: Farraki Papyrus 221360 from Zul'Farrak Zombie 7286 (400/6868 = 5.8%) and Shallow Grave 128308/128403 (loot 8367, 130/12031 = 1.1%)
DELETE FROM `creature_loot_template` WHERE `Entry`=7286 AND `ItemType`=0 AND `Item`=221360;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (7286,0,221360,5.8,1,1,0,1,1,'Farraki Papyrus');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=8367 AND `ItemType`=0 AND `Item`=221360;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (8367,0,221360,1.1,1,1,0,1,1,'Farraki Papyrus');
-- 92147 Highfeather Helper: Wormwing Pinfeather 268997 (Wormwing Fledgling 249223 72.9% is left out: no template or spawns here yet)
DELETE FROM `creature_loot_template` WHERE `Entry` IN (249220,249221,249222,260826) AND `ItemType`=0 AND `Item`=268997;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(249220,0,268997,53.5,1,1,0,1,1,'Wormwing Pinfeather'),
(249221,0,268997,56.4,1,1,0,1,1,'Wormwing Pinfeather'),
(249222,0,268997,54.7,1,1,0,1,1,'Wormwing Pinfeather'),
(260826,0,268997,46.1,1,1,0,1,1,'Wormwing Pinfeather');
-- 92609 Feathers in Flight: Hyjal Owl Feather 253341 from Hyjal Owl 249053 (1908/4973 = 38.4%). Live players mostly loot it from
-- Hyjal Owl Nest 577746 (100%); the nest spawns follow when their positions are read.
DELETE FROM `creature_loot_template` WHERE `Entry`=249053 AND `ItemType`=0 AND `Item`=253341;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249053,0,253341,38.4,1,1,0,1,1,'Hyjal Owl Feather');
-- 93041 Facing the Truth: Accursed Skull 255945 already drops from object 587276 (3 spawns).
