-- WoW Forever: Forever quests players do on the live realm (build 1.60.1.71139) that our world did not have (Eastern Kingdoms
-- and Mount Hyjal, batch 2; earlier batches 2026_11_22_80/83/91, 2026_11_25_40, 2026_11_29_90,
-- 2026_12_01_70). Full live record: title, story, objective line, levels, races, flags, objectives with
-- their live ids, rewards, start item, the giver's progress and reward lines, and the quest item drops they need.
-- Quest records and lines: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS, npcs.
-- Changed: picked and converted to our tables.
-- Who starts and ends each quest, quest chains, story/progress/reward lines EG Link lacks, and quest item drop chances:
-- Icy Veins WoW Forever database (db.icy-veins.com/wow-forever) and Wowhead Forever quest and item pages.
-- Every giver and turn-in here is on both the Wowhead Forever quest page and the Icy Veins page (read 2026-12-01).
-- Only quests whose giver, turn-in and every objective target exist and are spawned in our world are here.
-- Previous-quest locks only where the Icy Veins quest chain and a second source agree. Safe to run again: every row is replaced by key.

-- Kal'tinzan (265788, gives and takes 95769) had faction 7 (neutral to everyone). Wowhead Forever shows him friendly to the Horde
-- and hostile to the Alliance, like Zet'gan (244511) beside him, whose faction 29 we use.
UPDATE `creature_template` SET `faction`=29 WHERE `entry`=265788;

-- Sergeant Danneth (266508, end of 96798) stands among the Shadowsworn Adepts in Serpent's Coil. With 1575 (2026_12_01_71) he counts
-- as a player-side unit, so the Adepts attacked him and he would not talk. 12 is the same Stormwind faction, friendly to the
-- Alliance as on live, without the player side, so the Adepts leave him alone.
UPDATE `creature_template` SET `faction`=12 WHERE `entry`=266508;

DELETE FROM `creature_loot_template` WHERE `Entry`=5709 AND `ItemType`=0 AND `Item`=272026;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (5709,0,272026,13,1,1,0,1,1,'quest 96088');
DELETE FROM `creature_loot_template` WHERE `Entry`=247234 AND `ItemType`=0 AND `Item`=272027;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (247234,0,272027,21,1,1,0,1,1,'quest 96088');
DELETE FROM `creature_loot_template` WHERE `Entry`=261809 AND `ItemType`=0 AND `Item`=272028;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (261809,0,272028,31,1,1,0,1,1,'quest 96088');

-- 91877 Demon Hunter's Hunter (level 55, min 55, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=91877;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91877,2,16,0,0,1,1.0,0,1.0,0,0,36700160,0,0,0,18446744073709551615,'Demon Hunter''s Hunter','Find Maerion Thaelemaches somewhere on Mount Hyjal.','Not many demon hunters remain on Azeroth now, but a few of us continue to hunt the most dangerous or hidden threats.

A colleague of mine, Maerion Thaelemaches, headed to Hyjal to investigate rumors of demons there. While there are many demons in the dangerous Darkwhisper Gorge, there is suspicion that the demons that assaulted the mountain during the last war might not be completely defeated.

This bears investigation.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91877;
DELETE FROM `quest_template_addon` WHERE `ID`=91877;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91877,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91877;
DELETE FROM `quest_classic_level` WHERE `ID`=91877;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91877,55,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91877;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91877,2,55);
DELETE FROM `quest_offer_reward` WHERE `ID`=91877;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91877,0,0,0,0,0,0,0,0,'Loramus is quite correct. Though Archimonde was destroyed, some of his troops survived. After the war, the Alliance and the Horde had too many other problems to deal with. Nobody bothered to check and realize that these creatures of malice were slithering back out of the shadows.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=91877;
DELETE FROM `creature_queststarter` WHERE `quest`=91877;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91877;
DELETE FROM `creature_questender` WHERE `quest`=91877;
DELETE FROM `gameobject_questender` WHERE `quest`=91877;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7783,91877,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,91877,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7783,267097);

