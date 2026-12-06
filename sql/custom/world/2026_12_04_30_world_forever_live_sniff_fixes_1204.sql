-- WoW Forever live realm: fixes from two of Karrz's live captures of 3 December 2026 (client 1.60.1.71139, ruRU):
--    dump_1.60.1.71139_2026-12-03_18-51-41.pkt (Powderfuse Port in the Riverglades, Stormwind) and
--    dump_1.60.1.71139_2026-12-03_20-14-17.pkt (Riverglades, Stormwind, Southshore, Dalaran, Theramore, Razorfen Downs).
-- Only what live showed and our world lacks or has differently. Safe to run again.

-- 1. Creature factions live sends (FactionTemplate in the create packets, all kinds seen standing in the world, none summoned or
--    under escort). Pets, totems and companions are left out (they take their owner's faction). The Kirin Tor of Dalaran (3562 / 3576
--    on live, 2007 / 76 / 35 here) are left out on purpose: 3562 is hostile to the Horde and these captures were made on an Alliance
--    character, so they cannot show what a Horde player meets there (see 2026_10_27_97 for Archmage Celindra).
-- Eastsea Buccaneer / Musketeer / Raider / Bombardier (Riverglades pirates), ours 14
UPDATE `creature_template` SET `faction`=230 WHERE `entry` IN (257901,257910,257915,257916);
-- Twilight Mauler, Klunk, Twilight Firecaller (Riverglades), ours 14
UPDATE `creature_template` SET `faction`=16 WHERE `entry` IN (260968,260973,261497);
-- Farholde Ambusher, Scoutmaster Vargas (Riverglades), ours 16 (hostile)
UPDATE `creature_template` SET `faction`=3660 WHERE `entry` IN (260023,260211);
-- Bloodsnout, Scoutmaster Vargas's Companion, ours 16 (hostile)
UPDATE `creature_template` SET `faction`=11 WHERE `entry` IN (260225);
-- Guard Kahil, Guard Narrisha (Theramore), ours 151
UPDATE `creature_template` SET `faction`=1621 WHERE `entry` IN (5091,5093);
-- Guard Lana (Theramore), ours 151
UPDATE `creature_template` SET `faction`=1622 WHERE `entry` IN (5092);
-- Theramore Guard 261485, ours 150
UPDATE `creature_template` SET `faction`=1077 WHERE `entry` IN (261485);
-- Guard Jameson (Theramore), ours 15
UPDATE `creature_template` SET `faction`=150 WHERE `entry` IN (271167);
-- Elrick (Theramore), ours 12
UPDATE `creature_template` SET `faction`=894 WHERE `entry` IN (221575);
-- Sully McCleary (Theramore), ours 15
UPDATE `creature_template` SET `faction`=1078 WHERE `entry` IN (260146);
-- Brave Moonhorn (Thousand Needles), ours 104
UPDATE `creature_template` SET `faction`=3386 WHERE `entry` IN (10079);
-- Commander Truesong, ours 80
UPDATE `creature_template` SET `faction`=1600 WHERE `entry` IN (239822);
-- Creeg Bothunk, Nizook Boof (Darkspear Raiders, Dustwallow), ours 7
UPDATE `creature_template` SET `faction`=3635 WHERE `entry` IN (263570,275276);
-- Jom-jom (Riverglades), ours 29
UPDATE `creature_template` SET `faction`=3608 WHERE `entry` IN (258048);
-- Abigail Lawson (Stormwind), ours 12
UPDATE `creature_template` SET `faction`=11 WHERE `entry` IN (278088);
-- Krazore (Stormwind), ours 12
UPDATE `creature_template` SET `faction`=55 WHERE `entry` IN (277721);
-- Crimeon (Southshore), ours 16 (hostile)
UPDATE `creature_template` SET `faction`=55 WHERE `entry` IN (273286);
-- Shadowy Assassin (Hillsbrad), ours 108
UPDATE `creature_template` SET `faction`=97 WHERE `entry` IN (2434);
-- Zara (Dalaran), ours 16 (hostile)
UPDATE `creature_template` SET `faction`=190 WHERE `entry` IN (252535);
-- Lilly, Animated Hammer (Dalaran), ours 12 / 16
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (251787,276752);
-- [DNT] Challenge, Invisible Stalker (helpers), ours 16 (hostile)
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (228143,261024);

