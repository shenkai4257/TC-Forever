-- A Moon-Kissed Blade 95036 (lin, Discord bug-report 2026-11-29, row 465): the Forsaken paladin chain went from The Debt 95034 straight
-- to An Underrated Talent 95111, because 95036 was never in our world data (2026_11_07_90 linked 95111 to 95034 around it). The client
-- knows the quest (quest_v2 hotfix of the Forever sniff). Wowhead (WoW Forever, quest=95036, read 2026-11-29): level 25, needs 20,
-- dungeon quest, Horde, not sharable; from Lumina Windsinger in the Sepulcher (259620) to Trevan Rol (248840); "Speak with Trevan Rol in
-- the Sepulcher and bring him the materials he requires": Trevan's Weapon Notes 267454, Whitestone Oak Lumber 6994 (Goblin Woodcarver
-- 641, The Deadmines), Enchanted Silver Ingot 267361 (the table by Arugal, Shadowfang Keep) and Purified Kor Gem 272448 (Seeking the
-- Kor Gem 95042); 100 reputation with Undercity and with the Earthen Ring; series The Debt -> A Moon-Kissed Blade -> An Underrated Talent.
-- It is the Forsaken copy of The Test of Righteousness 1654. Trevan's Weapon Notes come from Trevan's gossip (Wowhead: created by spell
-- 1280553 only, "clicking Trevan's dialogue"); the option is shown while 95036 is taken and the notes are in neither bags nor bank, as
-- the Everlake project built it (GPL-3, menu 920020301, option 138493). Comments: the lumber and the ingot drop only with the notes in
-- the bags, which the item objectives give (QuestRequired loot).
-- INFERRED: the experience column (5, as Seeking the Kor Gem at the same level), the gossip option text, and no request/reward text
-- (Wowhead has none). The ingot's table spawn in Shadowfang Keep follows in its own file once its height is read on dev.
-- Safe to run again.
DELETE FROM `quest_template` WHERE `ID`=95036;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestPackageID`,`ContentTuningID`,`QuestSortID`,`QuestInfoID`,`SuggestedGroupNum`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardBonusMoney`,`RewardDisplaySpell1`,`RewardDisplaySpell2`,`RewardDisplaySpell3`,`RewardSpell`,`RewardHonor`,`RewardKillHonor`,`StartItem`,`RewardArtifactXPDifficulty`,`RewardArtifactXPMultiplier`,`RewardArtifactCategoryID`,`Flags`,`FlagsEx`,`FlagsEx2`,`FlagsEx3`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`POIContinent`,`POIx`,`POIy`,`POIPriority`,`RewardTitle`,`RewardArenaPoints`,`RewardSkillLineID`,`RewardNumSkillUps`,`PortraitGiver`,`PortraitGiverMount`,`PortraitGiverModelSceneID`,`PortraitTurnIn`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`RewardFactionFlags`,`RewardCurrencyID1`,`RewardCurrencyQty1`,`RewardCurrencyID2`,`RewardCurrencyQty2`,`RewardCurrencyID3`,`RewardCurrencyQty3`,`RewardCurrencyID4`,`RewardCurrencyQty4`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`AreaGroupID`,`TimeAllowed`,`AllowableRaces`,`Expansion`,`ManagedWorldStateID`,`QuestSessionBonus`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`PortraitGiverText`,`PortraitGiverName`,`PortraitTurnInText`,`PortraitTurnInName`,`QuestCompletionLog`,`ResetByScheduler`,`VerifiedBuild`,`RewardFavor`) VALUES
(95036,2,0,0,-141,81,0,95111,5,1.0e0,0,1.0e0,0,0,0,0,0,0,0,0,0,1.0e0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0.0e0,0.0e0,0,0,0,0,0,0,0,0,0,68,0,10000,7,1135,0,10000,7,0,0,0,7,0,0,0,7,0,0,0,7,0,0,0,0,0,0,0,0,0,890,878,0,0,16,0,0,0,'A Moon-Kissed Blade','Speak with Trevan Rol in the Sepulcher and bring him the materials he requires.','Trevan tells me that the worgen are a major threat to the citizens of Silverpine Forest. Despite their strength and resilience they can be killed, but there is one in particular that just doesn\'t ever seem to stay dead due to unknown magic. That\'s the one that attacked us. He is known as Old Fire-Eye and he is the biggest and meanest of their kind.$B$BTo put him down, we\'ll need a special kind of weapon. Speak with Trevan and he will supply you with a list of what is needed to forge such a weapon.','','','','','','',0,0,0);
DELETE FROM `quest_template_addon` WHERE `ID`=95036;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`SourceSpellID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`BreadcrumbForQuestId`,
    `RewardMailTemplateID`,`RewardMailDelay`,`RequiredSkillID`,`RequiredSkillPoints`,`RequiredMinRepFaction`,`RequiredMaxRepFaction`,`RequiredMinRepValue`,
    `RequiredMaxRepValue`,`ProvidedItemCount`,`SpecialFlags`,`ScriptName`) VALUES
(95036,0,2,0,95034,0,0,0,0,0,0,0,0,0,0,0,0,0,'');
-- An Underrated Talent now follows A Moon-Kissed Blade, and The Debt offers it next.
UPDATE `quest_template_addon` SET `PrevQuestID`=95036 WHERE `ID`=95111 AND `PrevQuestID` IN (0,95034);
UPDATE `quest_template` SET `RewardNextQuest`=95036 WHERE `ID`=95034 AND `RewardNextQuest`=0;

DELETE FROM `quest_classic_level` WHERE `ID`=95036;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95036,25,20,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95036;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95036,2,25);

DELETE FROM `quest_objectives` WHERE `QuestID`=95036;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,
    `ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(9503601,95036,1,0,0,267454,1,0,0,0,0,0,1,'',0),
(9503602,95036,1,1,1,6994,1,0,0,0,0,0,1,'',0),
(9503603,95036,1,2,2,267361,1,0,0,0,0,0,1,'',0),
(9503604,95036,1,3,3,272448,1,0,0,0,0,0,1,'',0);

DELETE FROM `creature_queststarter` WHERE `quest`=95036;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259620,95036,0);
DELETE FROM `creature_questender` WHERE `quest`=95036;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (248840,95036,0);

-- Trevan Rol hands out his notes.
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=248840 AND `MenuID`=920020301;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (248840,920020301,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=920020301;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,
    `ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(920020301,138493,0,0,'<Reach out your hand and take the note from Trevan.>',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=920020301;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,920020301,0,0,0,9,0,95036,0,0,0,0,0,'','Trevan Rol - show the notes option while A Moon-Kissed Blade is taken'),
(15,920020301,0,0,0,2,0,267454,1,1,1,0,0,'','Trevan Rol - ... and Trevan''s Weapon Notes are in neither bags nor bank');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=248840 AND `AIName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=248840 AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(248840,0,0,1,'',62,0,100,0,920020301,0,0,0,0,'',85,1280553,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Trevan Rol - On gossip option 0 selected - Invoker casts Trevan''s Weapon Notes'),
(248840,0,1,0,'',61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Trevan Rol - Linked - Close gossip');

-- Enchanted Silver Ingot 629065 (chest, loot 139485): only with A Moon-Kissed Blade taken.
DELETE FROM `gameobject_loot_template` WHERE `Entry`=139485;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(139485,0,267361,100,1,1,0,1,1,'Enchanted Silver Ingot - A Moon-Kissed Blade 95036');
