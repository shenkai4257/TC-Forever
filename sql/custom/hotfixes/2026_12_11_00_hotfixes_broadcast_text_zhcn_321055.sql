-- BroadcastText 321055 is the transmogrifier greeting ("Greetings, $c. ..."). It had no zhCN row in
-- broadcast_text_locale, so the server built the NPC text in English even on a Chinese client.
-- The Chinese client's own hotfix cache (Cache/ADB/zhCN/DBCache.bin, build 71346) carries the official
-- zhCN text; restore it verbatim.
--
-- Coverage of the hotfixes DB: broadcast_text has 237,974 entries, broadcast_text_locale has 236,212
-- zhCN rows - 1,976 entries have no zhCN row (this is one of them).
-- BroadcastText is loaded as a DB2 store at worldserver startup; restart to apply.
DELETE FROM `broadcast_text_locale` WHERE `ID`=321055 AND `locale`='zhCN';
INSERT INTO `broadcast_text_locale` (`ID`,`locale`,`Text_lang`,`Text1_lang`,`VerifiedBuild`) VALUES
(321055,'zhCN','你好，$c。\r\n\r\n如果你愿意的话，我可以教你如何在自己周围编织魔法，以此来改变你装备的外观。你需要我的服务吗？','你好，$c。\r\n\r\n如果你愿意的话，我可以教你如何在自己周围编织魔法，以此来改变你装备的外观。你需要我的服务吗？',71346);