-- 91881 The Western Post (level 57, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=91881;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91881,2,616,0,0,1,1.0,0,1.0,0,0,36700168,0,0,0,6130900294268439629,'The Western Post','Meet Sefira Everbright at the outpost.','With the warlocks under control, I''d say this area''s well in wing.

<The crow nods sagely, looking pleased.>

Though our work here is done, there are other areas that could use your help and as an underwing of mine I would like you to go see what all the fuss is about.

Follow the path northwest up the road to the old tern outpost. An old friend awaits!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91881;
DELETE FROM `quest_template_addon` WHERE `ID`=91881;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91881,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91881;
DELETE FROM `quest_classic_level` WHERE `ID`=91881;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91881,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91881;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91881,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=91881;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91881,0,0,0,0,0,0,0,0,'I am surprised to see that someone made it through the dangers of the mountain to reach Elderwild.

We haven''t seen an outsider in... I don''t know how long. You are welcome to shelter in the safety of our walls.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=91881;
DELETE FROM `creature_queststarter` WHERE `quest`=91881;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91881;
DELETE FROM `creature_questender` WHERE `quest`=91881;
DELETE FROM `gameobject_questender` WHERE `quest`=91881;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,91881,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,91881,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244517,257753);

-- 95218 More of the Same (level 56, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=95218;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95218,2,616,0,0,1,1.0,0,1.0,0,0,8,0,0,0,6130900294268439629,72,4,0,'More of the Same','Speak with Sefira Everbright.','The Light has forsaken me. A purpose served, and now everything... gone...

It''s just a matter of time until the light turns to darkness.

I fought against the demons and scourge forces with a ferocity I did not know the Light could produce... and yet, I sit here, talking to you, feeling... well, I can''t quite put it into words. Some reclaim their purpose after loss, yet I struggle... After all, I am only who I am.

Now, unless the commander has one last call to action, I await what comes next.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95218;
DELETE FROM `quest_template_addon` WHERE `ID`=95218;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95218,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95218;
DELETE FROM `quest_classic_level` WHERE `ID`=95218;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95218,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95218;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95218,2,56);
DELETE FROM `quest_offer_reward` WHERE `ID`=95218;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (95218,0,0,0,0,0,0,0,0,'Oh, Daythor...

This is the part of endless battles you won''t often hear about--the torment suffered by those that participated in these events, particularly those who have witnessed horrifying things and remain for their minds to wander... and wonder...

He''s been this way for so long. Perhaps there is something we can do to help put his mind at ease, even if just for a moment.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=95218;
DELETE FROM `creature_queststarter` WHERE `quest`=95218;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95218;
DELETE FROM `creature_questender` WHERE `quest`=95218;
DELETE FROM `gameobject_questender` WHERE `quest`=95218;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (264521,95218,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,95218,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244517,264521);

-- 95769 Threading a Solution (level 57, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=95769;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95769,2,616,0,0,3,1.0,0,1.0,0,0,3145736,0,0,0,12261800583900083122,274721,1,254124,1,'Threading a Solution','Bring $1oa Bolts of Runecloth to Mez''dan in Elderwild on Mount Hyjal.','Every day be a challenge when you living rough like we do! Takes a toll on your tools, your clothes, your whole life. Good thing it can''t take our spirit!

We be really hurting from our clothes and blankets wearing out. You do some tailoring, right? So maybe you can bring me some Bolts of Runecloth and I can fix a few holes?','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95769;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473438,95769,1,0,0,14048,6,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95769;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95769,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95769;
DELETE FROM `quest_classic_level` WHERE `ID`=95769;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95769,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95769;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95769,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=95769;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (95769,0,0,0,0,0,0,0,0,'Dis be great! You really good at da trim. Now I gonna patch up everything dat needs patching!

It''s gonna be wonderful to have clean blankets and fresh clothes again!',71139);
DELETE FROM `quest_request_items` WHERE `ID`=95769;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (95769,0,0,0,0,'Any luck with dat Runecloth?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=95769;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95769;
DELETE FROM `creature_questender` WHERE `quest`=95769;
DELETE FROM `gameobject_questender` WHERE `quest`=95769;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265788,95769,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265788,95769,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (265788);

-- 96077 Belle's Ring (level 58, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96077;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96077,2,616,0,0,5,1.0,0,1.0,0,273799,36700160,0,0,0,6130900294268439629,273800,1,273799,1,'Belle''s Ring','Deliver the ring to Michelle Belle at the Lion''s Pride Inn in Elwynn Forest.','Yes, Thomas Belle.

<Daythor''s demeanor changes suddenly, appearing as though to recall a fond memory of this individual.>

Thomas was one of the first to fall as the scourge laid siege to our outpost. I hadn''t heard of his passing until the battle was over. Tragic... He was such a promising young man.

I suppose it would be right for us to deliver this to his beloved Michelle. If memory serves me right, he spoke often of Goldshire.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96077;
DELETE FROM `quest_template_addon` WHERE `ID`=96077;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96077,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=96077;
DELETE FROM `quest_classic_level` WHERE `ID`=96077;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96077,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96077;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96077,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96077;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96077,0,0,0,0,0,0,0,0,'Oh, my... All this time without word... I had assumed the worst, but I didn''t want to believe it could be true.

Poor Thomas, my love...

I appreciate you finding me after all this time. It must have been quite a journey to bring this to me.

Because of you, I have found closure. Thomas would have wanted this ring to remain with those who continue to fight for us, and our future. Keep it, and remember him for me.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96077;
DELETE FROM `creature_queststarter` WHERE `quest`=96077;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96077;
DELETE FROM `creature_questender` WHERE `quest`=96077;
DELETE FROM `gameobject_questender` WHERE `quest`=96077;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (264521,96077,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (2329,96077,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (2329,264521);

-- 96833 Venom Maws (level 56, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96833;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96833,2,616,0,0,1,1.0,0,1.0,0,0,8,0,0,0,18446744073709551615,'Venom Maws','Pass on the warning of the aggressive chimaera known as Ghansurok to others on the mountain.','Gh... Ghan. Sur... Okk... Ghansurok. That''s the fel chimaera''s name. I thought I could manage out here... ugh... alone. No chance. Picked me clean into the air.

Stuck my dagger through its closest eye I could find, and I fell farther than the tree tops.

I wasn''t the only one who bit off more than I could chew this time. Haha--agh... I shouldn''t make myself laugh, this hurts bad enough.

Broken bones we could mend, but... the venom... is too vile.

Pass on a warning. I beg you!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96833;
DELETE FROM `quest_template_addon` WHERE `ID`=96833;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96833,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96833;
DELETE FROM `quest_classic_level` WHERE `ID`=96833;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96833,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96833;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96833,2,56);
DELETE FROM `quest_offer_reward` WHERE `ID`=96833;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96833,0,0,0,0,0,0,0,0,'I knew the chimaera were becoming more vicious with the change of every season out here, but bothering to try and carry off a full-grown human is the boldest they''ve been yet. The sap is lucky to have the orc you spoke of around to show him mercy.

You say the venom was terribly corrosive, too? If the chimaera has been feeding on the fel-tainted beasts of the mountain, that would explain the bite of its maw being so vile.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96833;
DELETE FROM `creature_queststarter` WHERE `quest`=96833;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96833;
DELETE FROM `creature_questender` WHERE `quest`=96833;
DELETE FROM `gameobject_questender` WHERE `quest`=96833;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (266803,96833,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,96833,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (256222,266803);

-- 96999 Wrap Return (level 58, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96999;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96999,2,616,0,0,5,1.0,0,1.0,0,276064,0,0,0,0,12261800583900083122,277215,1,277222,1,'Wrap Return','Take the War Paint Wrap to someone in Sen''jin Village.','Whoever wore dis fought wit'' purpose. An'' Sen''jin be a small village... blood an'' kin run close dere.

Somebody back home be missin'' dis wrap--and da warrior who carried it.

When ya trek to Echo Isles, take dis wrap wit'' ya. Bring it home to Sen''jin. Dey''ll know who it belong to--and dey''ll honor ya for seein'' it returned.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96999;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474693,96999,1,0,0,276064,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96999;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96999,0,0,96998,1);
DELETE FROM `quest_classic_money` WHERE `ID`=96999;
DELETE FROM `quest_classic_level` WHERE `ID`=96999;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96999,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96999;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96999,2,58);
DELETE FROM `quest_offer_reward` WHERE `ID`=96999;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96999,0,0,0,0,0,0,0,0,'Dis... dis be his. My big brudda, Qujo. So many seasons gone by, an'' da cloth still hold his mark. Da spirits be kind to leave somethin'' behind.

My brudda walked da old paths wit'' pride. He hunted so others could sleep.

Ya bring him home when ya bring dis back. Dat matter. More den gold, more den words.

Sen''jin gonna honor both ya names ''round the fire tonight.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96999;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96999,0,0,0,0,'Life by da sea? Shore be nice.',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96999;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96999;
DELETE FROM `creature_questender` WHERE `quest`=96999;
DELETE FROM `gameobject_questender` WHERE `quest`=96999;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,96999,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3187,96999,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3187,244511);

-- 96088 In Demand - Titan Relics (level 60, min 60, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96088;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96088,2,35,0,0,0,1.0,0,1.0,0,0,3145736,2097152,0,0,18446744073709551615,271994,1,'In Demand - Titan Relics','Acquire Ysera''s Tear from the Shade of Eranikus in the Sunken Temple, a Mark of Xavius from Varrox Bleakhoof in Blackmaw Hold, and Freya''s Sigil from Nanaya in the Shaper''s Terrace, and bring them to Pix Xizzix in Booty Bay.','Some researchers from Dalaran are looking for relics from the Titans and their followers, as well as their enemies in the Burning Legion. The relics are located in some tricky spots I can''t reach. Recover them for me and I''ll reward you generously.

Retrieve Ysera''s Tear from the Shade of Eranikus in the Temple of Atal''Hakkar, a Mark of Xavius from Varrox Bleakhoof in Blackmaw Hold, and Freya''s Sigil from Nanaya in the Shaper''s Terrace.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96088;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472150,96088,1,0,1,272026,1,0,1,NULL,71139),(472151,96088,1,1,4,272027,1,0,1,NULL,71139),(472152,96088,1,2,5,272028,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96088;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96088,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96088;
DELETE FROM `quest_classic_level` WHERE `ID`=96088;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96088,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96088;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96088,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=96088;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96088,0,0,0,0,0,0,0,0,'Well done. My buyers will pay well for these. Enjoy the spoils!',71139);
DELETE FROM `quest_request_items` WHERE `ID`=96088;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96088,0,0,0,0,'You fetch me those relics yet?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96088;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96088;
DELETE FROM `creature_questender` WHERE `quest`=96088;
DELETE FROM `gameobject_questender` WHERE `quest`=96088;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (227853,96088,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (227853,96088,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (227853);

-- Russian text (ruRU) for these quests, from Wowhead WoW Forever's Russian quest pages (www.wowhead.com/forever/ru/quest=ID):
-- 91877 and 91881 as read for 2026_11_30_53 (left out there because our world lacked them), the rest read 2026-12-01.
-- Line breaks become $B, as in 2026_11_30_53.
DELETE FROM `quest_template_locale` WHERE `ID`=91877 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(91877,'ruRU','Охотник охотника на демонов','Найдите Маэриона Телемахеса на горе Хиджал.','На Азероте осталось мало охотников на демонов, но несколько продолжают охотиться за самыми опасными или скрытными врагами.$B$BМой коллега Маэрион Телемахес направился на гору Хиджал, чтобы проверить слухи о демонах. Хотя теснина Зловещего Шепота кишит демонами, он подозревал, что армия демонов-захватчиков погибла не полностью в предыдущей войне.$B$BЗдесь нужно провести расследование.','','','','','','',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=91877 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (91877,'ruRU','Лорамус, по сути, прав. Хотя мы уничтожили Архимонда, кое-кто из его войска выжил. После войны у Альянса и Орды хватало своих проблем. Никто не потрудился проверить, не выползают ли злобные твари снова из теней. А ведь так оно и произошло.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91881 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(91881,'ruRU','Западный пост','Встретьтесь с Сефирой Эвербрайт на заставе.','Чернокнижники больше не проблема, так что можно сказать, эти места у меня под крылом.$B$B<Ворона глубокомысленно кивает – похоже, она довольна.>$B$BЗдесь мы закончили, но есть и другие места, где пригодилась бы твоя помощь. Ты теперь мой прихвостень, так что хочу поручить тебе с этим разобраться.$B$BСтупай по дороге на северо-запад, до старой заставы. Там тебя ждет старый друг!','','','','','','',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=91881 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (91881,'ruRU','Надо же, кто-то сумел выжить на горе и добраться до Стародревья!$B$BМы не видели путников уже... Неведомо сколько. Добро пожаловать за наши крепкие стены.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95218 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(95218,'ruRU','Бесконечная мука','Поговорите с Сефирой Эвербрайт.','Свет покинул меня. Я служил высшей цели, а теперь... Пустота...$B$BРано или поздно любой свет обратится в тьму.$B$BЯ сражался против демонов и Плети с яростью, какой Свет мне прежде никогда не даровал... Но вот я сижу здесь, говорю с тобой, чувствую... Нет, не выразить словами. Некоторые после утраты находят себя заново, но я ищу и не нахожу... Я же не могу стать никем другим.$B$BЕсли командир не отдаст последнего приказа к бою, я просто буду ждать очередного нового дня.','','','','','','',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=95218 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (95218,'ruRU','Ох, Дейтор...$B$BОб этой стороне бесконечных битв говорят мало. Участники сражений страдают и после – особенно если видели кошмарные сцены и с тех пор без конца прокручивают воспоминания в голове... Не находя выхода.$B$BОн так давно мучается. Может, мы сумеем как-то унять его метания, пусть даже ненадолго.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95769 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(95769,'ruRU','Спасительная нить','Принесите 6 |4рулон:рулона:рулонов; рунной ткани в Стародревье на горе Хиджал.','В наших суровых условиях каждый день превращается в борьбу! Страдают инструменты, одежда... Да вся жизнь – сплошное страдание.$B$BНам очень не хватает целой одежды и одеял. Ты же умеешь шить? Тогда принеси несколько рулонов рунной ткани, и я залатаю дыры.','','','','','','',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96077 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96077,'ruRU','Кольцо Белля','Отнесите кольцо Мишель Белль в таверну "Гордость льва" в Элвиннском лесу.$B$BПрилагается предмет:','Да, Томас Белль.$B$B<Выражение лица Дейтора внезапно меняется, словно его посетило теплое воспоминание.>$B$BТомас пал одним из первых, когда Плеть осадила нашу заставу. Я узнал о его гибели уже после битвы. Жаль его... Он подавал такие надежды.$B$BЯ думаю, правильнее всего будет вернуть кольцо его возлюбленной Мишель. Если мне не изменяет память, он часто упоминал Златоземье.','','','','','','',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=96077 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (96077,'ruRU','Боги... До сих пор ни одной весточки... Я предполагала самое худшее, хотя и не хотела верить.$B$BСпасибо, что нашел меня через столько лет. Долгий, наверное, тебе пришлось проделать путь.$B$BБлагодаря тебе я могу спокойно его оплакать. Томас отдал бы кольцо тем, кто продолжает сражаться за нас и наше будущее. Возьми его и помяни Томаса ради меня.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96833 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96833,'ruRU','Ядовитая пасть','Предупредите тех, кто находится на горе, об агрессивной химере по имени Гансурок.','Ган... Су... Рок... Гансурок. Так зовут эту химеру Скверны. Я думал, что справлюсь... ух... в одиночку. Но не вышло. Она как подбросила меня в воздух!$B$BЯ вонзил кинжал в тот ее глаз, что был ко мне ближе всего, а потом улетел за деревья.$B$BНо в этот раз добыча оказалась не по зубам не только мне. Ха-ха... ох... Не стоит мне смеяться – и без того больно.$B$BСломанные кости можно срастить, но... яд... уж слишком гадкий.$B$BПредупреди остальных, умоляю!','','','','','','',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=96833 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (96833,'ruRU','Мне уже известно, что с каждым сезоном химеры здесь становятся все более свирепыми, но попытка утащить взрослого человека – это самое дерзкое, на что они когда-либо решались. Дуралею повезло, что неподалеку оказался тот твой орк, готовый его пожалеть.$B$BТы говоришь, что яд был ужасно едким? Если химера питалась пораженными Скверной зверями в горах, то это объясняет, почему ее укусы так опасны.',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96999 AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96999,'ruRU','Возвращение свертка','Отнесите сверток с боевым раскрасом кому-нибудь в деревне Сен''джин.','Этот воин знал, за что сражается. Сен''джин – маленькая деревушка... с тесными узами крови и родства.$B$BКто-то на родине помнит эту повязку – и тоскует по ее хозяину.$B$BКогда посетишь острова Эха, захвати с собой этот сверток. Отнеси его домой в Сен''джин. Они поймут, кому он принадлежал – и поблагодарят тебя за возвращение.','','','','','','',71139);
DELETE FROM `quest_request_items_locale` WHERE `ID`=96999 AND `locale`='ruRU';
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES (96999,'ruRU','Жизнь у моря? Мне нравится на берегу.',71139);
DELETE FROM `quest_offer_reward_locale` WHERE `ID`=96999 AND `locale`='ruRU';
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES (96999,'ruRU','Это... это его мешочек. Моего старшего брата Куджо. Столько сезонов сменилось, а ткань еще хранит его цвета. Духи сжалились и оставили о нем напоминание.$B$BМой брат берег старые обычаи с гордостью. Он охотился, чтобы остальные спали мирно.$B$BВместе с этим мешочком ты возвращаешь мне его. Это бесценный дар. Ценнее денег, ценнее слов.$B$BСен''джин почтит у вечернего костра и его имя, и твое.',71139);
