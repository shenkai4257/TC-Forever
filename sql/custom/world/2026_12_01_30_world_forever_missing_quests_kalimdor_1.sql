-- Forever quests live players do that our world lacks entirely: Kalimdor and other areas, batch 1 (17 quests).
-- Azshara: 98096 Sisters In Duty, 88821 Making Contact, 88917 Slithering Looters, 89470 Ill Tidings, 86752 Report to Rageroar.
-- Felwood: 86611/86612 Stag Lord's Bauble. Desolace: 93465 Notes on Draenethyst. Winterspring: 84137 Mechanical Romance,
-- 84138 Frosty Favors, 84212 Bookin' it Back. Mount Hyjal: 96978 Violent Venison, 96999 Wrap Return, 93584 Cult Closure.
-- Paladin (Ashenvale/Stormwind): 78089 Advice From Stormwind, 78090 A Second Opinion, 78093 Return to Delgren, the three missing
-- links of the Althalaxx Orb chain whose other steps (78088, 78091, 78092) dev has; paladin only like those.
-- Each one's giver, turn-in, kill targets and item sources are already spawned on dev (dev dump of 29 Nov plus later kits).
-- Sources: Efficient Games (https://efficient.games) EG Link Forever data, CC BY 4.0: quest records (text, flags, races, levels,
-- objectives, rewards), progress and reward lines, givers and turn-ins players met. QuestieDB Forever data (GPL-3.0): previous
-- quests, exclusive pairs, object and NPC givers and turn-ins where EG Link has none. Changed: written as our rows.
-- Reward and progress lines are in only where players recorded them; the rest show none until a later text pass.
-- Safe to run again: every row is replaced by key.