-- 2. Gossip menus live shows and we had none for (npc_text id is 10000000 + menu, as in 2026_11_30_41):
--    263120 Gray Dawnbright (Powderfuse Port): menu 42932, greeting BroadcastText 312958, no options; flags gossip + quest giver (3), ours 2.
--    255897 Friz Frazzlespark (Powderfuse Port): menu 43579, greeting 316993, one vendor option; flags 131, ours 130.
--    270513 Spellweaver Thaldris (Dalaran transmogrifier): menu 44189, greeting 321055, the Transmogrify option (icon 34). Ours had the
--    gossip and transmogrifier flags but no menu, so talking to him gave an empty window and no way to the transmog screen. Live also
--    shows a second option there (icon 69, turn transmogrification off) that our server has no handler for; it is left out.
--    The options were captured in Russian (gossip_menu_option_locale); the English texts are the usual English wording of those
--    Russian lines (INFERRED until an English look).
DELETE FROM `npc_text` WHERE `ID` IN (10042932,10043579,10044189);
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10042932,1,0,0,0,0,0,0,0,312958,0,0,0,0,0,0,0,71139),
(10043579,1,0,0,0,0,0,0,0,316993,0,0,0,0,0,0,0,71139),
(10044189,1,0,0,0,0,0,0,0,321055,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (42932,43579,44189);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(42932,10042932,71139),
(43579,10043579,71139),
(44189,10044189,71139);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (43579,44189);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(43579,140409,0,1,'I would like to buy from you.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139),
(44189,141522,0,34,'I want to transmogrify my gear.',0,0,0,0,0,61522,0,0,'',0,NULL,NULL,71139);
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (43579,44189) AND `Locale`='ruRU';
INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`Locale`,`OptionText`,`BoxText`) VALUES
(43579,0,'ruRU','Мне бы хотелось купить что-нибудь у вас.',NULL),
(44189,0,'ruRU','Я хочу изменить внешний вид моего снаряжения.',NULL);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (263120,255897,270513);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(263120,42932,71139),
(255897,43579,71139),
(270513,44189,71139);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (263120,255897);

-- 3. Russian quest texts live sends and we had no Russian row for, exactly as sent (line breaks as $B): hand-in texts, progress
--    texts, Dockmaster Whizzbuzz's greeting and the page of Zizplink's recipe. Rows that already exist are left alone.
INSERT IGNORE INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES
(95066,'ruRU','Корнелий отлично показал себя на том посту – с твоей помощью, конечно.$B$BБоюсь, мы не сможем отпраздновать ваш успех: нам нельзя отвлекаться от службы и давать слабину, но... немного подумать о наших достижениях не помешает.',71139),
(95122,'ruRU','Ты не боишься запачкать руки. Мне это нравится.$B$BБлагодаря тебе у нас появился шанс покончить с этими негодяями.',71139),
(95123,'ruRU','<Просвистун удивленно присвистывает>$B$BОго, вот это крупняк! Скорее бы поджечь всю эту красоту и поднять пиратов на воздух!',71139),
(95254,'ruRU','$gОттяпал:Оттяпала; прямо с туши? Впечатляет! Немного маслица и щепотка моих тайных специй, и будет объедение!',71139),
(95261,'ruRU','<Арго рефлекторно прикрывает рот ладонью, учуяв запах.>$B$BУх... отличная работа, $gморячок:морячка;. А теперь <ик!> убери это куда-нибудь, пока меня не стошнило...',71139),
(95294,'ruRU','Какой-какой капитан? Не важно, в любом случае вы оба усвоили один важный урок.$B$BНе надейтесь меня кинуть!',71139),
(95957,'ruRU','<Грей берет напиток и жадно глотает его. Вскоре он начинает кашлять, подавившись таинственной жидкостью.$B$BЧто это такое? Меня тут убить решили, что ли? Ладно, ладно, слушаю. Чего тебе надо?',71139),
(95988,'ruRU','Сойдет. И еще останется для других клиентов. Представляешь, огры от этой бурды в полном восторге.',71139),
(96081,'ruRU','Благодарю, $n. Очень скоро нам это пригодится.',71139),
(96082,'ruRU','Отлично, теперь все в порядке.$B$BНадеюсь, их раны не откроются заново. Или нам не привезут еще раненых...$B$B<Брат Лоули устало потирает виски, но довольно быстро к нему возвращается обычный стоический настрой.>',71139),
(96083,'ruRU','О, тебя прислал брат Лоули? Даже не верится – ему ведь постоянно не хватает помощников. Видимо, ты уже $gсделал:сделала; все, о чем он просил.',71139),
(96773,'ruRU','Ты славно $gпотрудился;потрудилась;. Вот твоя обещанная награда.',71139),
(99192,'ruRU','Прекрасно! $n, благодарим тебя за щедрое пожертвование!',71139);
INSERT IGNORE INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES
(95123,'ruRU','$gДобыл:Добыла; порох?',71139),
(95254,'ruRU','Ну как оно, |3-6($r)?',71139),
(95261,'ruRU','Когда мы его поймаем... хо-хо... тогда-то они перестанут смеяться над Арго!',71139),
(95957,'ruRU','А, это снова ты. Говорю же: не могу я пока вернуться в Фархолд.$B$BНо от еще одной кружечки чего-нибудь крепкого не откажусь.',71139),
(95988,'ruRU','Если на душе грустно, надо все излить. В прямом и в переносном смысле.',71139),
(96081,'ruRU','Ну как, удалось достать ткань, о которой я просил?',71139),
(96082,'ruRU','Как поживают наши воины?',71139),
(96773,'ruRU','Методы и приемы Плети исполнены тайн и остаются загадкой даже для образованных магов Кирин-Тора. Некоторые полагают, что эта магия по своей природе схожа с магией стихий. Возможно, это некая сила, противоположная свету.$B$BКое-кто также придерживается мнения, что магия Плети исходит из мира духов, просачиваясь через небольшие прорехи в завесе между жизнью и смертью. Чем больше неповрежденных артефактов Плети мы сможем собрать для изучения, тем более полного понимания добьемся.',71139),
(99191,'ruRU','В настоящее время Высший орден принимает пожертвования в виде шерстяной ткани.$B$BСделай подношение в размере шестидесяти отрезов – именно столько нам сейчас требуется – и Орден в полной мере оценит твою щедрость.$B$BЕсли у тебя есть шестьдесят отрезов шерстяной ткани и ты $gготов:готова; принести их в дар, я с радостью приму их прямо сейчас.',71139),
(99192,'ruRU','Снабжение наших магов всем необходимым сильно истощило запасы шелка. Остается надеяться только на щедрость горожан и заезжих героев – не желаешь ли совершить пожертвование?$B$BСтоль щедрый дар, как шелк, несомненно, укрепит твое положение в нашем ордене! Если у тебя есть шестьдесят отрезов шелка, я с благодарностью приму их прямо сейчас.',71139);
INSERT IGNORE INTO `quest_greeting_locale` (`ID`,`type`,`locale`,`Greeting`,`VerifiedBuild`) VALUES
(259961,0,'ruRU','Ох, если бы ты только $gзнал:знала;, как тяжело быть управляющим пристанью. Если я расскажу, сколько всяких операций требуется, чтобы перевезти через море хотя бы ящик яблок, у тебя голова закружится!',71139);
INSERT IGNORE INTO `page_text_locale` (`ID`,`locale`,`Text`,`VerifiedBuild`) VALUES
(10706,'ruRU','Средство Звебряц:$B$B1. Пригоршня крабовой слюны$BНе знаю, сколько у тебя поместится в руках, но неси побольше. Все любят напитки с пузырьками. Просто иди к берегу и добудь ее у тамошних крабов.$B$B2. Ведро свежей наживки$BЭто придаст напитку мясистости! Думаю, на местном рыбном рынке этого добра полно. Попробуй купить там.$B$B3. Ложка гоблинского жирорастворителя$BПомогает от жжения. Можно достать у местных инженеров.$B$B4. Несколько капель просроченного яда$BЭто уже так, баловство. Зато будет весело. У городского торговца ядами наверняка завалялась пара бутылок.',71139);

-- 4. English for the same texts where ours were missing or a stand-in ("Well done, $n. Thank you." / "Thank you, $n."). These are
--    INFERRED: translated from live's Russian above, until an English look gives the exact words. Rows with other English text are
--    left alone (the UPDATEs only replace the stand-ins, the INSERTs only add missing rows).
UPDATE `quest_offer_reward` SET `RewardText`='Hacked it right off the carcass? Impressive! A little butter and a pinch of my secret spices, and it''ll be delicious!' WHERE `ID`=95254 AND `RewardText` IN ('Well done, $n. Thank you.','Thank you, $n.');
UPDATE `quest_offer_reward` SET `RewardText`='<Gray takes the drink and gulps it down. Soon he starts coughing, choking on the mysterious liquid.>$B$BWhat is this? Are you trying to kill me? All right, all right, I''m listening. What do you want?' WHERE `ID`=95957 AND `RewardText` IN ('Well done, $n. Thank you.','Thank you, $n.');
UPDATE `quest_offer_reward` SET `RewardText`='That''ll do. And there''ll be plenty left over for the other customers. Can you believe the ogres love this swill?' WHERE `ID`=95988 AND `RewardText` IN ('Well done, $n. Thank you.','Thank you, $n.');
UPDATE `quest_offer_reward` SET `RewardText`='Thank you, $n. We''ll be needing these very soon.' WHERE `ID`=96081 AND `RewardText` IN ('Well done, $n. Thank you.','Thank you, $n.');
UPDATE `quest_offer_reward` SET `RewardText`='Splendid! $n, we thank you for your generous donation!' WHERE `ID`=99192 AND `RewardText` IN ('Well done, $n. Thank you.','Thank you, $n.');
INSERT IGNORE INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES
(95254,0,0,'How''s it going, $r?',71139),
(95957,0,0,'Ah, it''s you again. Like I said, I can''t go back to Farholde yet.$B$BBut I wouldn''t say no to another mug of something strong.',71139),
(95988,0,0,'When you''re feeling down, you have to pour it all out. Literally and figuratively.',71139),
(96081,0,0,'Well, did you manage to get the cloth I asked for?',71139),
(99191,0,1,'The High Order is currently accepting donations of wool cloth.$B$BAn offering of sixty pieces, which is just what we need right now, will be fully appreciated by the Order.$B$BIf you have sixty pieces of wool cloth and are ready to donate them, I will gladly accept them right now.',71139),
(99192,1,1,'Supplying our mages with everything they need has badly drained our stores of silk. We can only rely on the generosity of citizens and visiting heroes. Would you care to make a donation?$B$BA gift as generous as silk will surely strengthen your standing with our order! If you have sixty pieces of silk cloth, I will gratefully accept them right now.',71139);
INSERT IGNORE INTO `quest_greeting` (`ID`,`Type`,`GreetEmoteType`,`GreetEmoteDelay`,`Greeting`,`VerifiedBuild`) VALUES
(259961,0,0,0,'Oh, if only you knew how hard it is to be a dockmaster. If I told you how many steps it takes just to ship a crate of apples across the sea, your head would spin!',71139);
-- page 10706 (live sends it for Zizplink's list in Goes Down Smooth 95988); our world had no such page at all.
INSERT IGNORE INTO `page_text` (`ID`,`Text`,`NextPageID`,`PlayerConditionID`,`Flags`,`VerifiedBuild`) VALUES
(10706,'Zizplink''s Remedy:$B$B1. A handful of Crawler Spittle$BNo idea how much you can carry, but bring plenty. Everybody loves a drink with bubbles. Just head down to the shore and get it from the crabs there.$B$B2. A bucket of Fresh Chum$BThis gives the drink some meat! I reckon the local fish market has loads of it. Try buying some there.$B$B3. A spoonful of Goblin Degreaser$BHelps with the burn. You can get it from the local engineers.$B$B4. A few drops of Expired Poison$BThis one''s just for fun. But it''ll be a blast. The town''s poison vendor surely has a couple of old bottles lying around.',0,0,0,71139);

-- 5. Sentry Olgan (260053, Farholde, Riverglades): live has him standing south of Farholde in two captures (2 and 3
--    December); our world has no creature of that kind. From the captures: level 40, 3962 health, warrior, male, faction 3657, no npc
--    or unit flags, display 147186, main hand 1899, CreatureDifficultyID 343246. The template is a copy of Sentry Nolan 260075 (a male
--    Farholde sentry of ours) with the captured values over it, as 2026_12_02_62 did for three female sentries.
--    INFERRED: English name 'Sentry Olgan' from the Russian 'Часовой Олган'; model size of other displays of client model 7661.
DROP TEMPORARY TABLE IF EXISTS `tmp_snf1204_sentry`;
CREATE TEMPORARY TABLE `tmp_snf1204_sentry` SELECT * FROM `creature_template` WHERE `entry` = 260075;
DELETE FROM `creature_template` WHERE `entry` = 260053;
UPDATE `tmp_snf1204_sentry` SET `entry` = 260053, `name` = 'Sentry Olgan', `faction` = 3657, `npcflag` = 0, `unit_class` = 1, `unit_flags` = 0, `unit_flags2` = 0, `unit_flags3` = 0;
INSERT INTO `creature_template` SELECT * FROM `tmp_snf1204_sentry`;
DROP TEMPORARY TABLE `tmp_snf1204_sentry`;
DROP TEMPORARY TABLE IF EXISTS `tmp_snf1204_sentry_difficulty`;
CREATE TEMPORARY TABLE `tmp_snf1204_sentry_difficulty` SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 260075 AND `DifficultyID` = 0;
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 260053;
UPDATE `tmp_snf1204_sentry_difficulty` SET `Entry` = 260053, `CreatureDifficultyID` = 343246;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_snf1204_sentry_difficulty`;
DROP TEMPORARY TABLE `tmp_snf1204_sentry_difficulty`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 260053;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (260053,0,147186,1,1,71139);
DELETE FROM `creature_equip_template` WHERE `CreatureID` = 260053;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (260053,1,1899,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_classic_level` WHERE `entry` = 260053;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (260053,40,40);
DELETE FROM `creature_template_locale` WHERE `entry` = 260053 AND `locale` = 'ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES (260053,'ruRU','Часовой Олган',NULL,NULL,NULL,71139);

-- 6. Creatures live has standing in the world (seen when they came into view, not summoned) and our world has none of anywhere:
--    Sentry Olgan 260053 x1, Twilight Instigator 260969 x5, Helcular's Remains 2433 x1, Gray Ram 267475 x1, Crimeon 273286 x1, Swift Brown Steed 276891 x1, Swift White Steed 276892 x1, Zara 252535 x1, Animated Hammer 276752 x2, Alfred Copperworth 32631 x1, Emi 32668 x1, Archmage John Nicholas 32737 x1, Kat Sunflower 32738 x1, Conjurer Weinhaus 32741 x1.
--    Positions as first seen; wanderers (Emi, two Twilight Instigators) get live's 10-yard wander, the rest stand. Respawn 300 s.
--    Twilight Instigators were seen walking short paths on live; we have no path for them yet, so they stand (INFERRED).
DELETE FROM `creature` WHERE `guid` BETWEEN 48176000 AND 48176099;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48176000,260053,0,16591,16724,'0',0,0,0,-1,0,1,-9080.061,-5118.346,59.885,1.7560,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176001,260969,0,16591,16731,'0',0,0,0,-1,0,0,-7359.697,-5522.838,75.515,0.4811,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176002,260969,0,16591,17847,'0',0,0,0,-1,0,0,-7339.266,-5492.601,73.054,1.1961,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176003,260969,0,16591,17847,'0',0,0,0,-1,0,0,-7300.473,-5535.573,69.483,0.6238,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176004,260969,0,16591,17847,'0',0,0,0,-1,0,0,-7263.122,-5480.242,64.876,2.6352,300,10,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176005,260969,0,16591,17847,'0',0,0,0,-1,0,0,-7252.371,-5472.904,67.021,3.2647,300,10,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176006,2433,0,267,271,'0',0,0,0,-1,0,0,-733.422,-587.796,22.998,0.5441,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176007,267475,0,1,0,'0',0,0,0,-1,0,0,-5532.765,-1347.783,398.664,1.4431,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176008,273286,0,267,271,'0',0,0,0,-1,0,0,-873.981,-560.225,11.314,2.6784,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176009,276891,0,267,271,'0',0,0,0,-1,0,0,-781.823,-611.991,15.235,2.2515,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176010,276892,0,267,271,'0',0,0,0,-1,0,0,-774.887,-606.126,15.235,2.3038,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176011,252535,0,279,0,'0',0,0,0,-1,0,0,330.714,189.200,90.151,2.4172,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176012,276752,0,279,0,'0',0,0,0,-1,0,0,-4.399,114.801,58.341,2.7036,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176013,276752,0,279,0,'0',0,0,0,-1,0,0,38.334,72.589,58.248,1.5274,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176014,32631,0,279,279,'0',0,0,0,-1,0,1,443.893,354.900,292.511,0.6109,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176015,32668,0,279,0,'0',0,0,0,-1,0,0,234.846,255.156,99.454,2.7489,300,10,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176016,32737,0,279,279,'0',0,0,0,-1,0,0,461.781,348.083,292.425,4.1259,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176017,32738,0,279,279,'0',0,0,0,-1,0,0,431.512,364.383,295.125,2.8364,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176018,32741,0,279,279,'0',0,0,0,-1,0,0,447.530,334.868,295.124,4.4063,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139);
-- live's levels for the kinds above we had no classic level for (existing rows are kept)
INSERT IGNORE INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(260969,39,40),(273286,28,28),(252535,5,5),(276752,50,50),(32631,35,35),(32668,1,1),(32737,55,55),(32738,35,35),(32741,35,35);
-- model sizes for displays we had none for: 147357 Crimeon and 147186 from other displays of their client models (5408, 7661);
-- 148713 Animated Hammer has no other display of its model with a size, so the default (INFERRED).
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(147186,0.306,1.5,0,71139),(147357,0.347,1.5,0,71139),(148713,0.5,1.5,0,71139);
