-- A few more zhCN BroadcastText rows from wago.tools hotfix data (builds 70862/71037; 71346/71401/70938 had none).
-- wago.tools db2/BroadcastText for 1.60.1.71346 has only 12 rows: the table is sparse and the full 237,974 rows
-- live in the hotfix cache, not the static DB2. Its hotfix browser has only the sparse hotfix entries:
-- build 70862: 34 zhCN, 71037: 63, 71401: 17, 71346: 0, 70938: 0 status-1 BroadcastText rows;
-- 6 of the 1,911 ids missing in zhCN overlap. They are added here.
-- BroadcastText is loaded at startup; restart worldserver. Idempotent: DELETE + INSERT.

DELETE FROM `broadcast_text_locale` WHERE `locale`='zhCN' AND `ID` IN (305021,310771,329302,329312,329336,329343);
INSERT INTO `broadcast_text_locale` (`ID`,`locale`,`Text_lang`,`Text1_lang`,`VerifiedBuild`) VALUES
(305021,'zhCN','你看起来其貌不扬，但我的直觉告诉我，你说得对。我想我还是在这儿多坐一会儿吧。谢谢你能陪我聊天，陌生人。','你看起来其貌不扬，但我的直觉告诉我，你说得对。我想我还是在这儿多坐一会儿吧。谢谢你能陪我聊天，陌生人。',71346),
(310771,'zhCN','让你们见识见识什么叫真正的恐怖！',NULL,71346),
(329302,'zhCN','他们居住在铁炉堡山中固若金汤的要塞里，鲜少踏出丹莫罗冰雪覆盖的群山。',NULL,71346),
(329312,'zhCN','在年幼的安度因·乌瑞恩国王治下，暴风城人民依旧坚定地支持大联盟。',NULL,71346),
(329336,'zhCN','这些游牧部族散居各地，唯有对四处劫掠的半人马这等共同宿敌的仇恨，将他们凝聚在一起。',NULL,71346),
(329343,'zhCN','原本在南海诸岛的丛林中居住的巨魔，一向以他们的残忍及信奉黑暗的宗教而闻名。',NULL,71346);
