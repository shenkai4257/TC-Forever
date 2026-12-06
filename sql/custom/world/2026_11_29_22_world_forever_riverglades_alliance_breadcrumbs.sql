-- WoW Forever: the Alliance breadcrumbs to the Riverglades (bug report: "missing, or their object gives nothing").
-- Sources: Wowhead Forever (Riverglades zone guide, quest and object pages, read 2026-11-29) and
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
-- Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, objects. Changed: converted.
-- 1) Lost Shipping Crate 93443 (Stranglethorn): its crate 658116 stands at 38,3 but started nothing. Now it starts the quest.
-- 2) Lost Shipping Crate 94841 (Desolace): it was offered by Friz Frazzlespark 255897, who only takes it in. Its crate 656789
--    (same model as the other crates) at Nijel's Point, 64.7,10.4 to 64.7,10.5, was missing. It is added and starts the quest.
--    The two Alliance crates stay one shared quest (exclusive group 93443), as Wowhead's comments describe.
-- Safe to run again: every row is replaced by key. Guids 48160000-48160009.

-- 1) 93443: Stranglethorn crate
DELETE FROM `gameobject_queststarter` WHERE `quest`=93443;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (658116,93443,0);

-- 2) 94841: Desolace crate
DELETE FROM `gameobject_template` WHERE `entry`=656789;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`)
VALUES (656789,2,285,'Lost Shipping Crate','','','',0.75,0,0,0,0,'','',NULL,71037);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 48160000 AND 48160009;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`)
VALUES (48160000,656789,1,0,0,'0',0,0,0,-1,138.8,1324.5,193.6,0,0,0,0,1,300,255,1,'',NULL,0);
DELETE FROM `creature_queststarter` WHERE `id`=255897 AND `quest`=94841;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94841;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (656789,94841,0);

-- 3) Deliver the Second Shipment 94929 was missing. Quest record, story and objective: EG Link (above). Giver Watcher Biggs 5476,
--    turn-in Demar Brant 257558, progress and reward lines: Wowhead Forever and Icy Veins WoW Forever (both agree). It comes after
--    Driftwood 1398, alongside Deliver the First Shipment 1425 (two separate Wowhead player reports; Icy Veins shows no chain).

-- 94929 Deliver the Second Shipment (level 38, min 36, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=94929;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94929,2,8,0,0,1,1.0,0,1.0,0,266891,0,0,0,0,6130900294268439629,2826,1,0,'Deliver the Second Shipment','Bring the Shipment to Demar Brant at Farholde Keep in the Riverglades.','I know I said that was it, but I promise, I wouldn''t ask this if it weren''t important. It''s a shipment of utmost urgency.

An old acquaintance resides in a keep within the Riverglades. To get there, travel northeast through the bogs avoiding the deadly creatures within. Along the northeastern hillside sits an old path. Travel its road all the way through the hills and when you hit the fork in the road stay north, then east. You should see Farholde along the eastern shore.

I thank you for your aid.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=94929;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (469343,94929,1,0,1,266891,1,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=94929;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (94929,0,0,1398,1);
DELETE FROM `quest_classic_money` WHERE `ID`=94929;
DELETE FROM `quest_classic_level` WHERE `ID`=94929;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94929,38,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94929;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94929,2,38);
DELETE FROM `quest_offer_reward` WHERE `ID`=94929;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (94929,0,0,0,0,0,0,0,0,'This is from Biggs? I thought he was dead. Now I recognize that scent. You came from the swamp, didn''t you?

This shipment came not a moment too soon. With our ties to the Alliance cut off, these are the only provisions we can rely on.

I''d ask you to send my regards, though I imagine the journey here was enough to warrant at least a full week''s rest and a belly full of meat. Please feel free to stay. You are safe within our walls.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=94929;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (94929,0,0,0,0,'Yes? What... what is that musky smell? It''s horrendous.',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=94929;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94929;
DELETE FROM `creature_questender` WHERE `quest`=94929;
DELETE FROM `gameobject_questender` WHERE `quest`=94929;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (5476,94929,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257558,94929,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (5476,257558);

