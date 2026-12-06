-- WoW Forever: Forever quests players do on the live realm (build 1.60.1.71139) that our world did not have (Eastern Kingdoms
-- and Mount Hyjal, batch 1; earlier batches 2026_11_22_80/83/91, 2026_11_25_40, 2026_11_29_90). Full live record: title, story, objective line, levels, races, flags, objectives with
-- their live ids, rewards, start item, the giver's progress and reward lines, and the quest item drops they need.
-- Quest records and lines: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS, npcs.
-- Changed: picked and converted to our tables.
-- Who starts and ends each quest, quest chains, story/progress/reward lines EG Link lacks, and quest item drop chances:
-- Icy Veins WoW Forever database (db.icy-veins.com/wow-forever) and Wowhead Forever quest and item pages.
-- Every giver and turn-in here is on both the Wowhead Forever quest page and the Icy Veins page (read 2026-12-01).
-- Only quests whose giver, turn-in and every objective target exist and are spawned in our world are here.
-- Previous-quest locks only where the Icy Veins quest chain and a second source agree. Safe to run again: every row is replaced by key.

-- loot ids for creatures that had none
UPDATE `creature_template_difficulty` SET `LootID`=262684 WHERE `Entry`=262684 AND `DifficultyID`=0 AND `LootID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=262684 AND `ItemType`=0 AND `Item`=276235;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (262684,0,276235,72,1,1,0,1,1,'quest 97049');

-- 82208 Greater Friend of the Library (level 45, min 35, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=82208;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (82208,0,0,0,0,1,1.0,0,1.0,0,0,33554688,0,0,0,18446744073709551615,277254,1,277258,1,277260,1,'Greater Friend of the Library','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=82208;
DELETE FROM `quest_template_addon` WHERE `ID`=82208;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (82208,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=82208;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (82208,600,0);
DELETE FROM `quest_classic_level` WHERE `ID`=82208;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (82208,45,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=82208;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (82208,2,45);
DELETE FROM `quest_offer_reward` WHERE `ID`=82208;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (82208,0,0,0,0,0,0,0,0,'Thanks to your donations, the library is thriving.

Please, take this.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=82208;
DELETE FROM `creature_queststarter` WHERE `quest`=82208;
DELETE FROM `gameobject_queststarter` WHERE `quest`=82208;
DELETE FROM `creature_questender` WHERE `quest`=82208;
DELETE FROM `gameobject_questender` WHERE `quest`=82208;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (211022,82208,0),(211033,82208,0); -- Icy Veins: Owen Thadd, Garion Wendell
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (211022,82208,0),(211033,82208,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (211022,211033);

-- 84200 Saving the Best for Last (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84200;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84200,2,1537,81,0,2,2.0,0,1.0,0,0,8,0,0,0,6130900294268439629,226829,1,226825,1,'Saving the Best for Last','Give Deliana your Shadowcraft Cap and Shadowcraft Tunic.','That''s an amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved. Now maybe I''ll be able to sleep at night with both eyes shut.

As to your reward, I believe I have a few things that you''ll really enjoy.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84200;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (452067,84200,1,0,0,16707,1,0,1,NULL,71139),(452068,84200,1,1,1,16721,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84200;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (84200,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84200;
DELETE FROM `quest_classic_level` WHERE `ID`=84200;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84200,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84200;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84200,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=84200;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84200,0,0,0,0,0,0,0,0,'I''m going to miss you, $n. I owe you such a debt of gratitude; I think I''ll never be able to repay it.

I hope that you enjoy your new head and chest armor, and that it protects you for a long time to come.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=84200;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84200,0,0,0,0,'As per our deal, are you ready to hand over your Shadowcraft pieces in exchange for your new Darkmantle Cap and Tunic?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=84200;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84200;
DELETE FROM `creature_questender` WHERE `quest`=84200;
DELETE FROM `gameobject_questender` WHERE `quest`=84200;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84200,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84200,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- 91734 Remote Contact (level 52, min 44, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=91734;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91734,2,16,0,3517,1,1.0,0,1.0,0,0,0,0,0,0,12261800583900083122,76,6,0,'Remote Contact','Speak to Jediga in Azshara.','<The Forsaken sways unsteadily> 

''ey! <hic> Do me a favor ... would ya? 

Go to uh ... Azshara ''n ... tell <hic> Jediga ...

Expectin'' a ... ''mportant deliv''ry <hic>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91734;
DELETE FROM `quest_template_addon` WHERE `ID`=91734;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91734,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91734;
DELETE FROM `quest_classic_level` WHERE `ID`=91734;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91734,52,44,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91734;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91734,2,52);
DELETE FROM `quest_offer_reward` WHERE `ID`=91734;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91734,0,0,0,0,0,0,0,0,'Ah, so you''ve been in contact with Andron have you? Well then, let us get straight to business.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=91734;
DELETE FROM `creature_queststarter` WHERE `quest`=91734;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91734;
DELETE FROM `creature_questender` WHERE `quest`=91734;
DELETE FROM `gameobject_questender` WHERE `quest`=91734;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (6522,91734,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (8587,91734,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (6522,8587);

-- 91882 The Grand Alliance (level 55, min 55, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=91882;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91882,2,4,0,0,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'The Grand Alliance','Search Mount Hyjal for remnants of the Grand Alliance.','Years ago, the Horde and the Alliance put aside their differences to fight a greater threat--the Legion. On Mount Hyjal, the Grand Alliance forces battled Archimonde and his minions to a halt.

The retreat from the mountain was perilous, however, and some brave fighters were left behind.

Now that the way up the great mountain is again open, perhaps some of these heroes remain alive in the wilds? Go to Mount Hyjal and brave its dangers. Find what became of our forces there.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91882;
DELETE FROM `quest_template_addon` WHERE `ID`=91882;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91882,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91882;
DELETE FROM `quest_classic_level` WHERE `ID`=91882;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91882,55,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91882;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91882,2,55);
DELETE FROM `quest_offer_reward` WHERE `ID`=91882;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91882,0,0,0,0,0,0,0,0,'Yes, we are the survivors you seek. As you can see, we''ve been forced to keep... uneasy company.

Once the threat of Archimonde was gone, prior hostilities flared to the surface again. Though Alliance and Horde can work together in the face of the Scourge, we do not forget our old conflicts, nor do we forgive.

It is survival that binds us, not friendship.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=91882;
DELETE FROM `creature_queststarter` WHERE `quest`=91882;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91882;
DELETE FROM `creature_questender` WHERE `quest`=91882;
DELETE FROM `gameobject_questender` WHERE `quest`=91882;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7826,91882,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,91882,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7826,244517);

-- 94832 Belle's Ring (level 58, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=94832;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94832,2,16591,0,0,1,1.0,0,1.0,0,273798,36700416,0,0,0,6130900294268439629,273798,1,'Belle''s Ring','Show the ring to Daythor Brellan.','Unfortunately I haven''t had much luck with identifying the ring''s owner to bring closure to their family.

Perhaps Daythor can be of assistance. He knew the others of our regiment quite well.

I only hope it does not bring back unpleasant memories...','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=94832;
DELETE FROM `quest_template_addon` WHERE `ID`=94832;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (94832,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=94832;
DELETE FROM `quest_classic_level` WHERE `ID`=94832;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94832,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94832;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94832,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=94832;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (94832,0,0,0,0,0,0,0,0,'Hmm... T Belle you say?

That name does sound familiar... Ah, yes. Thomas! Thomas Belle.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=94832;
DELETE FROM `creature_queststarter` WHERE `quest`=94832;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94832;
DELETE FROM `creature_questender` WHERE `quest`=94832;
DELETE FROM `gameobject_questender` WHERE `quest`=94832;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,94832,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (264521,94832,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244517,264521);

-- 96797 The Orphan (level 54, min 45, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96797;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96797,2,4,0,0,4,1.0,0,1.0,0,0,264,0,0,0,6130900294268439629,2740,5,0,'The Orphan','Travel to Nethergarde Keep in the Blasted Lands and locate Sergeant Danneth.','We often try to find surviving family for many of our charges, and occasionally we find something hopeful. I''ve received word that Randal here may have a surviving family member. The man''s name is Danneth, and he is a soldier stationed at Nethergarde Keep. I need someone to travel there and find the man.

If you can, please convince Danneth to come retrieve his nephew. I don''t think the two have ever met, but they are family all the same and Randal belongs with him.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96797;
DELETE FROM `quest_template_addon` WHERE `ID`=96797;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96797,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96797;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96797,12225,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96797;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96797,54,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96797;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96797,2,54);
DELETE FROM `quest_offer_reward` WHERE `ID`=96797;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96797,0,0,0,0,0,0,0,0,'Danneth? I''m sorry to tell you this but he''s been missing for days.

His squad was ambushed near Serpent''s Spine. We never recovered a body, but chances aren''t good that he''s still alive, I''m afraid.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96797;
DELETE FROM `creature_queststarter` WHERE `quest`=96797;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96797;
DELETE FROM `creature_questender` WHERE `quest`=96797;
DELETE FROM `gameobject_questender` WHERE `quest`=96797;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (34365,96797,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (266524,96797,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (34365,266524);

-- 96798 Into the Darkness (level 54, min 45, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96798;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96798,2,4,0,0,5,1.0,0,1.0,0,0,264,0,0,0,6130900294268439629,2740,5,0,'Into the Darkness','Find Sergeant Danneth somewhere in the Serpent''s Coil caverns southeast of Nethergarde Keep.','Sergeant Danneth was last seen on patrol with his squad near Serpent''s Coil, just south of Nethergarde Keep. One of the members of his squad stumbled back into the keep, badly wounded and claiming that the entire squad was killed or captured. That soldier died a few hours later, unfortunately.

We don''t have confirmation that Danneth is dead, but chances aren''t good. I can''t spare the men to push into the cult''s lair, but if you wanted to go and look for the man, I''d not refuse the aid.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96798;
DELETE FROM `quest_template_addon` WHERE `ID`=96798;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96798,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96798;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96798,15263,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96798;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96798,54,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96798;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96798,2,54);
DELETE FROM `quest_offer_reward` WHERE `ID`=96798;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96798,0,0,0,0,0,0,0,0,'Th-thank you, $c. I don''t think I''d have lasted long in this place alone.

I''m still too weak to fight, but if you are up to do the heavy lifting then we might be able to punch through these bastards and make it back to the keep.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96798;
DELETE FROM `creature_queststarter` WHERE `quest`=96798;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96798;
DELETE FROM `creature_questender` WHERE `quest`=96798;
DELETE FROM `gameobject_questender` WHERE `quest`=96798;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (266524,96798,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (266508,96798,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (266508,266524);

-- 97049 Essence of Seeping Slimes (level 60, min 55, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=97049;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97049,2,16985,81,0,5,2.675,0,1.0,0,0,33554696,0,0,0,12261800583900083122,279932,1,279902,1,68,5,0,76,3,0,'Essence of Seeping Slimes','Gather $1oa Seeping Slime Essence in the Shaper''s Terrace.','If you''re headed into Shaper''s Terrace, I would ask a favor of you.

There are reports of slimes that live in the pools by the colorless Achromatic Crystal. I believe their essence could be of use in my experiments, and would like you to bring me some samples for study.

I will make it worth your while.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97049;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474904,97049,1,0,2,276235,8,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97049;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97049,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97049;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97049,9000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97049;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97049,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97049;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97049,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=97049;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97049,0,0,0,0,0,0,0,0,'Mmm, how interesting! It seems to have some kind of rejuvenating effect even on rotted skin. It appears to make the skin look less withered or aged. It obviously does not change the rotted nature but this is still quite noteworthy.

I will need to inform my colleagues right away!

Oh, yes. Here is your coin, now be on your way. I have experiments to run.

<Chemist Fuely makes a dismissive motion with his hand as he turns back to his experiments.>',71139);
DELETE FROM `quest_request_items` WHERE `ID`=97049;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (97049,0,0,0,0,'Hello, can I help you?

Oh, yes, $n. Have you collected the Seeping Slime Essence I asked about?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=97049;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97049;
DELETE FROM `creature_questender` WHERE `quest`=97049;
DELETE FROM `gameobject_questender` WHERE `quest`=97049;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (10136,97049,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (10136,97049,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (10136);

-- 97405 Noise Complaints (level 44, min 38, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=97405;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97405,2,33,1,0,6,1.0,0,1.0,0,0,8,0,0,0,6130900294268439629,277979,1,277980,1,277981,1,54,5,0,'Noise Complaints','Knaz Blunderflame wants you to kill $1oa Mosh''Ogg Spellcrafters, $2oa Mosh''Ogg Warmongers, $3oa Mosh''Ogg Maulers, and $4oa Mosh''Ogg Shaman at the Mosh''Ogg Ogre Mount.','Gnaz over there has been building that death trap for the competition all the way over in Kalimdor. I have been warning him that his constant late-night tinkering is making a ton of noise, and last night I saw an ogre peeking his ugly head out from behind that tree!

He''s obsessed with this ambitious dream to win the Mirage Raceway Championships, but I''m obsessed with not getting mauled to death! Please head over the hill to the north and make sure they stop snooping around the place.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97405;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475878,97405,0,0,2,710,3,0,1,NULL,71139),(475879,97405,0,1,3,709,3,0,1,NULL,71139),(475880,97405,0,2,4,678,3,0,1,NULL,71139),(475881,97405,0,3,5,679,3,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97405;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97405,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97405;
DELETE FROM `quest_classic_level` WHERE `ID`=97405;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97405,44,38,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97405;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97405,2,44);
DELETE FROM `quest_offer_reward` WHERE `ID`=97405;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97405,0,0,0,0,0,0,0,0,'Is it done? Sheesh, I sure hope so. I don''t think Gnaz realizes that if we anger the ogres enough that they''ll march all the way up here and rip his little race cart to pieces!

Thank you, I can breathe a sigh of relief now.

<Knaz does, indeed, breathe a sigh of relief.>',71139);
DELETE FROM `quest_request_items` WHERE `ID`=97405;
DELETE FROM `creature_queststarter` WHERE `quest`=97405;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97405;
DELETE FROM `creature_questender` WHERE `quest`=97405;
DELETE FROM `gameobject_questender` WHERE `quest`=97405;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (8679,97405,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (8679,97405,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (8679);

-- 99193 A Donation of Mageweave (level 60, min 40, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=99193;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99193,0,279,0,0,3,1.0,0,1.0,0,0,0,0,0,0,6130900294268439629,2779,6,0,'A Donation of Mageweave','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=99193;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479594,99193,1,0,0,4338,60,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=99193;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99193,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99193;
DELETE FROM `quest_classic_level` WHERE `ID`=99193;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99193,60,40,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99193;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99193,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=99193;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (99193,0,0,0,0,0,0,0,0,'Wonderful! We thank you for your generous donation, $n!',71139);
DELETE FROM `quest_request_items` WHERE `ID`=99193;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (99193,0,0,0,0,'Our mages have been captivated studying the properties of this ''Mageweave'' cloth that is so common here on Azeroth. If you could produce a donation of sixty pieces of mageweave cloth it would be a most welcome boon to our studies. Such generosity would surely be noted by the High Order, as well!

If you have the sixty pieces of mageweave cloth on you and are ready to donate them, I''m able to take them from you now.
Mageweave Cloth (60)



WH.ge(''icon-list-icon1'').appendChild(g_items.createIcon(4338, 0, 60, null, null));


{"ox":"This quest has objectives in $$.","sx":"This quest starts in $$.","ex":"This quest ends in $$.","sex":"This quest starts and ends in $$.","osx":"This quest has objectives and starts in $$.","oex":"This quest has objectives and ends in $$.","osx_ey":"This quest has objectives and starts in $$ and ends in $$.","oex_sy":"This quest has objectives and ends in $$ and starts in $$.","sx_ey":"This quest starts in $$ and ends in $$.","ox_sy":"This quest starts in $$ and has objectives in $$.","ox_ey":"This quest has objectives in $$ and ends in $$.","ox_sey":"This quest starts and ends in $$ and has objectives in $$.","ox_sy_ez":"This quest starts in $$, has objectives in $$ and ends in $$."}



//<![CDATA[
var g_mapperData = {};
var myMapper = new Mapper({"parent":"fweiuasf","objectives":{"16544":{"zone":"City of Dalaran","mappable":1,"levels":[[{"type":1,"point":"start","name":"Belanaa Windveil","coord":[""],"coords":[],"id":276170,"reactalliance":1,"reacthorde":0},{"type":1,"point":"end","name":"Belanaa Windveil","coord":[""],"coords":[],"id":276170,"reactalliance":1,"reacthorde":0}]]}},"zoneparent":"lksjdowlha","zones":[[16544,1]],"missing":1});
//]]>',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=99193;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99193;
DELETE FROM `creature_questender` WHERE `quest`=99193;
DELETE FROM `gameobject_questender` WHERE `quest`=99193;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (276170,99193,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (276170,99193,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (276170);

-- 99194 A Donation of Runecloth (level 60, min 50, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=99194;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99194,0,279,0,0,5,1.0,0,1.0,0,0,0,0,0,0,18446744073709551615,2779,6,0,'A Donation of Runecloth','','','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=99194;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479597,99194,1,0,0,14047,60,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=99194;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99194,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99194;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (99194,19800,0);
DELETE FROM `quest_classic_level` WHERE `ID`=99194;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99194,60,50,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99194;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99194,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=99194;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (99194,0,0,0,0,0,0,0,0,'Fantastic--these will go right to use, I assure you. Thank you again for your assistance! We''d certainly be lost without you.

With all the donations you''ve made, I would certainly process any additional runecloth donations you care to make in the future.

Just be sure to check in with me, and I''ll personally make sure that your good deeds won''t go unrecognized!',71037);
DELETE FROM `quest_request_items` WHERE `ID`=99194;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (99194,0,0,0,0,'$n, thank you for your previous contributions to the High Order. As we work hard to keep up with our people''s demand for cloth, runecloth is in particularly short supply. We sincerely hope that you will be able to help us as you have in the past!

If you are willing, please bring me what runecloth you can spare. We''ll initially accept a single donation of sixty, and then we''ll go from there.
Runecloth (60)



WH.ge(''icon-list-icon1'').appendChild(g_items.createIcon(14047, 0, 60, null, null));


{"ox":"This quest has objectives in $$.","sx":"This quest starts in $$.","ex":"This quest ends in $$.","sex":"This quest starts and ends in $$.","osx":"This quest has objectives and starts in $$.","oex":"This quest has objectives and ends in $$.","osx_ey":"This quest has objectives and starts in $$ and ends in $$.","oex_sy":"This quest has objectives and ends in $$ and starts in $$.","sx_ey":"This quest starts in $$ and ends in $$.","ox_sy":"This quest starts in $$ and has objectives in $$.","ox_ey":"This quest has objectives in $$ and ends in $$.","ox_sey":"This quest starts and ends in $$ and has objectives in $$.","ox_sy_ez":"This quest starts in $$, has objectives in $$ and ends in $$."}



//<![CDATA[
var g_mapperData = {};
var myMapper = new Mapper({"parent":"fweiuasf","objectives":{"16544":{"zone":"City of Dalaran","mappable":1,"levels":[[{"type":1,"point":"start","name":"Belanaa Windveil","coord":[""],"coords":[],"id":276170,"reactalliance":1,"reacthorde":0},{"type":1,"point":"end","name":"Belanaa Windveil","coord":[""],"coords":[],"id":276170,"reactalliance":1,"reacthorde":0}]]}},"zoneparent":"lksjdowlha","zones":[[16544,1]],"missing":1});
//]]>',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=99194;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99194;
DELETE FROM `creature_questender` WHERE `quest`=99194;
DELETE FROM `gameobject_questender` WHERE `quest`=99194;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (276170,99194,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (276170,99194,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (276170);

-- 96978 Violent Venison (level 57, min 54, live build 71091)
DELETE FROM `quest_template` WHERE `ID`=96978;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96978,2,616,0,0,1,1.0,0,1.0,0,0,36700168,0,0,0,18446744073709551615,'Violent Venison','Speak to the Wild God, Kala''th.','Ever since those nasty Blackthorne druids came to power many of the less powerful gods here on Hyjal have... well to be blunt they''ve attempted to upend the natural order of things.

The very worst offender of this is Kala''th.

<Jereman rolls her eyes.>

That silly deer seems to fashion herself and her herd as predators. Again.

Don''t get me wrong, it was quite amusing at first, but now it is time we get things back in wing.

Go speak to her to see if you can bring her back to reason, please.','','',71091);
DELETE FROM `quest_objectives` WHERE `QuestID`=96978;
DELETE FROM `quest_template_addon` WHERE `ID`=96978;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96978,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96978;
DELETE FROM `quest_classic_level` WHERE `ID`=96978;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96978,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96978;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96978,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=96978;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96978,0,0,0,0,0,0,0,0,'Stay back, wielder of fire and metal! Perhaps you are accustomed to my kind being your prey, but no more!

Jereman is not the only god on this mountain. Take care, mortal, lest you cross a power greater than your own. You meddle in the affairs of gods at your own peril!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96978;
DELETE FROM `creature_queststarter` WHERE `quest`=96978;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96978;
DELETE FROM `creature_questender` WHERE `quest`=96978;
DELETE FROM `gameobject_questender` WHERE `quest`=96978;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96978,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (255693,96978,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (255693,267158);


-- 96978 in Russian (Wowhead WoW Forever's Russian quest page, read 2026-11-30; line breaks become $B, as in 2026_11_30_53).
DELETE FROM `quest_template_locale` WHERE `ID`=96978 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96978,'ruRU','Ожесточенный олень','Поговорите с дикой богиней Кала''т.','С тех пор как ненормальные друиды Черношипа набрали силу, многие хиджальские божества помельче, прямо скажем... захотели нарушить природный порядок.$B$BА хуже всех Кала''т.$B$B<Джереман закатывает глаза.>$B$BЭта олениха возомнила себя и свое стадо хищниками. В который раз.$B$BНет, сначала-то было даже забавно, но дальше так продолжаться не может.$B$BПоговори с ней и попробуй образумить.','','','','','','',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=96978 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (96978,'ruRU','Прочь, слуга огня и металла! Ты по привычке видишь во мне добычу, но тем временам пришел конец!$B$BДжереман – не единственное божество на горе. Берегись, смертный, ибо ты играешь с силой много превыше твоей. Вмешательство в дела божеств может стоить тебе жизни!',71139);