-- 93465 Notes on Draenethyst (level 40, min 30, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=93465;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93465,2,405,0,0,5,1.0,0,1.0,0,8,18446744073709551615,'Notes on Draenethyst','Take Gimashi''s notes on Draenethyst, and bring them back to Azore Aldamort.','I suppose it would be more accurate to say I know someone who knows a thing or two about draenethyst.

You see, the warlocks of the Burning Blade have been studying it. It is a substance from beyond the dark portal, so it follows that those involved with darker arts might wish to harness it to their own ends. We cannot allow this, obviously.

The specific warlock you seek is named Gimashi. She can be found atop her tower, which is in a ravine to the southeast. Her notes will have the answers you seek.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93465;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(466637,93465,1,0,0,258774,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93465;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (93465,0,0,93464,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93465;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (93465,5000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93465;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93465,40,30,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93465;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93465,2,40);
DELETE FROM `quest_request_items` WHERE `ID`=93465;
DELETE FROM `quest_offer_reward` WHERE `ID`=93465;
DELETE FROM `creature_queststarter` WHERE `quest`=93465;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93465;
DELETE FROM `creature_questender` WHERE `quest`=93465;
DELETE FROM `gameobject_questender` WHERE `quest`=93465;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11863,93465,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (11863,93465,0);

-- 98096 Sisters In Duty (level 47, min 45, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=98096;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98096,2,16,0,0,1,1.0,0,1.0,0,36700168,18446744073709551615,69,1,0,'Sisters In Duty','Seek out Commander Truesong at Talrendis Point in Azshara for information about Keldara Sunblade''s whereabouts.','I joined the Sentinels following my elder sister, Keldara. She''s stationed out at Talrendis Point in Azshara. I sadly have not seen her for some time.

If you are able, would you be willing to make sure she''s okay? She hasn''t responded to my last letter... I fear the worst.

She reports to Commander Truesong. I would start there and follow the chain of command--I wouldn''t want you to get into trouble on my behalf!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98096;
DELETE FROM `quest_template_addon` WHERE `ID`=98096;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (98096,0,0,98067,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98096;
DELETE FROM `quest_classic_level` WHERE `ID`=98096;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98096,47,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98096;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98096,2,47);
DELETE FROM `quest_request_items` WHERE `ID`=98096;
DELETE FROM `quest_offer_reward` WHERE `ID`=98096;
DELETE FROM `creature_queststarter` WHERE `quest`=98096;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98096;
DELETE FROM `creature_questender` WHERE `quest`=98096;
DELETE FROM `gameobject_questender` WHERE `quest`=98096;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (8396,98096,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,98096,0);

-- 88821 Making Contact (level 51, min 47, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=88821;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (88821,2,16,0,88917,1,1.0,0,1.0,0,36700168,6130900294268439629,'Making Contact','Find the Kaldorei woman last seen on the Shattered Strand.','While scouting along the cliffs of the Shattered Strand, one of our sentinels noticed a kaldorei woman on the beach.

Clearly, she is not with our expedition, and she did not have the makings of a fighter. I wonder then, what she could be doing in such a hostile place as this.

If you can, try to make contact with her. I would like to know her purpose for being here, and if our interests are perhaps aligned.

She was last seen on the eastern coast, along the north side of the Bay of Storms.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=88821;
DELETE FROM `quest_template_addon` WHERE `ID`=88821;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (88821,0,0,88807,0);
DELETE FROM `quest_classic_money` WHERE `ID`=88821;
DELETE FROM `quest_classic_level` WHERE `ID`=88821;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (88821,51,47,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=88821;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (88821,2,51);
DELETE FROM `quest_request_items` WHERE `ID`=88821;
DELETE FROM `quest_offer_reward` WHERE `ID`=88821;
DELETE FROM `creature_queststarter` WHERE `quest`=88821;
DELETE FROM `gameobject_queststarter` WHERE `quest`=88821;
DELETE FROM `creature_questender` WHERE `quest`=88821;
DELETE FROM `gameobject_questender` WHERE `quest`=88821;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,88821,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239831,88821,0);

-- 88917 Slithering Looters (level 52, min 47, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=88917;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (88917,2,16,0,88884,5,1.0,0,1.0,0,36700168,6130900294268439629,238345,1,'Slithering Looters','Find the Staff of Archmage Selwyn among the Ruins of Eldarath, and bring it to Saria Fairmoon in Azshara.','I came here in search of highborne artifacts. You could call me an archaeologist of sorts.

The ruins of Eldarath to the west hold many of them, although the naga are looting the ruins as we speak.

A naga called Lady Sesspira leads the pillaging; no doubt keeping the best finds for herself. 

If my research is correct, I believe she may be in possession of the staff of Archmage Selwyn, a fallen highborne mage.

I need your help to get that staff, $r. Scholars like me are ill-suited for combat.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=88917;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(459261,88917,1,0,1,238347,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=88917;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (88917,0,0,88821,0);
DELETE FROM `quest_classic_money` WHERE `ID`=88917;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (88917,10200,0);
DELETE FROM `quest_classic_level` WHERE `ID`=88917;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (88917,52,47,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=88917;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (88917,2,52);
DELETE FROM `quest_request_items` WHERE `ID`=88917;
DELETE FROM `quest_offer_reward` WHERE `ID`=88917;
DELETE FROM `creature_queststarter` WHERE `quest`=88917;
DELETE FROM `gameobject_queststarter` WHERE `quest`=88917;
DELETE FROM `creature_questender` WHERE `quest`=88917;
DELETE FROM `gameobject_questender` WHERE `quest`=88917;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (239831,88917,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239831,88917,0);

-- 86752 Report to Rageroar (level 53, min 47, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=86752;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (86752,2,16,0,86791,1,1.0,0,1.0,0,36700168,18446744073709551615,576,5,0,'Report to Rageroar','Speak with Gatekeeper Rageroar at Ursolan.','There is much more to be done in our fight against the satyr, $n.

If you wish be of further help, speak with Gatekeeper Rageroar at the camps of Ursolan to the north. He will know where to use your abilities best. You should find Ursolan to the north of here.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=86752;
DELETE FROM `quest_template_addon` WHERE `ID`=86752;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (86752,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=86752;
DELETE FROM `quest_classic_level` WHERE `ID`=86752;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86752,53,47,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=86752;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86752,2,53);
DELETE FROM `quest_request_items` WHERE `ID`=86752;
DELETE FROM `quest_offer_reward` WHERE `ID`=86752;
DELETE FROM `creature_queststarter` WHERE `quest`=86752;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86752;
DELETE FROM `creature_questender` WHERE `quest`=86752;
DELETE FROM `gameobject_questender` WHERE `quest`=86752;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (235903,86752,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (236573,86752,0);

-- 86611 Stag Lord's Bauble (level 55, min 48, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=86611;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (86611,2,361,0,0,3,1.0,0,1.0,277973,36700160,6130900294268439629,'Stag Lord''s Bauble','Take the Stag Lord''s Bauble to someone in Talonbranch Glade who may know about it.','<The pool of fetid slime has eroded the statue of the stag. It is unclear how it arrived here at the bottom of the lake.

A single crystal stone set in a medallion around its neck bears an unwholesome green gleam. It is worth taking to someone who might know the history of this monument.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=86611;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475841,86611,1,0,0,277973,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=86611;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (86611,0,0,0,86611);
DELETE FROM `quest_classic_money` WHERE `ID`=86611;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (86611,4000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=86611;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86611,55,48,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=86611;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86611,2,55);
DELETE FROM `quest_request_items` WHERE `ID`=86611;
DELETE FROM `quest_offer_reward` WHERE `ID`=86611;
DELETE FROM `creature_queststarter` WHERE `quest`=86611;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86611;
DELETE FROM `creature_questender` WHERE `quest`=86611;
DELETE FROM `gameobject_questender` WHERE `quest`=86611;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (661778,86611,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (9465,86611,0);

-- 86612 Stag Lord's Bauble (level 55, min 48, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=86612;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (86612,2,361,0,0,3,1.0,0,1.0,277973,36700160,12261800583900083122,'Stag Lord''s Bauble','Take the Stag Lord''s Bauble to someone in Bloodvenom Post who may know about it.','<The pool of fetid slime has eroded the statue of the stag. It is unclear how it arrived here at the bottom of the lake.

A single crystal stone set in a medallion around its neck bears an unwholesome green gleam. It is worth taking to someone who might know the history of this monument.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=86612;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475842,86612,1,0,0,277973,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=86612;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (86612,0,0,0,86611);
DELETE FROM `quest_classic_money` WHERE `ID`=86612;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (86612,4000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=86612;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (86612,55,48,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=86612;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (86612,2,55);
DELETE FROM `quest_request_items` WHERE `ID`=86612;
DELETE FROM `quest_offer_reward` WHERE `ID`=86612;
DELETE FROM `creature_queststarter` WHERE `quest`=86612;
DELETE FROM `gameobject_queststarter` WHERE `quest`=86612;
DELETE FROM `creature_questender` WHERE `quest`=86612;
DELETE FROM `gameobject_questender` WHERE `quest`=86612;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (661778,86612,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (9996,86612,0);

-- 89470 Ill Tidings (level 55, min 47, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=89470;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (89470,2,16,0,0,3,1.0,0,1.0,239609,36700160,6130900294268439629,69,5,0,'Ill Tidings','Bring Saria''s Knapsack back to Commander Truesong at Talrendis Point.','<With Saria''s true intentions revealed, and a bag of powerful artifacts in hand, perhaps now would be a good time give Commander Truesong her report.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=89470;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(460645,89470,1,0,0,239609,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=89470;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (89470,0,0,89053,0);
DELETE FROM `quest_classic_money` WHERE `ID`=89470;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (89470,8500,0);
DELETE FROM `quest_classic_level` WHERE `ID`=89470;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (89470,55,47,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=89470;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (89470,2,55);
DELETE FROM `quest_request_items` WHERE `ID`=89470;
DELETE FROM `quest_offer_reward` WHERE `ID`=89470;
DELETE FROM `creature_queststarter` WHERE `quest`=89470;
DELETE FROM `gameobject_queststarter` WHERE `quest`=89470;
DELETE FROM `creature_questender` WHERE `quest`=89470;
DELETE FROM `gameobject_questender` WHERE `quest`=89470;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (527828,89470,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (239822,89470,0);

-- 96978 Violent Venison (level 57, min 54, live build 71091)
DELETE FROM `quest_template` WHERE `ID`=96978;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96978,2,616,0,0,1,1.0,0,1.0,0,36700168,18446744073709551615,'Violent Venison','Speak to the Wild God, Kala''th.','Ever since those nasty Blackthorne druids came to power many of the less powerful gods here on Hyjal have... well to be blunt they''ve attempted to upend the natural order of things.

The very worst offender of this is Kala''th.

<Jereman rolls her eyes.>

That silly deer seems to fashion herself and her herd as predators. Again.

Don''t get me wrong, it was quite amusing at first, but now it is time we get things back in wing.

Go speak to her to see if you can bring her back to reason, please.','','',71091);
DELETE FROM `quest_objectives` WHERE `QuestID`=96978;
DELETE FROM `quest_template_addon` WHERE `ID`=96978;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (96978,0,0,96931,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96978;
DELETE FROM `quest_classic_level` WHERE `ID`=96978;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96978,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96978;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96978,2,57);
DELETE FROM `quest_request_items` WHERE `ID`=96978;
DELETE FROM `quest_offer_reward` WHERE `ID`=96978;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96978,0,0,0,0,0,0,0,0,'Stay back, wielder of fire and metal! Perhaps you are accustomed to my kind being your prey, but no more!

Jereman is not the only god on this mountain. Take care, mortal, lest you cross a power greater than your own. You meddle in the affairs of gods at your own peril!',71091);
DELETE FROM `creature_queststarter` WHERE `quest`=96978;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96978;
DELETE FROM `creature_questender` WHERE `quest`=96978;
DELETE FROM `gameobject_questender` WHERE `quest`=96978;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96978,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (255693,96978,0);

-- 96999 Wrap Return (level 58, min 54, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=96999;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96999,2,616,0,0,5,1.0,0,1.0,276064,0,12261800583900083122,277215,1,277222,1,'Wrap Return','Take the War Paint Wrap to someone in Sen''jin Village.','Whoever wore dis fought wit'' purpose. An'' Sen''jin be a small village... blood an'' kin run close dere.

Somebody back home be missin'' dis wrap--and da warrior who carried it.

When ya trek to Echo Isles, take dis wrap wit'' ya. Bring it home to Sen''jin. Dey''ll know who it belong to--and dey''ll honor ya for seein'' it returned.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96999;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(474693,96999,1,0,0,276064,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96999;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (96999,0,0,96998,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96999;
DELETE FROM `quest_classic_level` WHERE `ID`=96999;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96999,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96999;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96999,2,58);
DELETE FROM `quest_request_items` WHERE `ID`=96999;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96999,0,0,0,0,'Life by da sea? Shore be nice.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96999;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96999,0,0,0,0,0,0,0,0,'Dis... dis be his. My big brudda, Qujo. So many seasons gone by, an'' da cloth still hold his mark. Da spirits be kind to leave somethin'' behind.

My brudda walked da old paths wit'' pride. He hunted so others could sleep.

Ya bring him home when ya bring dis back. Dat matter. More den gold, more den words.

Sen''jin gonna honor both ya names ''round the fire tonight.',71091);
DELETE FROM `creature_queststarter` WHERE `quest`=96999;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96999;
DELETE FROM `creature_questender` WHERE `quest`=96999;
DELETE FROM `gameobject_questender` WHERE `quest`=96999;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,96999,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3187,96999,0);

-- 93584 Cult Closure (level 60, min 56, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=93584;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93584,2,616,0,0,5,1.0,0,1.0,0,36700168,18446744073709551615,'Cult Closure','Kill $1oa Blackthorne Adepts and $2oa Wild-branded Cultists.','The lands surrounding the Well of Eternity are overrun with followers of the Wild King. Many once stood beside us, bound by the same oaths, but their devotion has curdled into reckless zeal. They actively hinder our efforts to tend Nordrassil and protect the Well.

I will not pretend this is easy, nor that my hands will be clean. Still, we cannot allow them to harm our land or strike our flank when the greater incursion begins.

Thin their ranks swiftly, and may Elune forgive what necessity demands.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93584;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(470403,93584,0,0,0,249551,10,0,1,NULL,71139),
(472977,93584,0,1,1,264570,10,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93584;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (93584,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93584;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (93584,24300,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93584;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93584,60,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93584;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93584,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=93584;
DELETE FROM `quest_offer_reward` WHERE `ID`=93584;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93584,0,0,0,0,0,0,0,0,'What a mess. Druids having to fight other druids... I never thought it would come to this.

Hopefully we can get this all sorted out soon.',71091);
DELETE FROM `creature_queststarter` WHERE `quest`=93584;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93584;
DELETE FROM `creature_questender` WHERE `quest`=93584;
DELETE FROM `gameobject_questender` WHERE `quest`=93584;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,93584,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,93584,0);

-- 84137 Mechanical Romance (level 60, min 55, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84137;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84137,2,2317,0,84138,4,1.0,0,1.0,226856,36176384,18446744073709551615,'Mechanical Romance','Find a use for the Guided Buoyancy Accelerant','You wonder why this mech was crashed here, and what this liquid is for. Maybe you can use it to reach the nearby islands and oil rig that seem to be connected to this mysterious organization. Opening the vial, a mildly intoxicating fruity aroma greets your nose.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84137;
DELETE FROM `quest_template_addon` WHERE `ID`=84137;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (84137,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84137;
DELETE FROM `quest_classic_level` WHERE `ID`=84137;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84137,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84137;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84137,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=84137;
DELETE FROM `quest_offer_reward` WHERE `ID`=84137;
DELETE FROM `creature_queststarter` WHERE `quest`=84137;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84137;
DELETE FROM `creature_questender` WHERE `quest`=84137;
DELETE FROM `gameobject_questender` WHERE `quest`=84137;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (456682,84137,0);
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (456685,84137,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (228956,84137,0);

-- 84138 Frosty Favors (level 60, min 55, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84138;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84138,2,2317,0,0,4,1.0,0,1.0,0,35652096,18446744073709551615,'Frosty Favors','Explain the book situation to Doctor Jurgens'' colleague, Nami, in Winterspring.','I''m the chief engineer, founder and lead researcher of the Deepsea Exploration and Liquefaction Technologies Alliance. I''ve nearly finished my latest experiment, and I need your help! I am working on a special device to geolocate resource-rich dimensions.

To complete my construction, I need something back: a book of arcane formulas that I lent to an old colleague of mine, Nami, who continues her work in Winterspring.

Retrieve the book for me and you''ll be included as a published contributor!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84138;
DELETE FROM `quest_template_addon` WHERE `ID`=84138;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (84138,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84138;
DELETE FROM `quest_classic_level` WHERE `ID`=84138;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84138,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84138;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84138,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=84138;
DELETE FROM `quest_offer_reward` WHERE `ID`=84138;
DELETE FROM `creature_queststarter` WHERE `quest`=84138;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84138;
DELETE FROM `creature_questender` WHERE `quest`=84138;
DELETE FROM `gameobject_questender` WHERE `quest`=84138;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (228956,84138,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (228216,84138,0);

-- 84212 Bookin' it Back (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84212;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84212,2,618,0,0,5,1.0,0,1.0,227285,35652096,18446744073709551615,'Bookin'' it Back','Return to the D.E.L.T.A lab with the book Jurgens was looking for.','Nami hands over Jurgens'' book. With it safely stowed, you begin the long journey back to the other side of the world.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84212;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(452322,84212,1,0,0,227285,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84212;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (84212,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84212;
DELETE FROM `quest_classic_level` WHERE `ID`=84212;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84212,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84212;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84212,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=84212;
DELETE FROM `quest_offer_reward` WHERE `ID`=84212;
DELETE FROM `creature_queststarter` WHERE `quest`=84212;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84212;
DELETE FROM `creature_questender` WHERE `quest`=84212;
DELETE FROM `gameobject_questender` WHERE `quest`=84212;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (228216,84212,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (228956,84212,0);

-- 78089 Advice From Stormwind (level 30, min 22, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=78089;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (78089,2,-141,0,78090,4,1.0,0,1.0,209748,33554432,6130900294268439629,'Advice From Stormwind','Bring the Althalaxx Orb to Katherine the Pure in Stormwind.','There''s a powerful darkness about this orb. Its nature is clearly demonic, but past that it is beyond my ability to discern its purpose.

Take the orb to the one known as Katherine the Pure in the Stormwind Cathedral. Consult with her for advice on the orb.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=78089;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(443902,78089,1,0,0,209748,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=78089;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (78089,0,2,78088,0);
DELETE FROM `quest_classic_money` WHERE `ID`=78089;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (78089,2100,0);
DELETE FROM `quest_classic_level` WHERE `ID`=78089;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (78089,30,22,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=78089;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (78089,2,30);
DELETE FROM `quest_request_items` WHERE `ID`=78089;
DELETE FROM `quest_offer_reward` WHERE `ID`=78089;
DELETE FROM `creature_queststarter` WHERE `quest`=78089;
DELETE FROM `gameobject_queststarter` WHERE `quest`=78089;
DELETE FROM `creature_questender` WHERE `quest`=78089;
DELETE FROM `gameobject_questender` WHERE `quest`=78089;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3663,78089,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (5492,78089,0);

-- 78090 A Second Opinion (level 30, min 22, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=78090;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (78090,2,-141,0,0,0,1.0,0,1.0,209748,33554432,6130900294268439629,'A Second Opinion','Find the warlock sanctum within Stormwind and seek advice on the orb.','I''m not sure what to make of this orb, $n. I think we will need the help of... a specialist.

We are aware of a warlock sect operating out of Stormwind. Officially we reject the presence of warlocks in the city. Unofficially, their knowledge can be of use when dealing with demonic forces.

Find a representative of these warlocks, and seek their opinion on the orb.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=78090;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(443903,78090,1,0,0,209748,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=78090;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (78090,0,2,78089,0);
DELETE FROM `quest_classic_money` WHERE `ID`=78090;
DELETE FROM `quest_classic_level` WHERE `ID`=78090;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (78090,30,22,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=78090;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (78090,2,30);
DELETE FROM `quest_request_items` WHERE `ID`=78090;
DELETE FROM `quest_offer_reward` WHERE `ID`=78090;
DELETE FROM `creature_queststarter` WHERE `quest`=78090;
DELETE FROM `gameobject_queststarter` WHERE `quest`=78090;
DELETE FROM `creature_questender` WHERE `quest`=78090;
DELETE FROM `gameobject_questender` WHERE `quest`=78090;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (5492,78090,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (5495,78090,0);

-- 78093 Return to Delgren (level 30, min 22, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=78093;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (78093,2,-141,0,0,6,1.5,0,1.0,209800,33554432,6130900294268439629,277205,1,'Return to Delgren','Return the Orb Shards to Delgren.','<The shattered remains of the orb lay at your feet. Delgren will want to see you have succeeded.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=78093;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(443908,78093,1,0,0,209800,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=78093;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`) VALUES (78093,0,2,78092,0);
DELETE FROM `quest_classic_money` WHERE `ID`=78093;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (78093,2500,0);
DELETE FROM `quest_classic_level` WHERE `ID`=78093;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (78093,30,22,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=78093;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (78093,2,30);
DELETE FROM `quest_request_items` WHERE `ID`=78093;
DELETE FROM `quest_offer_reward` WHERE `ID`=78093;
DELETE FROM `creature_queststarter` WHERE `quest`=78093;
DELETE FROM `gameobject_queststarter` WHERE `quest`=78093;
DELETE FROM `creature_questender` WHERE `quest`=78093;
DELETE FROM `gameobject_questender` WHERE `quest`=78093;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (409315,78093,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3663,78093,0);

-- Quest givers and turn-ins show the quest marker
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3187,3663,5492,5495,8396,9465,9996,11863,228216,228956,235903,236573,239822,239831,244511,254915,255693,267158);
