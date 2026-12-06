-- Azshara and Blasted Lands: the 18 live quests that waited for their creatures and objects (on the realm since
-- 2026_12_03_80/_81/_82, the data farm's az1203). Apply after those three.
--   Azshara, Timbermaw: Thinning Their Forces 86792 (Korsa), Transmuted Tincture 86812 (Elder Bramblesnap), Blackmaw
--     Counter-Offensive 86814 (Gorn One Eye -> Gatekeeper Rageroar).
--   Azshara, Alliance: Preserving Eldarath 88809 and The Head of the Serpent 88813 (Commander Truesong), Murloc Thieves 89037
--     and A Monumental Task 89038 (Saria Fairmoon), Beneath Nordrassil 92345 (Truesong -> Mathrengyl Bearwalker).
--   Azshara, Horde: Seals of the Sin'dorei 91497, An Explosive Gambit 91500 (-> Ag'tor Bloodfist), Revenge Exacted 91531
--     (Ag'tor -> Belgrom Rockmaul), Sin'dorei Tome of Summoning 91538 (-> Jediga) and 91547 (Jediga -> Zevrost), Vek'zol 91548
--     (Zevrost), Long Walks on the Beach 91568, Blue Gold 91569 and Ley of the Land 91685 (Izvi Gildfizz).
--   Blasted Lands: Brought to Heel 81919 (Bloodmage Lynnore).
-- Quest records (texts, flags, levels, start items, objectives with their live ids, rewards, next quest): EG Link (Efficient
-- Games, CC BY 4.0, https://creativecommons.org/licenses/by/4.0/), live builds 70532-71139; picked and converted to our tables.
-- Givers, takers and the chain order: Icy Veins WoW Forever quest pages (read 2026-12-03, facts only). No progress or reward
-- lines are in any source we have, so none are written.
-- The Head of the Serpent 88813 follows either Preserving Eldarath 88809 or Reclaiming Ravencrest 88812 (Icy Veins "One of"):
-- both name it as their next quest, and one of them is enough. Transmuted Tincture leads to Potential Panacea 86813, which is
-- not on the realm yet, so its next-quest link waits.
-- Safe to run again: every row is replaced by key.

-- 86792 Thinning Their Forces (level 54, min 47, races 18446744073709551615): 236770 gives it, 236770 takes it
DELETE FROM `quest_template` WHERE `ID`=86792;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('86792',2,16,0,86797,5,1.0,0,1.0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,576,5,0,'Thinning Their Forces','Kill $1oa Legashi Hellraisers, $2oa Legashi Soulstealers, and $3oa Legashi Blackguards for Korsa outside Legashi Stronghold.','The satyr within the Legashi stronghold are even more fearsome than those of the outer camps. When our party was discovered, we found ourselves overwhelmed.\n\nOne of us was slain, and another captured. I was the only one able to successfully retreat. I cannot return to Rageroar with my head hung in shame, but I cannot fight the Legashi alone, either.\n\nI ask you, then, to assist me in weakening the satyr''s forces. Go into their stronghold and slay them.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=86792;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (457426,86792,0,0,1,236874,6,0,1,NULL,71139),(457428,86792,0,1,3,236867,4,0,1,NULL,71139),(457427,86792,0,2,2,236876,2,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=86792;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (86792,0,0,86791,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=86792;
DELETE FROM `quest_classic_level` WHERE `ID`=86792;
DELETE FROM `quest_template_classic_level` WHERE `ID`=86792;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (86792,13763,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86792,54,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86792,2,54);
DELETE FROM `creature_queststarter` WHERE `quest`=86792;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86792;
DELETE FROM `creature_questender` WHERE `quest`=86792;
DELETE FROM `gameobject_questender` WHERE `quest`=86792;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (236770,86792,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (236770,86792,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (236770,236770);

-- 86812 Transmuted Tincture (level 53, min 47, races 18446744073709551615): 235906 gives it, 235906 takes it
DELETE FROM `quest_template` WHERE `ID`=86812;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('86812',2,16,0,86813,4,1.0,0,1.0,235509,36700160,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,255731,1,0,0,0,0,0,0,0,576,5,0,'Transmuted Tincture','Use the Satyrweed Tincture on $1oa Mosshoof Coursers or Thunderhead Skystormers after weakening them.','I have transmuted the firewater into a tincture which I believe will be the key to undoing the Legashi''s corruption. Eager as I am to ease the suffering of the Blackmaw, it must be tested.\n\nI have seen many of the coursers and skystormers east of Ursolan suffering from the satyr''s corruption. They will serve as our test subjects.\n\nGo, and test my would-be cure on the afflicted beasts. Before giving the tincture the beast must be weakened to ensure it can be administered with little resistance.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=86812;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (457452,86812,0,0,3,236987,3,0,1,'Satyrweed Tincture tested',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=86812;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (86812,0,0,86927,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=86812;
DELETE FROM `quest_classic_level` WHERE `ID`=86812;
DELETE FROM `quest_template_classic_level` WHERE `ID`=86812;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86812,53,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86812,2,53);
DELETE FROM `creature_queststarter` WHERE `quest`=86812;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86812;
DELETE FROM `creature_questender` WHERE `quest`=86812;
DELETE FROM `gameobject_questender` WHERE `quest`=86812;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (235906,86812,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (235906,86812,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (235906,235906);

-- 86814 Blackmaw Counter-Offensive (level 55, min 47, races 18446744073709551615): 11555 gives it, 236573 takes it
DELETE FROM `quest_template` WHERE `ID`=86814;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('86814',2,16,1,92065,6,1.0,0,1.0,235518,36700160,0,0,0,18446744073709551615,260183,1,260184,1,260185,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,576,6,0,'Blackmaw Counter-Offensive','Plant the Timbermaw War Banner at the Legashi Stronghold in Azshara. Kill Prince Halanox, report your victory to Gatekeeper Rageroar at Ursolan.','I will send the reinforcements to Ursolan at once. \n\nTake this banner. When you are ready to face Halanox, plant it in his demonic summoning circle. This will provoke him, and signal our warriors to strike.\n\nOnce Halanox is defeated, inform Gatekeeper Rageroar.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=86814;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (457456,86814,0,0,0,235892,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=86814;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (86814,0,0,87346,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=86814;
DELETE FROM `quest_classic_level` WHERE `ID`=86814;
DELETE FROM `quest_template_classic_level` WHERE `ID`=86814;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (86814,4000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86814,55,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86814,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=86814;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86814;
DELETE FROM `creature_questender` WHERE `quest`=86814;
DELETE FROM `gameobject_questender` WHERE `quest`=86814;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11555,86814,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (236573,86814,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11555,236573);

-- 88809 Preserving Eldarath (level 52, min 45, races 6130900294268439629): 239822 gives it, 239822 takes it
DELETE FROM `quest_template` WHERE `ID`=88809;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('88809',2,16,0,88813,5,1.0,0,1.0,0,36700168,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,69,5,0,'Preserving Eldarath','Collect $1oa Eldarath Relics from Spitelash Serpent Guards, Spitelash Sirens, and Spitelash Myrmidons, and Lord Sarthiss'' Head for Commander Truesong in Azshara.','Millennia ago, Eldarath was a sight to behold; a living testament to the glory and might of the Kaldorei. What we call Eldarath today is hardly a pile of rubble by comparison.\n\nNonetheless, what remains is worth salvaging, if only to preserve our history. The Spitelash must be driven out before Eldarath is completely ransacked.\n\nFollowing the road north east will lead you right into the heart of the ruins. Go there, and retrieve as many of our relics as you can--and their commander''s head.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=88809;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (459134,88809,1,0,1,280608,12,0,1,'Eldarath Relic',71139),(459135,88809,1,1,2,280610,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=88809;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (88809,0,0,88807,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=88809;
DELETE FROM `quest_classic_level` WHERE `ID`=88809;
DELETE FROM `quest_template_classic_level` WHERE `ID`=88809;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (88809,12700,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (88809,52,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (88809,2,52);
DELETE FROM `creature_queststarter` WHERE `quest`=88809;
DELETE FROM `gameobject_queststarter` WHERE `quest`=88809;
DELETE FROM `creature_questender` WHERE `quest`=88809;
DELETE FROM `gameobject_questender` WHERE `quest`=88809;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,88809,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,88809,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (239822,239822);

-- 88813 The Head of the Serpent (level 55, min 47, races 6130900294268439629): 239822 gives it, 239822 takes it
DELETE FROM `quest_template` WHERE `ID`=88813;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('88813',2,16,0,0,5,1.0,0,1.0,0,36700168,0,0,0,6130900294268439629,260208,1,260209,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,69,5,0,'The Head of the Serpent','Bring Warlord Krellian''s head to Commander Truesong in Azshara.','Your final target is Warlord Krellian, the leader of the Spitelash. He cowers behind his guards in the Temple of Zin-Malor in the ruins of Eldarath.\n\nCut off Krelian''s head, and his minions will be slithering back to the sea in fear. Then, finally, Azshara will belong to Kaldorei once again.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=88813;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (459142,88813,1,0,0,238057,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=88813;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (88813,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=88813;
DELETE FROM `quest_classic_level` WHERE `ID`=88813;
DELETE FROM `quest_template_classic_level` WHERE `ID`=88813;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (88813,55,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (88813,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=88813;
DELETE FROM `gameobject_queststarter` WHERE `quest`=88813;
DELETE FROM `creature_questender` WHERE `quest`=88813;
DELETE FROM `gameobject_questender` WHERE `quest`=88813;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,88813,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,88813,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (239822,239822);

-- 89037 Murloc Thieves (level 52, min 47, races 6130900294268439629): 239831 gives it, 239831 takes it
DELETE FROM `quest_template` WHERE `ID`=89037;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('89037',2,16,0,89038,5,1.0,0,1.0,0,36700168,0,0,0,6130900294268439629,260180,1,260181,1,260182,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Murloc Thieves','Take the Memory Crystal from Razorgill near the Tower of Eldara, and bring it to Saria Fairmoon in Azshara.','On the beaches of the northern peninsula, east of here, I came upon the Tower of Eldara. While surveying the site, I noticed a large orange murloc wielding a spiked club, and carrying a peculiar glowing crystal. Given the location, it was likely the kind that the highborne used to store their history and memories.\n\nWe must recover that crystal, $r. Who knows what secrets it could contain?\n\nThe best route to the tower is along the cliffs, with the nearest way up being just west of here.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=89037;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (459545,89037,1,0,0,238385,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=89037;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (89037,0,0,88884,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=89037;
DELETE FROM `quest_classic_level` WHERE `ID`=89037;
DELETE FROM `quest_template_classic_level` WHERE `ID`=89037;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (89037,52,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (89037,2,52);
DELETE FROM `creature_queststarter` WHERE `quest`=89037;
DELETE FROM `gameobject_queststarter` WHERE `quest`=89037;
DELETE FROM `creature_questender` WHERE `quest`=89037;
DELETE FROM `gameobject_questender` WHERE `quest`=89037;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (239831,89037,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239831,89037,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (239831,239831);

-- 89038 A Monumental Task (level 55, min 47, races 6130900294268439629): 239831 gives it, 239831 takes it
DELETE FROM `quest_template` WHERE `ID`=89038;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('89038',2,16,0,89053,5,1.0,0,1.0,0,36700168,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'A Monumental Task','Search for the Mark of the Queen among the ruins of the Ravencrest Monument, and bring it to Saria Fairmoon in Azshara.','It is said that Queen Azshara once bestowed a gift upon the kaldorei of House Ravencrest; an emblem of great beauty and magical power. This mark was given as recognition of the Ravencrests'' unwavering loyalty to the queen. \n\nThe mark was last seen near the Ravencrest Monument, atop the cliffs of the southern peninsula. Securing such a relic would be the discovery of a lifetime.\n\nAs always, the ruins of the monument are crawling with Spitelash, but I trust you''re rather adept at handling them by now.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=89038;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (459552,89038,1,0,0,238517,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=89038;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (89038,0,0,89037,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=89038;
DELETE FROM `quest_classic_level` WHERE `ID`=89038;
DELETE FROM `quest_template_classic_level` WHERE `ID`=89038;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (89038,15002,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (89038,55,47,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (89038,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=89038;
DELETE FROM `gameobject_queststarter` WHERE `quest`=89038;
DELETE FROM `creature_questender` WHERE `quest`=89038;
DELETE FROM `gameobject_questender` WHERE `quest`=89038;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (239831,89038,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239831,89038,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (239831,239831);

-- 92345 Beneath Nordrassil (level 55, min 45, races 6130900294268439629): 239822 gives it, 4217 takes it
DELETE FROM `quest_template` WHERE `ID`=92345;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('92345',2,16,0,92344,1,1.0,0,1.0,0,36700168,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Beneath Nordrassil','Speak to Mathrengyl Bearwalker at the Cenarion Enclave in Darnassus.','You may have noticed the furbolg and satyr north of here fighting over a burrow. The conflict does not interest me as much as what could be inside. That burrow seems to lead beneath Nordrassil.\n\nI don''t think I need to tell you how this could be of interest to the Kaldorei.\n\nWe have our hands full here as it is, but the druids of Darnassus should be informed. Find Mathrengyl Bearwalker in the Cenarion Enclave. He can decide if this is something worth pursuing.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92345;
DELETE FROM `quest_template_addon` WHERE `ID`=92345;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (92345,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92345;
DELETE FROM `quest_classic_level` WHERE `ID`=92345;
DELETE FROM `quest_template_classic_level` WHERE `ID`=92345;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92345,55,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92345,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=92345;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92345;
DELETE FROM `creature_questender` WHERE `quest`=92345;
DELETE FROM `gameobject_questender` WHERE `quest`=92345;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,92345,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (4217,92345,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (239822,4217);

-- 91497 Seals of the Sin'dorei (level 53, min 44, races 12261800583900083122): 247449 gives it, 247449 takes it
DELETE FROM `quest_template` WHERE `ID`=91497;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91497',2,16,0,91500,5,1.0,0,1.0,0,8,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,5,0,'Seals of the Sin''dorei','Bring the Seal of the Warden, Seal of the Warrior, and Seal of the Ranger to the Sin''dorei Tome of Summoning.','<The seal of the first crystal bears the mark of a sword. Its energy must be channeled by an expert warrior.\n\nThe seal of the middle crystal bears the mark of a glaive. Its energy must be channeled by one of both martial and magical prowess.\n\nThe seal of the last crystal bears the mark of a talon. Its energy must be channeled by one at home in the wilds.\n\nIt''s likely that some of Rimtori''s officers are carrying these seals to aid her in the spell. Taking them would no doubt be troublesome for her.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91497;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462973,91497,1,0,0,246725,1,0,1,NULL,71139),(462908,91497,1,1,1,246721,1,0,1,NULL,71139),(462974,91497,1,2,2,246722,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91497;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91497,0,0,3505,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91497;
DELETE FROM `quest_classic_level` WHERE `ID`=91497;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91497;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91497,11156,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91497,53,44,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91497,2,53);
DELETE FROM `creature_queststarter` WHERE `quest`=91497;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91497;
DELETE FROM `creature_questender` WHERE `quest`=91497;
DELETE FROM `gameobject_questender` WHERE `quest`=91497;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (247449,91497,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (247449,91497,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (247449,247449);

-- 91500 An Explosive Gambit (level 55, min 44, races 12261800583900083122): 247449 gives it, 8576 takes it
DELETE FROM `quest_template` WHERE `ID`=91500;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91500',2,16,0,91531,4,1.0,0,1.0,249390,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,5,0,'An Explosive Gambit','Break the Seals of the Sin''dorei, then bring Magus Rimtori''s head to Ag''tor Bloodfist in Valormok.','<Seeing how the energies of the crystals are attuned to the seals, you reason that destroying a seal, thereby releasing its energy all at once, could cause its crystal to do the same.\n\nThe explosive results would certainly draw Rimtori''s ire. It would also present the perfect opportunity to attack her while she''s flustered.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91500;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462912,91500,1,0,1,10597,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91500;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91500,0,0,91497,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91500;
DELETE FROM `quest_classic_level` WHERE `ID`=91500;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91500;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91500,9975,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91500,55,44,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91500,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=91500;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91500;
DELETE FROM `creature_questender` WHERE `quest`=91500;
DELETE FROM `gameobject_questender` WHERE `quest`=91500;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (247449,91500,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (8576,91500,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (247449,8576);

-- 91531 Revenge Exacted (level 55, min 44, races 12261800583900083122): 8576 gives it, 4485 takes it
DELETE FROM `quest_template` WHERE `ID`=91531;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91531',2,1637,0,0,5,1.0,0,1.0,10597,0,0,0,0,12261800583900083122,10709,1,11120,1,287075,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,6,0,'Revenge Exacted','Bring the Head of Magus Rimtori to Belgrom Rockmaul in Orgrimmar.','Return to Belgrom in Orgrimmar. He will want to see her head for himself!$B$BAh, this is indeed a good day. Thank you for your help, $n.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91531;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462946,91531,1,0,0,10597,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91531;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91531,0,0,91500,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91531;
DELETE FROM `quest_classic_level` WHERE `ID`=91531;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91531;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91531,4000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91531,55,44,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91531,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=91531;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91531;
DELETE FROM `creature_questender` WHERE `quest`=91531;
DELETE FROM `gameobject_questender` WHERE `quest`=91531;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (8576,91531,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (4485,91531,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (8576,4485);

-- 91538 Sin'dorei Tome of Summoning (level 55, min 44, races 12261800583900083122): 247449 gives it, 8587 takes it
DELETE FROM `quest_template` WHERE `ID`=91538;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91538',2,16,0,91547,1,1.0,0,1.0,246770,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,1,0,'Sin''dorei Tome of Summoning','Bring the Sin''dorei Tome of Summoning back to Jediga in Valormok.','Rimtori''s tome still sits atop its pedestal. Who knows what secrets its pages could hold? \n\nPerhaps it would be best not to leave such a powerful artifact out here in the wilds.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91538;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462956,91538,1,0,0,246770,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91538;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91538,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91538;
DELETE FROM `quest_classic_level` WHERE `ID`=91538;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91538;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91538,55,44,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91538,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=91538;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91538;
DELETE FROM `creature_questender` WHERE `quest`=91538;
DELETE FROM `gameobject_questender` WHERE `quest`=91538;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (247449,91538,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (8587,91538,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (247449,8587);

-- 91547 Sin'dorei Tome of Summoning (level 55, min 44, races 12261800583900083122): 8587 gives it, 3326 takes it
DELETE FROM `quest_template` WHERE `ID`=91547;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91547',2,16,0,91548,1,1.0,0,1.0,246770,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,1,0,'Sin''dorei Tome of Summoning','Bring the Sin''dorei Tome of Summoning to Zevrost in Orgrimmar.','You were wise to take this, $n. More than killing Rimtori, keeping this out of the blood elves'' hands will ensure they are powerless to retaliate against us.\n\nAs for deciphering the tome itself, I have a contact in Orgrimmar who dabbles in such things--a warlock named Zevrost. He can be found in the Cleft of Shadow.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91547;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462961,91547,1,0,1,246770,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91547;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91547,0,0,91538,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91547;
DELETE FROM `quest_classic_level` WHERE `ID`=91547;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91547;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91547,55,44,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91547,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=91547;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91547;
DELETE FROM `creature_questender` WHERE `quest`=91547;
DELETE FROM `gameobject_questender` WHERE `quest`=91547;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (8587,91547,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3326,91547,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (8587,3326);

-- 91548 Vek'zol (level 55, min 44, races 12261800583900083122): 3326 gives it, 3326 takes it
DELETE FROM `quest_template` WHERE `ID`=91548;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91548',2,4,1,0,6,1.0,0,1.0,246778,0,0,0,0,12261800583900083122,260186,1,260195,1,260196,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,6,0,'Vek''zol','Use the Sin''dorei Tome of Summoning to summon Vek''zol at the Altar of Storms in the Blasted Lands. Bring the Heart of Vek''zol to Zevrost in Orgrimmar.','I do not speak Thalassian, but these diagrams are familiar to me.\n\nKnowing the blood elves'' addiction to mana, I''d say they were trying to summon demons to drain them of their fel magic.\n\nSimply consuming such powerful energy is a waste. We could harness it for a much greater purpose.\n\n<Zevrost bookmarks a page in the tome>\n\nThere is an Altar of Storms in the Blasted Lands. Perform this ritual there to summon the demon Vek''zol. His heart will make a potent reagent. Think of the power we could have!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91548;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462963,91548,1,0,0,246780,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91548;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91548,0,0,91547,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91548;
DELETE FROM `quest_classic_level` WHERE `ID`=91548;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91548;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91548,16500,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91548,55,44,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91548,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=91548;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91548;
DELETE FROM `creature_questender` WHERE `quest`=91548;
DELETE FROM `gameobject_questender` WHERE `quest`=91548;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3326,91548,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3326,91548,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3326,3326);

-- 91568 Long Walks on the Beach (level 51, min 45, races 12261800583900083122): 247473 gives it, 247473 takes it
DELETE FROM `quest_template` WHERE `ID`=91568;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91568',2,16,0,0,5,1.0,0,1.0,246683,36700160,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,5,0,'Long Walks on the Beach','Dig up $1oa Highborne Treasure Fragments with the Treasure Trowel 3000 for Izvi Glidfizz in Valormok.','What the beaches here lack in looks, they make up for in value!\n\nMost of the ruins here have been picked clean, but there''s some serious loot under that sand. Problem is, it''s all scattered, and the naga make a long search a bit impractical. So, what''s a girl to do?\n\nEnter the Treasure Trowel 3000! The all-in-one treasure detecting shovel! A personal invention of mine.\n\nTake this baby down to the eastern shore, and bring back whatever you find. Then, we can split the profits!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91568;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462991,91568,1,0,1,246684,10,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91568;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91568,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91568;
DELETE FROM `quest_classic_level` WHERE `ID`=91568;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91568;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91568,9781,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91568,51,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91568,2,51);
DELETE FROM `creature_queststarter` WHERE `quest`=91568;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91568;
DELETE FROM `creature_questender` WHERE `quest`=91568;
DELETE FROM `gameobject_questender` WHERE `quest`=91568;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91568,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91568,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (247473,247473);

-- 91569 Blue Gold (level 53, min 45, races 12261800583900083122): 247473 gives it, 247473 takes it
DELETE FROM `quest_template` WHERE `ID`=91569;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91569',2,16,0,91685,4,1.0,0,1.0,0,36700168,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,4,0,'Blue Gold','Bring a Mana-Siphoning Wand to Izvi Gildfizz at Valormok.','Listen kid, everyone out here''s scramblin'' for the same thing. Belgrom, the elves, the naga, they all wanna piece ''a that ancient highborne magic.\n\nMe? Couldn''t care less, but I know a seller''s market when I see one.\n\nI''ve seen blood elf arcanists carrying special wands. They''re used to extract magical energy from artifacts the elves find. The arcanists stay at a camp east of the elves'' base camp, along the cliffs. Get me one of those wands and I''ll put you on to the score of a lifetime!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91569;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (462993,91569,1,0,0,246680,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91569;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91569,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91569;
DELETE FROM `quest_classic_level` WHERE `ID`=91569;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91569;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91569,8394,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91569,53,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91569,2,53);
DELETE FROM `creature_queststarter` WHERE `quest`=91569;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91569;
DELETE FROM `creature_questender` WHERE `quest`=91569;
DELETE FROM `gameobject_questender` WHERE `quest`=91569;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91569,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91569,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (247473,247473);

-- 91685 Ley of the Land (level 54, min 45, races 12261800583900083122): 247473 gives it, 247473 takes it
DELETE FROM `quest_template` WHERE `ID`=91685;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('91685',2,16,1,0,6,1.0,0,1.0,247238,36700160,0,0,0,12261800583900083122,260172,1,260178,1,260179,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,76,6,0,'Ley of the Land','Use the Mana-Siphoning Wand on the Leyline Rift in Lake Mennar and bring the Tear of Mennar to Izvi Gildfizz.','When we first got here, I did some surveying for any untapped resources. Y''know, typical prospector stuff.\n\nI didn''t see nothin'' special ''til I searched Lake Mennar, to the south. There, I saw a huge rift floating above the water''s surface. I couldn''t get close, but I think it was an open leyline.\n\nIf I''m right, we can use this wand to siphon magic straight from the source! Bottle that up, sell it to the highest bidder, and bam! I''m rich!\n\nIf you go and siphon that rift for me, I''ll cut you in.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91685;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (463174,91685,1,0,1,246938,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91685;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (91685,0,0,91569,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91685;
DELETE FROM `quest_classic_level` WHERE `ID`=91685;
DELETE FROM `quest_template_classic_level` WHERE `ID`=91685;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91685,16500,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91685,54,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91685,2,54);
DELETE FROM `creature_queststarter` WHERE `quest`=91685;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91685;
DELETE FROM `creature_questender` WHERE `quest`=91685;
DELETE FROM `gameobject_questender` WHERE `quest`=91685;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91685,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (247473,91685,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (247473,247473);

-- 81919 Brought to Heel (level 54, min 45, races 18446744073709551615): 7506 gives it, 7506 takes it
DELETE FROM `quest_template` WHERE `ID`=81919;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('81919',2,4,1,0,6,1.0,0,1.0,220216,35651584,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,219345,1,0,0,0,0,0,0,0,0,0,0,'Brought to Heel','Bring the fel lifeblood of Calefactus the Unleashed to Bloodmage Lynnore in the Blasted Lands','I have fashioned a tool from the chain links you found. You might call it a "lasso" of sorts.\n \nThe energy within this chain is best suited for binding demons, but seeing as Calefactus may be from beyond the dark portal, I suspect it will work on him as well.\n\nIf you take him down bring me a sample of his fel lifeblood. Such an anomalous being warrants further study.\n\nCalefactus'' current location among these wastes is unknown, but I trust you''ll track him down, $c.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=81919;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (448994,81919,1,0,0,220213,1,0,1,NULL,71139),(448999,81919,1,1,1,220216,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=81919;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (81919,0,0,81917,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=81919;
DELETE FROM `quest_classic_level` WHERE `ID`=81919;
DELETE FROM `quest_template_classic_level` WHERE `ID`=81919;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (81919,16500,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (81919,54,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (81919,2,54);
DELETE FROM `creature_queststarter` WHERE `quest`=81919;
DELETE FROM `gameobject_queststarter` WHERE `quest`=81919;
DELETE FROM `creature_questender` WHERE `quest`=81919;
DELETE FROM `gameobject_questender` WHERE `quest`=81919;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7506,81919,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7506,81919,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7506,7506);

UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=86812;
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID` IN (86812,86814,91500,91531,91538,91547,91548,91568,91685,81919);
UPDATE `quest_template_addon` SET `NextQuestID`=88813 WHERE `ID` IN (88809,88812);
