-- Riverglades (WoW Forever), BUGS-ALL row 470 (apennismightier: "7 quests with no way to get credit"): two quests where the credit
-- is beating the quest's NPC, and one fix to Stick 'Em.
--
-- 94727 Digging for Answers ("Convince a Twilight's Hammer miner in Sunnyglade to divulge their secrets", objective: Clubtoe 260931).
--   Live, from EG Link (CC BY 4.0, github.com/JIVESCORP/eg-link-output-wowf, 70959 and 71037 npcs.json / texts.enUS.json): Clubtoe
--   opens a gossip window "No talk! Must dig! Twilight say Clubtoe dig. Clubtoe dig." (broadcast text 310226) with the option
--   "What are you digging for?" (GossipOptionID 138939). Wowhead Forever comments (2026-11-08 to 11-17): "you talk to him and he
--   turns hostile", "you need to talk to him and then kill", and he is the quest's turn-in and gives the next four quests.
--   Ours had no gossip, so nothing started the fight. He now fights the player who asks him and gives in at 15 % health: the
--   credit goes to everyone he fought, he turns friendly again and walks home (the live hotfix of 2026-11-25 ended the PvP flag
--   of this fight, so he fights as a monster, not as a Horde unit).
-- 95321 Tazzik's Dues ("Confront Tazzik in Steamwheedle Port", objective: Tazzik 260857). Live (EG Link): gossip window
--   "Nothin' like a good view of the port so you can call first dibs on shipments." (309710), option "Where is Friz's money?"
--   (138740). Wowhead Forever (2026-11-14): "The quest doesn't progress after defeating Tazzik". He is the turn-in and gives
--   Consolation Prize 95472 next, so he gives in the same way as Clubtoe.
--   INFERRED: the 15 % mark and the walk home; nobody wrote down what they say when they give in, so they say nothing.
-- 95955 Stick 'Em (2026_11_29_12): Wowhead Forever (2026-11-09 to 11-28): the same crocolisk counts again only "after you are out
--   of combat with that target" ("the impalement debuff drops off when they reset"). The credit event is now not repeatable, and
--   a crocolisk's events come back when it resets.
-- Gossip menus, texts and smart rows use ids 920047001 (Clubtoe) and 920047002 (Tazzik). Safe to run again.

DELETE FROM `npc_text` WHERE `ID` IN (920047001,920047002);
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,
    `BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,
    `BroadcastTextID7`,`VerifiedBuild`) VALUES
(920047001,1,0,0,0,0,0,0,0,310226,0,0,0,0,0,0,0,0),
(920047002,1,0,0,0,0,0,0,0,309710,0,0,0,0,0,0,0,0);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (920047001,920047002);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (920047001,920047001,0),(920047002,920047002,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (920047001,920047002);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,
    `ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(920047001,138939,0,0,'What are you digging for?',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0),
(920047002,138740,0,0,'Where is Friz''s money?',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,0);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (260931,260857);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (260931,920047001,0),(260857,920047002,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (260931,260857);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (260931,260857) AND `ScriptName`='';

-- the option shows only while the quest is in the log and not yet done
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (920047001,920047002);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,920047001,0,0,0,9,0,94727,0,0,0,0,0,'','Clubtoe - "What are you digging for?" only while Digging for Answers is taken and not complete'),
(15,920047002,0,0,0,9,0,95321,0,0,0,0,0,'','Tazzik - "Where is Friz''s money?" only while Tazzik''s Dues is taken and not complete');

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (260931,260857) AND `source_type`=0 AND `id` BETWEEN 0 AND 7;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260931,0,0,1,'',62,0,100,0,920047001,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Clubtoe - On gossip option What are you digging for? - Close gossip'),
(260931,0,1,2,'',61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - Linked - Turn hostile'),
(260931,0,2,3,'',61,0,100,0,0,0,0,0,0,'',42,0,15,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - Linked - Cannot drop under 15 % health'),
(260931,0,3,0,'',61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Clubtoe - Linked - Attack the player who asked'),
(260931,0,4,5,'',2,0,100,1,0,15,0,0,0,'',33,260931,0,0,0,0,0,0,'',24,0,0,0,0,'',0,0,0,0,'Clubtoe - At 15 % health - Quest credit Twilight miner convinced (Digging for Answers 94727) to everyone he fought'),
(260931,0,5,6,'',61,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - Linked - Friendly again (template faction)'),
(260931,0,6,0,'',61,0,100,0,0,0,0,0,0,'',24,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - Linked - Stop fighting and go home'),
(260931,0,7,0,'',7,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - On evade (player ran or died) - Friendly again (template faction)'),
(260857,0,0,1,'',62,0,100,0,920047002,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Tazzik - On gossip option Where is Friz''s money? - Close gossip'),
(260857,0,1,2,'',61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - Linked - Turn hostile'),
(260857,0,2,3,'',61,0,100,0,0,0,0,0,0,'',42,0,15,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - Linked - Cannot drop under 15 % health'),
(260857,0,3,0,'',61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Tazzik - Linked - Attack the player who asked'),
(260857,0,4,5,'',2,0,100,1,0,15,0,0,0,'',33,260857,0,0,0,0,0,0,'',24,0,0,0,0,'',0,0,0,0,'Tazzik - At 15 % health - Quest credit Tazzik confronted (Tazzik''s Dues 95321) to everyone he fought'),
(260857,0,5,6,'',61,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - Linked - Friendly again (template faction)'),
(260857,0,6,0,'',61,0,100,0,0,0,0,0,0,'',24,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - Linked - Stop fighting and go home'),
(260857,0,7,0,'',7,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - On evade (player ran or died) - Friendly again (template faction)');

-- 95955: one credit per crocolisk until it resets
UPDATE `smart_scripts` SET `event_flags`=`event_flags`|1 WHERE `entryorguid`=259046 AND `source_type`=0 AND `id`=0;
