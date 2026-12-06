-- Hillsbrad Foothills (WoW Forever): Hillsbrad's Hoard 98059 and Brewer's Trade 98071 (apennismightier's quest audit, 2026-11-29).
-- The quest items cast spells that need a spell focus, and our world had none, so the item could never be used:
--   Sealed Company Request 279386 -> Instructions 1306693: RequiresSpellFocus 2319 "Hillsbrad Town Hall Table", kill credit 270424.
--   Case of Fallrook Varietal 279390 -> 1306695: RequiresSpellFocus 2320, kill credit 270426 (2026_11_20_61 put the quest in and
--   limited the case to the Dun Garok fireplace by a condition, but the focus check comes first and failed).
-- Live (Wowhead Forever quest 98059 comments, 2026-11-11 to 11-24): the request goes on the lectern/table "directly in front of where
-- the magistrate usually stands" in Hillsbrad's town hall, Magistrate Burnside 2335 ("/way 29.70 41.63"; "The magistrate does not
-- need to be present"). Quest 98071 comments (2026-10-05 to 11-14): the case is used "at the very bottom where there's a table and a
-- bunch of chairs in front of the fireplace".
-- The focus objects are invisible (display 299), as our other placed foci (8380002, 8380091). Hillsbrad: on Burnside's own spawn
-- (20015987, -488.4 117.2 60.5), radius 10, which covers the lectern and the table beside it. Dun Garok: on the fireplace's Dwarven Fire (30020400, -1292.5 -1219.1 23.29), radius 15 (the
-- radius 2026_11_20_61 already used). INFERRED: the radii; the live focus objects are not in any data we have.
-- The spells also summon objects 670345/670347 (the placed request and case); we have no template for them, so nothing shows, the
-- credit still comes. Safe to run again.

DELETE FROM `gameobject_template` WHERE `entry` IN (8380092,8380093);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`Data0`,`Data1`) VALUES
(8380092,8,299,'Hillsbrad Town Hall Table (spell focus)',2319,10),
(8380093,8,299,'Dun Garok fireplace (spell focus)',2320,15);

DELETE FROM `gameobject` WHERE `guid` IN (838009200,838009300);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,
    `spawntimesecs`,`animprogress`,`state`) VALUES
(838009200,8380092,0,'0',-488.417,117.206,60.5016,0,0,0,0,1,300,255,1),   -- on Magistrate Burnside's spawn 20015987
(838009300,8380093,0,'0',-1292.52,-1219.14,23.2883,0,0,0,0,1,300,255,1);  -- on the Dun Garok Dwarven Fire 30020400
