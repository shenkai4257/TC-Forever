-- WoW Forever quests our world did not have: Ravasaur Provisions 94399 (Un'Goro), the Alliance end of the Thousand Needles shaman
-- chain (Heed My Call 96135, The Tempest's Weapons 96016) and the Kum'isha chain (The Found One 93684, To Serve Kum'isha 93685,
-- Kum'isha's Endeavors 93686). The old classic Kum'isha quests 2521/2522/3501/3502 stay (Wowhead Forever still lists them on her).
-- Quest record: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS (players' quest
-- caches) build 1.60.1.71139. Changed: picked and converted to our tables.
-- Givers and turn-ins, Ravasaur Provisions being repeatable, and the meat droppers: Wowhead WoW Forever (read 3 December 2026).
-- Meat chance: Wowhead counts every kill (1-3%), so the Forever quest objective rule applies (2026_10_27_98: x1.84, 48% floor,
-- quest only) = 48%; a Wowhead player who did the quest twice saw 40-50%.
-- INFERRED: 96135/96016 are shaman only like the rest of the chain (79358 before them, and the Horde 79366/79442).
-- Reward text is not in the data: none is set. Safe to run again: every row is replaced by key.


-- 94399 Ravasaur Provisions (level 60, min 58, Horde): Mor'vek gives and takes it; repeatable (Wowhead Forever players), 50 Ravasaur Trainers reputation
DELETE FROM `quest_template` WHERE `ID`=94399;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94399,2,490,0,0,0,1.0,0,1.0,0,8,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,630,3,0,7,'Ravasaur Provisions','Collect 5 Diemetradon Meats and 5 Pterrodax Meats for Mor''vek in Un''Goro Crater.','The Ravasaur in Un''Goro are entirely carnivorous. That means they only eat meat. This place may be chock full of resources, but that just means the jungle can turn into a bloodbath on the rare occasion when prey becomes scarce.\n\nAll across Un''Goro, you are going to find diemetradons and pterrodaxes. Bring me their meats!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=94399;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (468499,94399,1,0,0,264360,5,0,1,NULL,71139),(468500,94399,1,1,1,264361,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=94399;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`) VALUES (94399,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=94399;
DELETE FROM `quest_classic_level` WHERE `ID`=94399;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94399,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94399;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94399,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=94399;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94399;
DELETE FROM `creature_questender` WHERE `quest`=94399;
DELETE FROM `gameobject_questender` WHERE `quest`=94399;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11701,94399,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (11701,94399,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11701,11701);

-- 96135 Heed My Call (level 40, min 30, Alliance shaman): Veyric Thunderhame gives and takes it; same ritual (event 102554) and Ravaging Tempest as the Horde 79366
DELETE FROM `quest_template` WHERE `ID`=96135;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96135,2,-82,1,96016,5,1.0,0,1.0,268582,36700160,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,'Heed My Call','Use the Twisted Totems to put an end to the quilboar ritual.','Euck, just bein'' around these blasted totems is givin'' me the willies--but that''s good. This much twisted corruption will be exactly what we need tae summon the quilboar''s elementals.\n\nGo to the Thousand Needles and find a suitable spot for your defenses. The steam pools should work. They''re rich with fire, earth, water, and air alike. Place these totems and be ready for a fight. The Razormane won''t take too kindly to yer interference.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96135;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475235,96135,1,0,0,212792,1,0,1,NULL,71139),(478201,96135,1,1,1,268582,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96135;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`,`ProvidedItemCount`) VALUES (96135,0,64,79358,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=96135;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96135,5000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96135;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96135,40,30,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96135;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96135,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=96135;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96135;
DELETE FROM `creature_questender` WHERE `quest`=96135;
DELETE FROM `gameobject_questender` WHERE `quest`=96135;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259023,96135,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (259023,96135,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (259023,259023);

-- 96016 The Tempest's Weapons (level 40, min 30, Alliance shaman): Veyric Thunderhame gives it, Bath'rah the Windwatcher takes it
DELETE FROM `quest_template` WHERE `ID`=96016;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96016,2,-82,0,0,6,1.0,0,1.0,212792,36700160,0,0,0,6130900294268439629,280696,1,280607,1,280605,1,280604,1,0,0,0,0,'The Tempest''s Weapons','Deliver the Eye of the Tempest to Bath''rah the Windwatcher in Alterac Mountains.','Ye did good, and I can see yer itchin'' fer yer reward. Sorry tae say, I''m not exactly a dwarf of many possessions.\n\n<Veyric gestures broadly at his remote location.>\n\nTell ye what, though. I hear a troll named the Windwatcher lives out in the Alterac Mountains. He''s a powerful shaman himself, and an expert in storm elementals. If ye bring that there elemental core to him, I bet he can make ye a weapon worthy of yer victory.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96016;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475242,96016,1,0,0,212792,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96016;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`,`ProvidedItemCount`) VALUES (96016,0,64,96135,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=96016;
DELETE FROM `quest_classic_level` WHERE `ID`=96016;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96016,40,30,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96016;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96016,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=96016;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96016;
DELETE FROM `creature_questender` WHERE `quest`=96016;
DELETE FROM `gameobject_questender` WHERE `quest`=96016;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259023,96016,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (6176,96016,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (259023,6176);

-- 93684 The Found One (level 55, min 45): Magtoor gives it after Visions of Another 93679, Kum'isha the Collector takes it (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=93684;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93684,2,4,0,93685,3,1.0,0,1.0,0,8,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,'The Found One','Find the draenei searching for draenethyst in the Blasted Lands.','While I know of no other settlement like ours, I have seen lost ones south of here in the Blasted Lands. They are much like the ones of Fallow Sanctuary--hostile and mindless. I assumed that was the fate which befell all of our kind there.\n\nHowever, if Onku''s vision points to a lone draenei wandering a wasteland, then perhaps I was wrong.\n\nI am calling on you once again, $n. Find this draenei and aid them however you can.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93684;
DELETE FROM `quest_template_addon` WHERE `ID`=93684;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`) VALUES (93684,0,0,93679,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93684;
DELETE FROM `quest_classic_level` WHERE `ID`=93684;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93684,55,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93684;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93684,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=93684;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93684;
DELETE FROM `creature_questender` WHERE `quest`=93684;
DELETE FROM `gameobject_questender` WHERE `quest`=93684;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (1776,93684,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7363,93684,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (1776,7363);

-- 93685 To Serve Kum'isha (level 55, min 45): Kum'isha gives and takes it, after The Found One
DELETE FROM `quest_template` WHERE `ID`=93685;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93685,2,4,0,0,7,1.0,0,1.0,0,8,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,'To Serve Kum''isha','Find a Flawless Draenethyst Sphere in the Blasted Lands, and bring it to Kum''isha the Collector.\n\nBe warned, this gem is one of the rarest crystals in all of Azeroth. Any creature in these lands could be holding a Flawless Draenethyst Sphere.','Can your miniscule brain comprehend the rarity of a flawless sphere of draenethyst, $r? Draenei have spent lifetimes in search of just one of these crystals, only to meet horrible fates, their purpose unfulfilled.\n\nSo you stand before Kum''isha, knowing what Kum''isha has requested and still wish to assist? Very well, $r... At any time during your travels across these lands, should you find a flawless sphere of draenethyst, return it to me and I shall reward you with riches beyond your wildest dreams.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93685;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (467154,93685,1,0,0,8244,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93685;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`) VALUES (93685,0,0,93684,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93685;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (93685,29965,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93685;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93685,55,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93685;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93685,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=93685;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93685;
DELETE FROM `creature_questender` WHERE `quest`=93685;
DELETE FROM `gameobject_questender` WHERE `quest`=93685;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7363,93685,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7363,93685,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7363,7363);

-- 93686 Kum'isha's Endeavors (level 55, min 45): Kum'isha gives and takes it. INFERRED: needs To Serve Kum'isha first, as its classic twin 2522 needs 2521
DELETE FROM `quest_template` WHERE `ID`=93686;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93686,2,4,0,0,5,1.0,0,1.0,0,0,0,0,0,18446744073709551615,10752,1,0,0,0,0,0,0,0,0,0,0,'Kum''isha''s Endeavors','Find and return a Flawless Draenethyst Sphere to Kum''isha the Collector.','Even though the rift was only a partial success, Kum''isha must continue his attempts.\n\nThe hope of the Draenei is as fervent as your greed for trinkets, $r. Go back out into these cursed lands and recover another flawless draenethyst sphere.\n\nOf course, the choice to take on this task is completely left to you *grin*.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93686;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (467157,93686,1,0,0,8244,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93686;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`) VALUES (93686,0,0,93685,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93686;
DELETE FROM `quest_classic_level` WHERE `ID`=93686;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93686,55,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93686;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93686,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=93686;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93686;
DELETE FROM `creature_questender` WHERE `quest`=93686;
DELETE FROM `gameobject_questender` WHERE `quest`=93686;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7363,93686,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7363,93686,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7363,7363);

-- Ravasaur Provisions meats, quest only (Wowhead Forever droppers)
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item` IN (264360,264361);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT DISTINCT t.`LootID`,0,m.`item`,48,1,1,0,1,1,m.`c` FROM `creature_template_difficulty` t JOIN (
  SELECT 9162 e,264360 item,'Young Diemetradon: Diemetradon Meat (Ravasaur Provisions 94399)' c UNION ALL
  SELECT 9163,264360,'Diemetradon: Diemetradon Meat (Ravasaur Provisions 94399)' UNION ALL
  SELECT 9164,264360,'Elder Diemetradon: Diemetradon Meat (Ravasaur Provisions 94399)' UNION ALL
  SELECT 279811,264360,'Young Diemetradon (Riverglades): Diemetradon Meat (Ravasaur Provisions 94399)' UNION ALL
  SELECT 9165,264361,'Fledgling Pterrordax: Pterrordax Meat (Ravasaur Provisions 94399)' UNION ALL
  SELECT 9166,264361,'Pterrordax: Pterrordax Meat (Ravasaur Provisions 94399)' UNION ALL
  SELECT 9167,264361,'Frenzied Pterrordax: Pterrordax Meat (Ravasaur Provisions 94399)') m ON m.e=t.`Entry` AND t.`DifficultyID`=0 AND t.`LootID`<>0;
-- into each creature's own loot list (LootID); one with no loot list (LootID 0) gets nothing: the PC check lists them
