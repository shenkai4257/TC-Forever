-- WoW Forever client 1.60.1.71309 (Battle.net update seen 5 December 2026 01:42 UTC, all regions, buildConfig 666c7832). The game data
-- tracker shows only table rows that changed (hotfixes of 25 Nov - 4 Dec baked into the client files), no new tables the server loads.
-- Realm 70 stays on gamebuild 70707. A 71309 client sees and joins it when bnetserver.conf and worldserver.conf have 71309 in
-- Realm.AlsoAcceptBuilds (the repack's start script writes it from repack\client-builds.txt); this row lets bnetserver and worldserver
-- accept that client. 71309 clients get the 70790 numbering (Classic.Build70790.FirstBuild = 70790 covers every later build) until a
-- 71309 change is known.
-- No auth key is known for 71309: keep Network.SkipBuildAuthKeyCheck = 1 in worldserver.conf.
-- Every older build stays accepted. bnetserver and worldserver read build_info only at startup: restart both once after this update.
-- Safe to run again.
DELETE FROM `build_info` WHERE `build`=71309;
INSERT INTO `build_info` (`build`,`majorVersion`,`minorVersion`,`bugfixVersion`,`hotfixVersion`) VALUES
(71309,1,60,1,NULL);
