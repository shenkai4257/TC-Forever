-- Legacy of Valor (84124): the Altar of Reverence (410158) calls the Revered Champion (208841), who yields and offers the
-- quest. Script: src/server/scripts/Custom/Classic/world/classic_legacy_of_valor.cpp (INFERRED parts named there).
UPDATE `gameobject_template` SET `ScriptName` = 'classic_go_altar_of_reverence' WHERE `entry` = 410158 AND `ScriptName` = '';
UPDATE `creature_template` SET `ScriptName` = 'classic_npc_revered_champion' WHERE `entry` = 208841 AND `ScriptName` = '';

-- level 60: Icy Veins' addon records of live (zone 46, level 60); Wowhead Forever says 57-60
INSERT INTO `creature_classic_level` (`entry`, `level_min`, `level_max`)
SELECT 208841, 60, 60 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_classic_level` WHERE `entry` = 208841);

-- warriors only (Wowhead Forever: Class Warrior; QuestieDB: requiredClasses WARRIOR); the realm had no addon row
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`)
SELECT 84124, 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84124);
