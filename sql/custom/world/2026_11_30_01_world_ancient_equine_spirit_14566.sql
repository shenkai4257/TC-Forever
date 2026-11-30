-- Ancient Equine Spirit (NPC 14566, Paladin epic mount quest 7643/7644 in Dire Maul West):
-- classic_boss_tendris_warpwood.cpp summons NPC 14566 on Tendris Warpwood's death, and
-- creature_queststarter / creature_questender already reference 14566, but creature_template,
-- creature_template_difficulty, creature_template_model, and creature_template_locale were missing.
-- DisplayID 14585 verified present in 1.60.1 client CreatureDisplayInfo.db2.
-- Safe to run more than once.

REPLACE INTO `creature_template` (
    `entry`, `name`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `scale`,
    `Classification`, `BaseAttackTime`, `RangeAttackTime`, `unit_class`, `type`,
    `AIName`, `RegenHealth`, `flags_extra`, `ScriptName`, `VerifiedBuild`
) VALUES (
    14566, 'Ancient Equine Spirit', 35, 2, 1, 1.38571, 1,
    0, 2000, 2000, 1, 1,
    '', 1, 0, '', 0
);

REPLACE INTO `creature_template_difficulty` (
    `Entry`, `DifficultyID`, `LevelScalingDeltaMin`, `LevelScalingDeltaMax`,
    `ContentTuningID`, `HealthScalingExpansion`, `HealthModifier`, `ManaModifier`,
    `ArmorModifier`, `DamageModifier`, `VerifiedBuild`
) VALUES (
    14566, 0, 0, 0,
    864, 0, 1, 1,
    1, 1, 0
);

REPLACE INTO `creature_template_model` (
    `CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`
) VALUES (
    14566, 0, 14585, 1, 1, 0
);

REPLACE INTO `creature_template_locale` (
    `entry`, `locale`, `Name`, `VerifiedBuild`
) VALUES
    (14566, 'zhCN', '上古圣马之魂', 0),
    (14566, 'zhTW', '上古聖馬之魂', 0);
