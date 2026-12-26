-- Shieldsworn (1328544): when the paladin has the talent, Holy Strike ranks use Shield Slam's visual (42) instead of
-- Heroic Strike's (39). The client also picks the visual from SpellXSpellVisual when it predicts the local cast animation, so the
-- conditional row is needed besides the server-side visual. PlayerCondition 9901001 checks TraitNodeEntry 137873 (Shieldsworn).
-- spell_x_spell_visual ids 990020-990027, player_condition 9901001, hotfix_data ids 2190100-2190108 (TableHash 666345498 /
-- 3108775943). Safe to run again.
DELETE FROM `spell_x_spell_visual` WHERE `ID` BETWEEN 990020 AND 990027;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(990020,0,42,1,0,2,0,0,0,0,0,9901001,678,71619),
(990021,0,42,1,0,2,0,0,0,0,0,9901001,679,71619),
(990022,0,42,1,0,2,0,0,0,0,0,9901001,680,71619),
(990023,0,42,1,0,2,0,0,0,0,0,9901001,1866,71619),
(990024,0,42,1,0,2,0,0,0,0,0,9901001,2495,71619),
(990025,0,42,1,0,2,0,0,0,0,0,9901001,5569,71619),
(990026,0,42,1,0,2,0,0,0,0,0,9901001,10332,71619),
(990027,0,42,1,0,2,0,0,0,0,0,9901001,10333,71619);
DELETE FROM `player_condition` WHERE `ID`=9901001;
INSERT INTO `player_condition` (`ID`,`FailureDescription`,`MinLevel`,`MaxLevel`,`ClassMask`,`SkillLogic`,`LanguageID`,`MinLanguage`,`MaxLanguage`,`MaxFactionID`,`MaxReputation`,`ReputationLogic`,`CurrentPvpFaction`,`PvpMedal`,`PrevQuestLogic`,`CurrQuestLogic`,`CurrentCompletedQuestLogic`,`SpellLogic`,`ItemLogic`,`ItemFlags`,`AuraSpellLogic`,`WorldStateExpressionID`,`WeatherID`,`PartyStatus`,`LifetimeMaxPVPRank`,`AchievementLogic`,`Gender`,`NativeGender`,`AreaLogic`,`LfgLogic`,`CurrencyLogic`,`QuestKillID`,`QuestKillLogic`,`MinExpansionLevel`,`MaxExpansionLevel`,`MinAvgItemLevel`,`MaxAvgItemLevel`,`MinAvgEquippedItemLevel`,`MaxAvgEquippedItemLevel`,`PhaseUseFlags`,`PhaseID`,`PhaseGroupID`,`Flags`,`ChrSpecializationIndex`,`ChrSpecializationRole`,`ModifierTreeID`,`PowerType`,`PowerTypeComp`,`PowerTypeValue`,`MovementFlags`,`WeaponSubclassMask`,`MaxGuildLevel`,`MinGuildLevel`,`MaxExpansionTier`,`MinExpansionTier`,`MinPVPRank`,`MaxPVPRank`,`ContentTuningID`,`CovenantID`,`TraitNodeEntryLogic`,`SkillID1`,`SkillID2`,`SkillID3`,`SkillID4`,`MinSkill1`,`MinSkill2`,`MinSkill3`,`MinSkill4`,`MaxSkill1`,`MaxSkill2`,`MaxSkill3`,`MaxSkill4`,`MinFactionID1`,`MinFactionID2`,`MinFactionID3`,`MinReputation1`,`MinReputation2`,`MinReputation3`,`PrevQuestID1`,`PrevQuestID2`,`PrevQuestID3`,`PrevQuestID4`,`CurrQuestID1`,`CurrQuestID2`,`CurrQuestID3`,`CurrQuestID4`,`CurrentCompletedQuestID1`,`CurrentCompletedQuestID2`,`CurrentCompletedQuestID3`,`CurrentCompletedQuestID4`,`SpellID1`,`SpellID2`,`SpellID3`,`SpellID4`,`ItemID1`,`ItemID2`,`ItemID3`,`ItemID4`,`ItemCount1`,`ItemCount2`,`ItemCount3`,`ItemCount4`,`Explored1`,`Explored2`,`Time1`,`Time2`,`AuraSpellID1`,`AuraSpellID2`,`AuraSpellID3`,`AuraSpellID4`,`AuraStacks1`,`AuraStacks2`,`AuraStacks3`,`AuraStacks4`,`Achievement1`,`Achievement2`,`Achievement3`,`Achievement4`,`AreaID1`,`AreaID2`,`AreaID3`,`AreaID4`,`LfgStatus1`,`LfgStatus2`,`LfgStatus3`,`LfgStatus4`,`LfgCompare1`,`LfgCompare2`,`LfgCompare3`,`LfgCompare4`,`LfgValue1`,`LfgValue2`,`LfgValue3`,`LfgValue4`,`CurrencyID1`,`CurrencyID2`,`CurrencyID3`,`CurrencyID4`,`CurrencyCount1`,`CurrencyCount2`,`CurrencyCount3`,`CurrencyCount4`,`QuestKillMonster1`,`QuestKillMonster2`,`QuestKillMonster3`,`QuestKillMonster4`,`QuestKillMonster5`,`QuestKillMonster6`,`RaceMask1`,`RaceMask2`,`TraitNodeEntryID1`,`TraitNodeEntryID2`,`TraitNodeEntryID3`,`TraitNodeEntryID4`,`TraitNodeEntryMinRank1`,`TraitNodeEntryMinRank2`,`TraitNodeEntryMinRank3`,`TraitNodeEntryMinRank4`,`TraitNodeEntryMaxRank1`,`TraitNodeEntryMaxRank2`,`TraitNodeEntryMaxRank3`,`TraitNodeEntryMaxRank4`,`VerifiedBuild`) VALUES
(9901001,'',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,0,0,0,0,0,-1,-1,0,0,0,0,0,0,0,1,-1,-1,0,-1,0,0,0,0,0,0,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,137873,0,0,0,1,0,0,0,1,0,0,0,71619);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2190100 AND 2190108;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((666345498,990020),(666345498,990021),(666345498,990022),(666345498,990023),(666345498,990024),(666345498,990025),(666345498,990026),(666345498,990027),(3108775943,9901001));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2190100,1397910100,666345498,990020,1,71619),
(2190101,1397910101,666345498,990021,1,71619),
(2190102,1397910102,666345498,990022,1,71619),
(2190103,1397910103,666345498,990023,1,71619),
(2190104,1397910104,666345498,990024,1,71619),
(2190105,1397910105,666345498,990025,1,71619),
(2190106,1397910106,666345498,990026,1,71619),
(2190107,1397910107,666345498,990027,1,71619),
(2190108,1397910108,3108775943,9901001,1,71619);
