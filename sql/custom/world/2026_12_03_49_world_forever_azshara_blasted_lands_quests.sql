-- Azshara and Blasted Lands quests that live has and our world lacked, where everything they need is on our realm (gap list
-- gapfind-1203; checked against the dev world with the read-only kit gapaz-1203, 3 Dec 2026):
--   Azshara: Legashi Horns 86747 (Ekkal, after The Legashi Threat 86746), Chieftain Bloodmaw 87346 (Gorn One Eye),
--   Home on the Range 91488, Winter Frontier Fishery 91610 and Deadliest Catch 91611 (Kurll), Deadliest Catch 89015 (Berdun
--   Cliffbrew), Remote Contact 91735 (Jes'rimon to Jediga). Blasted Lands: Chains That Bind 81917 (Bloodmage Lynnore),
--   Escaping the Shadows 96811 (Sergeant Danneth to Lieutenant Connar).
-- Plus the quest drops those quests need and our world lacked: Bloodmaw's Basher 236631 (Chieftain Bloodmaw), Mammoth Shark
-- Steak 238507 (Mammoth Shark), Infernal Chain Link 220214 (the six Shadowsworn kinds).
-- Quest records (texts, flags, races, objectives with their live ids, rewards, next quest): EG Link (Efficient Games, CC BY 4.0),
-- live builds 70938/71139. Givers and takers: Wowhead WoW Forever and Icy Veins WoW Forever quest pages agree (read 3 Dec
-- 2026); 86747's giver is on Icy Veins only (Wowhead shows only Ekkal as taker), the lock after 86746 is the data-check note
-- of 21 Nov. Progress and reward lines and the drop chances: Icy Veins.
-- Held (need NPCs, objects or scripts our world lacks; the gapaz-1203 output lists them): 86792, 86812, 86813, 86814, 88809,
-- 88813, 89037, 89038, 91497, 91500, 91531, 91538, 91547, 91548, 91568, 91569, 91685, 92345, 81919, 93572.
-- Safe to run again: every row is replaced by key.

-- 86747 Legashi Horns (level 53, min 47, races 18446744073709551615): 235903 gives it, 235903 takes it
DELETE FROM `quest_template` WHERE `ID`=86747;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('86747',0,16,0,0,1,1.0,0,1.0,0,3145728,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,576,5,0,'Legashi Horns','<NO LOG DESCRIPTION>','You have certainly proven yourself to me, $n, but the others of my tribe are less easily persuaded. For that, you will need to continue your efforts against the Legashi.\n\nBring to me the horns of slain Legashi satyr. Every bundle you bring me will serve as a symbol of your service to the Blackmaw.','','',70938);
DELETE FROM `quest_objectives` WHERE `QuestID`=86747;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (457334,86747,1,0,3,235256,5,0,1,NULL,70938);
DELETE FROM `quest_template_addon` WHERE `ID`=86747;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (86747,0,0,86746,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=86747;
DELETE FROM `quest_classic_level` WHERE `ID`=86747;
DELETE FROM `quest_template_classic_level` WHERE `ID`=86747;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86747,53,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86747,2,53);
DELETE FROM `creature_queststarter` WHERE `quest`=86747;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86747;
DELETE FROM `creature_questender` WHERE `quest`=86747;
DELETE FROM `gameobject_questender` WHERE `quest`=86747;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (235903,86747,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (235903,86747,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (235903,235903);

-- 87346 Chieftain Bloodmaw (level 55, min 47, races 18446744073709551615): 11555 gives it, 11555 takes it
DELETE FROM `quest_template` WHERE `ID`=87346;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('87346',2,16,0,86814,5,1.0,0,1.0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,576,5,0,'Chieftain Bloodmaw','Kill Chieftain Bloodmaw and bring his mace to Gorn One Eye in Timbermaw Hold.','When the Legashi overran the Blackmaw, the rest of the Timbermaw sealed their passage to the hold to keep out the satyr. We had no idea they lived on as refugees.\n\nI would gladly aid my brethren, but we are fighting our own battles. Like the Legashi threaten the Blackmaw, the Deadwood do likewise to us. We haven''t many warriors to spare.\n\nThe Deadwood chieftain, Bloodmaw, is in Felpaw Village to the south. Eliminating him would greatly ease our struggle. Bring me his mace, and you will have our aid.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=87346;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (457906,87346,1,0,1,236631,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=87346;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (87346,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=87346;
DELETE FROM `quest_classic_level` WHERE `ID`=87346;
DELETE FROM `quest_template_classic_level` WHERE `ID`=87346;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (87346,13419,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (87346,55,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (87346,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=87346;
DELETE FROM `gameobject_queststarter` WHERE `quest`=87346;
DELETE FROM `creature_questender` WHERE `quest`=87346;
DELETE FROM `gameobject_questender` WHERE `quest`=87346;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11555,87346,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (11555,87346,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11555,11555);

-- 91488 Home on the Range (level 48, min 45, races 12261800583900083122): 3621 gives it, 3621 takes it
DELETE FROM `quest_template` WHERE `ID`=91488;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91488',2,16,0,0,5,1.0,0,1.0,0,36700168,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,5,0,'Home on the Range','Bring 5 Mosshoof Hides to Kurll at Valormok in Azshara.','During our last skirmish with the blood elves, my tent was badly damaged. For three nights, I have been at the mercy of the elements.\n\nIt can be repaired with a few mosshoof hides, but a lack of sleep has left me unable to hunt them myself.\n\nThe easiest mosshooves to hunt are west and south of here, but the hide of any mooshoof will do.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91488;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462899,91488,1,0,0,238463,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91488;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91488,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91488;
DELETE FROM `quest_classic_level` WHERE `ID`=91488;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91488;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91488,6600,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91488,48,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91488,2,48);
DELETE FROM `creature_queststarter` WHERE `quest`=91488;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91488;
DELETE FROM `creature_questender` WHERE `quest`=91488;
DELETE FROM `gameobject_questender` WHERE `quest`=91488;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3621,91488,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3621,91488,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3621,3621);

-- 91610 Winter Frontier Fishery (level 48, min 45, races 12261800583900083122): 3621 gives it, 3621 takes it
DELETE FROM `quest_template` WHERE `ID`=91610;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91610',2,16,0,89015,5,1.0,0,1.0,0,3145736,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,259890,1,0,0,0,0,0,0,0,76,5,0,'Winter Frontier Fishery','Fish up 10 Winter Squid for Kurll at Valormok.','Meat is well and good, but a varied diet makes the body stronger.\n\nWinter squid are in season, and can be fished from the coasts here in Azshara. I never took to angling myself. I much prefer the safety of land. Although, were you to fish some up, or obtain them via some other means, I would greatly appreciate it.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91610;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (463113,91610,1,0,0,13755,10,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91610;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91610,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91610;
DELETE FROM `quest_classic_level` WHERE `ID`=91610;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91610;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91610,48,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91610,2,48);
DELETE FROM `creature_queststarter` WHERE `quest`=91610;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91610;
DELETE FROM `creature_questender` WHERE `quest`=91610;
DELETE FROM `gameobject_questender` WHERE `quest`=91610;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3621,91610,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3621,91610,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3621,3621);

-- 91611 Deadliest Catch (level 56, min 50, races 12261800583900083122): 3621 gives it, 3621 takes it
DELETE FROM `quest_template` WHERE `ID`=91611;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91611',2,16,1,0,5,1.0,0,1.0,0,36700168,0,0,0,12261800583900083122,260210,1,260211,1,260212,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,6,0,'Deadliest Catch','Bring a Mammoth Shark Steak to Kurll at Valormok.','If you wish for a true test of angling prowess, there are bigger fish than you can catch with a rod.\n\nMammoth Sharks lurk in the deepest waters of the northern and southern coasts. They swim far out, right before the sea floor drops away into the great ocean.\n\nThey are massive creatures. I would advise you to bring a hunting party. \n\nIf you do go after one, bring me a cut of the meat.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91611;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (463115,91611,1,0,0,238507,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91611;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91611,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91611;
DELETE FROM `quest_classic_level` WHERE `ID`=91611;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91611;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91611,56,50,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91611,2,56);
DELETE FROM `creature_queststarter` WHERE `quest`=91611;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91611;
DELETE FROM `creature_questender` WHERE `quest`=91611;
DELETE FROM `gameobject_questender` WHERE `quest`=91611;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3621,91611,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3621,91611,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3621,3621);

-- 89015 Deadliest Catch (level 56, min 50, races 6130900294268439629): 240482 gives it, 240482 takes it
DELETE FROM `quest_template` WHERE `ID`=89015;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('89015',2,16,1,0,5,1.0,0,1.0,0,36700168,0,0,0,6130900294268439629,260210,1,260211,1,260212,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,47,5,0,'Deadliest Catch','Bring a Mammoth Shark Steak to Berdun Cliffbrew at Talrendis Point in Azshara.','If ye fancy yourself a real angler, there''s bigger fish out here than ye can catch with a rod.\n\nMammoth Sharks lurk in the deepest waters of the northern an'' southern coasts. They swim far out, right before the sea floor drops away into the great ocean.\n\nThey''re mighty big; I''d advise ye take a group of anglers with ye. \n\nDwarf like me? I prefer dry land. Those sharks''d swallow me in one bite.\n\nIf ye do go hunting one, bring me a cut o'' the meat. I''d be mighty thankful.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=89015;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (459532,89015,1,0,0,238507,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=89015;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (89015,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=89015;
DELETE FROM `quest_classic_level` WHERE `ID`=89015;
DELETE FROM `quest_template_classic_level` WHERE `ID`=89015;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (89015,56,50,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (89015,2,56);
DELETE FROM `creature_queststarter` WHERE `quest`=89015;
DELETE FROM `gameobject_queststarter` WHERE `quest`=89015;
DELETE FROM `creature_questender` WHERE `quest`=89015;
DELETE FROM `gameobject_questender` WHERE `quest`=89015;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (240482,89015,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (240482,89015,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (240482,240482);

-- 91735 Remote Contact (level 52, min 44, races 12261800583900083122): 8659 gives it, 8587 takes it
DELETE FROM `quest_template` WHERE `ID`=91735;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91735',2,16,0,3517,1,1.0,0,1.0,0,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,6,0,'Remote Contact','Speak to Jediga in Azshara.','Listen, $c, you''d best not be hangin'' round here for long. But since you are, perhaps you can do a little favor for me?\n\nI be expecting a certain something from a Jediga, in Azshara. She and some orcs be havin'' a camp out there. Go and tell her Jes''rimon sent you, and I''ll owe you one.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91735;
DELETE FROM `quest_template_addon` WHERE `ID`=91735;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91735,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91735;
DELETE FROM `quest_classic_level` WHERE `ID`=91735;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91735;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91735,52,44,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91735,2,52);
DELETE FROM `creature_queststarter` WHERE `quest`=91735;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91735;
DELETE FROM `creature_questender` WHERE `quest`=91735;
DELETE FROM `gameobject_questender` WHERE `quest`=91735;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (8659,91735,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (8587,91735,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (8659,8587);

-- 81917 Chains That Bind (level 54, min 45, races 18446744073709551615): 7506 gives it, 7506 takes it
DELETE FROM `quest_template` WHERE `ID`=81917;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('81917',2,4,0,81919,5,1.0,0,1.0,0,35651592,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Chains That Bind','Bring 5 infernal chain links to Bloodmage Lynnore in the Blasted Lands','I have seen this creature you call "Calefactus" many times in my field studies. By all accounts, it appears to be a nigh-invulnerable core hound made from Fel energies.\n\nHowever, if what you say is true, and the Twilight''s Hammer were planning to enslave it, then there may be a way to subdue the beast.\n\nThe Shadowsworn, to the south-east, are known to perform dark rituals, including the enslavement of Fel creatures. Perhaps members of their order carry a clue to weakening Calefactus?','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=81917;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (448993,81917,1,0,0,220214,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=81917;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (81917,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=81917;
DELETE FROM `quest_classic_level` WHERE `ID`=81917;
DELETE FROM `quest_template_classic_level` WHERE `ID`=81917;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (81917,15263,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (81917,54,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (81917,2,54);
DELETE FROM `creature_queststarter` WHERE `quest`=81917;
DELETE FROM `gameobject_queststarter` WHERE `quest`=81917;
DELETE FROM `creature_questender` WHERE `quest`=81917;
DELETE FROM `gameobject_questender` WHERE `quest`=81917;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7506,81917,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7506,81917,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7506,7506);

-- 96811 Escaping the Shadows (level 54, min 45, races 6130900294268439629): 266508 gives it, 266524 takes it
DELETE FROM `quest_template` WHERE `ID`=96811;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('96811',2,4,0,96799,5,1.0,0,1.0,0,259,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2740,5,0,'Escaping the Shadows','Escort Sergeant Danneth out of the Serpent''s Coil caves and back to Nethergarde Keep.','I think I''m ready now. Let''s get going when you are ready.','Escort Sergeant Danneth','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96811;
DELETE FROM `quest_template_addon` WHERE `ID`=96811;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (96811,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96811;
DELETE FROM `quest_classic_level` WHERE `ID`=96811;
DELETE FROM `quest_template_classic_level` WHERE `ID`=96811;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96811,15263,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96811,54,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96811,2,54);
DELETE FROM `creature_queststarter` WHERE `quest`=96811;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96811;
DELETE FROM `creature_questender` WHERE `quest`=96811;
DELETE FROM `gameobject_questender` WHERE `quest`=96811;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (266508,96811,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (266524,96811,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (266508,266524);


-- progress and reward lines (Icy Veins)
DELETE FROM `quest_request_items` WHERE `ID`=81917;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (81917,0,0,0,0,'Have you found a tool to weaken Calefactus, $r?',0);
DELETE FROM `quest_request_items` WHERE `ID`=86747;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (86747,0,0,0,0,'You have certainly proven yourself to me, $n, but the others of my tribe are less easily persuaded. For that, you will need to continue your efforts against the Legashi. Bring to me the horns of slain Legashi satyr. Every bundle you bring me will serve as a symbol of your service to the Blackmaw.',0);
DELETE FROM `quest_request_items` WHERE `ID`=87346;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (87346,0,0,0,0,'My conditions are firm. Help in our plight, and we will help in yours.',0);
DELETE FROM `quest_request_items` WHERE `ID`=89015;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (89015,0,0,0,0,'Gettin'' cold feet about the shark? I wouldn''t blame ye.',0);
DELETE FROM `quest_request_items` WHERE `ID`=91488;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (91488,0,0,0,0,'Do you have those hides yet, $c? I see rain clouds forming in the sky...',0);
DELETE FROM `quest_request_items` WHERE `ID`=91610;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (91610,0,0,0,0,'Any luck with your fishing? I sense the others are beginning to tire of my mosshoof stew.',0);
DELETE FROM `quest_request_items` WHERE `ID`=91611;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (91611,0,0,0,0,'Having doubts about the shark hunt? I can hardly blame you.',0);
DELETE FROM `quest_request_items` WHERE `ID`=96811;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96811,0,0,0,0,'What did you find?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=81917;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (81917,0,0,0,0,0,0,0,0,'Interesting... yes, I can work with this.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=86747;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (86747,0,0,0,0,0,0,0,0,'You have shown yourself to be a stalwart ally once again. I will spread word of your noble deeds among the furbolg of Ursolan!',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=87346;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (87346,0,0,0,0,0,0,0,0,'Impressive, $r. Without their chieftain, the remaining Deadwood should be scrambling. As promised, the warriors freed up by your efforts will fight with you against the Legashi.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=89015;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (89015,0,0,0,0,0,0,0,0,'Look at you! A bonafide frontier fisherman! Hats off to ye, friend.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=91488;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91488,0,0,0,0,0,0,0,0,'Thank you, friend. It will be good to sleep with a cover over my head again. And for you as well, if you wish.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=91610;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91610,0,0,0,0,0,0,0,0,'A worthy haul! These will cook nicely.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=91611;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91611,0,0,0,0,0,0,0,0,'By the spirits, what a catch! My hat goes off to you, $c. You are truly a master of the sea.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=91735;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91735,0,0,0,0,0,0,0,0,'Ah, so you''ve been in contact with Jes''rimon have you? Well then, let us get straight to business.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=96811;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96811,0,0,0,0,0,0,0,0,'Knowing Danneth survived is a relief. He''s a tough one.',0);

-- quest item drops (Icy Veins WoW Forever item pages, read 3 Dec 2026; the same NPCs on Wowhead), only while the quest needs them
DELETE l FROM `creature_loot_template` l JOIN `creature_template_difficulty` d ON d.`LootID`=l.`Entry` AND d.`DifficultyID`=0 WHERE l.`ItemType`=0 AND l.`Item`=220214 AND d.`Entry` IN (6008,6007,6009,6004,6005,6006);
DELETE l FROM `creature_loot_template` l JOIN `creature_template_difficulty` d ON d.`LootID`=l.`Entry` AND d.`DifficultyID`=0 WHERE l.`ItemType`=0 AND l.`Item`=236631 AND d.`Entry` IN (9462);
DELETE l FROM `creature_loot_template` l JOIN `creature_template_difficulty` d ON d.`LootID`=l.`Entry` AND d.`DifficultyID`=0 WHERE l.`ItemType`=0 AND l.`Item`=238507 AND d.`Entry` IN (12125);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,236631,13.7,1,1,0,1,1,'Icy Veins WoW Forever 13.7%' FROM `creature_template_difficulty` d WHERE d.`Entry`=9462 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,238507,87.4,1,1,0,1,1,'Icy Veins WoW Forever 87.4%' FROM `creature_template_difficulty` d WHERE d.`Entry`=12125 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,220214,7.54,1,1,0,1,1,'Icy Veins WoW Forever 7.54%' FROM `creature_template_difficulty` d WHERE d.`Entry`=6008 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,220214,6.67,1,1,0,1,1,'Icy Veins WoW Forever 6.67%' FROM `creature_template_difficulty` d WHERE d.`Entry`=6007 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,220214,4.36,1,1,0,1,1,'Icy Veins WoW Forever 4.36%' FROM `creature_template_difficulty` d WHERE d.`Entry`=6009 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,220214,2.92,1,1,0,1,1,'Icy Veins WoW Forever 2.92%' FROM `creature_template_difficulty` d WHERE d.`Entry`=6004 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,220214,1.48,1,1,0,1,1,'Icy Veins WoW Forever 1.48%' FROM `creature_template_difficulty` d WHERE d.`Entry`=6005 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) SELECT d.`LootID`,0,220214,1.21,1,1,0,1,1,'Icy Veins WoW Forever 1.21%' FROM `creature_template_difficulty` d WHERE d.`Entry`=6006 AND d.`DifficultyID`=0 AND d.`LootID`<>0;
