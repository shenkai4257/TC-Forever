-- zhCN creature names and titles (creature_template_locale) from the Forever sources.
-- Title source: ForeverDB zhCN 'npcsub' (2,660 titles) + the client's own creature cache (WDB, build 71346),
-- checked against each other and against the existing zhCN titles. Names come from ForeverDB zhCN 'npc',
-- the client addon dictionaries and the WDB. Only fills empty/English fields, so existing Chinese text is kept.
-- 127 rows also had the title stored in Name with Title empty (bad import): both fields are corrected.
-- 17145 mostly unspawned templates have no Chinese name source; 443 of them are spawned (triggers/new mobs)
-- and stay English. Spawned titles are fully covered; only 3 spawned names stay English on purpose
-- (A-Me 01, 7:XT, GONG BOY DND DNR - client designations/dev names).
-- Hand translations (no open source with Chinese text) are marked below.
-- Hand names: 150, 2614, 14242, 205729, 210995, 221471, 221479, 221480, 240654, 246694, 246704, 246708,
--   246736, 246743, 246745, 246747, 246748, 246756, 246792, 246793, 248765, 252379, 253357, 259253, 259256,
--   260386, 262465, 262681, 264770, 265002, 265701, 268731, 268743, 271322, 272045, 272612, 276788.
-- Hand titles: the role/merchant/trainer titles in the list (Alchemist, Banker, Innkeeper, ...); QA/test/staging
--   titles such as 'QA Punching Bag', 'PH MODEL', 'Staging Area', 'TEMP - Test Realm Only' stay English.
-- Idempotent: every UPDATE is guarded, INSERTs are INSERT IGNORE.

-- name/title stored in the wrong columns (Name = title, Title empty)
UPDATE `creature_template_locale` SET `Name`='皮克希·希基克斯',`Title`='安德麦商人' WHERE `entry`=227853 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='安德麦商人';
UPDATE `creature_template_locale` SET `Name`='伯杜恩·崖酿',`Title`='旅店老板' WHERE `entry`=240482 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='旅店老板';
UPDATE `creature_template_locale` SET `Name`='奥塔克·隆戈克',`Title`='旅店老板' WHERE `entry`=244512 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='旅店老板';
UPDATE `creature_template_locale` SET `Name`='林奇·黑箭',`Title`='炼金师' WHERE `entry`=246795 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='炼金师';
UPDATE `creature_template_locale` SET `Name`='南希·歌花',`Title`='初级草药学训练师' WHERE `entry`=247223 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级草药学训练师';
UPDATE `creature_template_locale` SET `Name`='凯尔西·法戈',`Title`='初级采矿训练师' WHERE `entry`=247226 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级采矿训练师';
UPDATE `creature_template_locale` SET `Name`='莱利·派特斯金纳',`Title`='初级剥皮训练师' WHERE `entry`=247227 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级剥皮训练师';
UPDATE `creature_template_locale` SET `Name`='药剂师杜蕾尔',`Title`='炼金师' WHERE `entry`=248196 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='炼金师';
UPDATE `creature_template_locale` SET `Name`='戈尔马克',`Title`='铁匠' WHERE `entry`=248197 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='铁匠';
UPDATE `creature_template_locale` SET `Name`='阿扎贝克',`Title`='厨师' WHERE `entry`=248198 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='厨师';
UPDATE `creature_template_locale` SET `Name`='贝内里斯',`Title`='附魔师' WHERE `entry`=248199 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='附魔师';
UPDATE `creature_template_locale` SET `Name`='菲兹福斯',`Title`='投机工程师' WHERE `entry`=248200 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='投机工程师';
UPDATE `creature_template_locale` SET `Name`='帕瓦妮',`Title`='制皮匠' WHERE `entry`=248201 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='制皮匠';
UPDATE `creature_template_locale` SET `Name`='吉姆贝克',`Title`='裁缝' WHERE `entry`=248202 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='裁缝';
UPDATE `creature_template_locale` SET `Name`='尼姆希',`Title`='见习地貌雕刻师' WHERE `entry`=248464 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='见习地貌雕刻师';
UPDATE `creature_template_locale` SET `Name`='凯莱娜·春语',`Title`='塞纳里奥议会' WHERE `entry`=249235 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='塞纳里奥议会';
UPDATE `creature_template_locale` SET `Name`='泽瑞尔·柔风',`Title`='厨师' WHERE `entry`=251905 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='厨师';
UPDATE `creature_template_locale` SET `Name`='艾迪·三铸',`Title`='铁匠' WHERE `entry`=251913 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='铁匠';
UPDATE `creature_template_locale` SET `Name`='查理·沃尔斯',`Title`='高级裁缝' WHERE `entry`=251972 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='高级裁缝';
UPDATE `creature_template_locale` SET `Name`='安吉莉克·巴特雷',`Title`='急救训练师' WHERE `entry`=251977 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='急救训练师';
UPDATE `creature_template_locale` SET `Name`='瓦妮萨·塞勒斯',`Title`='附魔训练师' WHERE `entry`=251978 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='附魔训练师';
UPDATE `creature_template_locale` SET `Name`='塔琳·闪线',`Title`='裁缝' WHERE `entry`=251991 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='裁缝';
UPDATE `creature_template_locale` SET `Name`='芬恩·晴风',`Title`='渔夫' WHERE `entry`=251992 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='渔夫';
UPDATE `creature_template_locale` SET `Name`='因达里·日缝',`Title`='制皮匠' WHERE `entry`=251993 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='制皮匠';
UPDATE `creature_template_locale` SET `Name`='诺尔文·奥德曼',`Title`='披风' WHERE `entry`=251997 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='披风';
UPDATE `creature_template_locale` SET `Name`='凯瑟琳·李',`Title`='烹饪训练师' WHERE `entry`=252084 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='烹饪训练师';
UPDATE `creature_template_locale` SET `Name`='艾米丽·高风',`Title`='制皮匠' WHERE `entry`=252376 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='制皮匠';
UPDATE `creature_template_locale` SET `Name`='奥塞西亚·暮风',`Title`='裁缝' WHERE `entry`=252380 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='裁缝';
UPDATE `creature_template_locale` SET `Name`='哈拉沃尔·峭风',`Title`='采矿训练师' WHERE `entry`=252388 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='采矿训练师';
UPDATE `creature_template_locale` SET `Name`='安特拉瑞娅·凝云',`Title`='杂货商' WHERE `entry`=252390 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='杂货商';
UPDATE `creature_template_locale` SET `Name`='伊阿里昂·羽落',`Title`='商人' WHERE `entry`=252449 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='商人';
UPDATE `creature_template_locale` SET `Name`='戴安·钢风',`Title`='铁匠' WHERE `entry`=252479 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='铁匠';
UPDATE `creature_template_locale` SET `Name`='伊阿达瑞亚·苦风',`Title`='炼金师' WHERE `entry`=253004 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='炼金师';
UPDATE `creature_template_locale` SET `Name`='戈尔哈克',`Title`='玛格拉姆氏族军需官' WHERE `entry`=253139 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='玛格拉姆氏族军需官';
UPDATE `creature_template_locale` SET `Name`='莫尔卡',`Title`='吉尔吉斯氏族军需官' WHERE `entry`=253140 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='吉尔吉斯氏族军需官';
UPDATE `creature_template_locale` SET `Name`='科里埃拉·平风',`Title`='旅店老板' WHERE `entry`=254089 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='旅店老板';
UPDATE `creature_template_locale` SET `Name`='希瑞尔·夜雨',`Title`='采药人' WHERE `entry`=254345 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='采药人';
UPDATE `creature_template_locale` SET `Name`='贾拉尔',`Title`='制皮' WHERE `entry`=255721 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='制皮';
UPDATE `creature_template_locale` SET `Name`='梅拉诺里',`Title`='裁缝' WHERE `entry`=255724 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='裁缝';
UPDATE `creature_template_locale` SET `Name`='猎人摩尔',`Title`='渔夫' WHERE `entry`=255877 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='渔夫';
UPDATE `creature_template_locale` SET `Name`='格伦格尔',`Title`='矿工' WHERE `entry`=255891 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='矿工';
UPDATE `creature_template_locale` SET `Name`='旅店老板吉兹普林克',`Title`='旅店老板' WHERE `entry`=255894 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='旅店老板';
UPDATE `creature_template_locale` SET `Name`='格里泽克',`Title`='杂货商' WHERE `entry`=255895 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='杂货商';
UPDATE `creature_template_locale` SET `Name`='弗里兹·法拉兹斯帕克',`Title`='各种特产' WHERE `entry`=255897 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='各种特产';
UPDATE `creature_template_locale` SET `Name`='基莎',`Title`='供给官' WHERE `entry`=256384 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='供给官';
UPDATE `creature_template_locale` SET `Name`='塔茉琳·阿尔德里奇',`Title`='供给官' WHERE `entry`=256389 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='供给官';
UPDATE `creature_template_locale` SET `Name`='奥卡玛什',`Title`='科多兽驯养员' WHERE `entry`=256400 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='科多兽驯养员';
UPDATE `creature_template_locale` SET `Name`='雷吉纳德·霍尔姆斯比',`Title`='兽栏管理员' WHERE `entry`=256410 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='兽栏管理员';
UPDATE `creature_template_locale` SET `Name`='戈尔格',`Title`='厨师' WHERE `entry`=256655 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='厨师';
UPDATE `creature_template_locale` SET `Name`='古尔多克',`Title`='中级铁匠' WHERE `entry`=256658 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='中级铁匠';
UPDATE `creature_template_locale` SET `Name`='库尔维克·暗影之蹄',`Title`='未认证的抄写员' WHERE `entry`=256672 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='未认证的抄写员';
UPDATE `creature_template_locale` SET `Name`='旅店老板托卡',`Title`='旅店老板' WHERE `entry`=256675 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='旅店老板';
UPDATE `creature_template_locale` SET `Name`='妮娜·神准',`Title`='炼金师' WHERE `entry`=256729 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='炼金师';
UPDATE `creature_template_locale` SET `Name`='斯通德里·暗锤',`Title`='铁匠' WHERE `entry`=256730 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='铁匠';
UPDATE `creature_template_locale` SET `Name`='凯尔茜·桑登',`Title`='厨师' WHERE `entry`=256731 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='厨师';
UPDATE `creature_template_locale` SET `Name`='阿林希亚',`Title`='附魔师' WHERE `entry`=256732 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='附魔师';
UPDATE `creature_template_locale` SET `Name`='弗里茨·菲兹尔',`Title`='技师' WHERE `entry`=256733 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='技师';
UPDATE `creature_template_locale` SET `Name`='丹尼尔·缝歌',`Title`='制皮匠' WHERE `entry`=256734 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='制皮匠';
UPDATE `creature_template_locale` SET `Name`='米文·影纹',`Title`='裁缝' WHERE `entry`=256735 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='裁缝';
UPDATE `creature_template_locale` SET `Name`='休伊·阳光谷',`Title`='骡马管理员' WHERE `entry`=256736 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='骡马管理员';
UPDATE `creature_template_locale` SET `Name`='黛安·轻步',`Title`='未认证的抄写员' WHERE `entry`=256742 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='未认证的抄写员';
UPDATE `creature_template_locale` SET `Name`='伊什莉·微风低语',`Title`='剥皮师' WHERE `entry`=257003 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='剥皮师';
UPDATE `creature_template_locale` SET `Name`='伊莎·明风',`Title`='附魔师' WHERE `entry`=257004 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='附魔师';
UPDATE `creature_template_locale` SET `Name`='瓦莉娜·迅风',`Title`='炼金师' WHERE `entry`=257005 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='炼金师';
UPDATE `creature_template_locale` SET `Name`='妮雅拉·明火',`Title`='厨师' WHERE `entry`=257006 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='厨师';
UPDATE `creature_template_locale` SET `Name`='梅拉萨·晴愈',`Title`='医师' WHERE `entry`=257007 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='医师';
UPDATE `creature_template_locale` SET `Name`='贝兰·湍流',`Title`='渔夫' WHERE `entry`=257008 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='渔夫';
UPDATE `creature_template_locale` SET `Name`='娜丽娅·碎补',`Title`='医师' WHERE `entry`=257018 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='医师';
UPDATE `creature_template_locale` SET `Name`='妮雅萨·迅饮',`Title`='炼金师' WHERE `entry`=257019 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='炼金师';
UPDATE `creature_template_locale` SET `Name`='娜萨兰娜·风歌',`Title`='附魔师' WHERE `entry`=257020 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='附魔师';
UPDATE `creature_template_locale` SET `Name`='哈拉萨·蕨风',`Title`='采药人' WHERE `entry`=257021 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='采药人';
UPDATE `creature_template_locale` SET `Name`='梅萨娜·冠风',`Title`='矿工' WHERE `entry`=257022 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='矿工';
UPDATE `creature_template_locale` SET `Name`='门达拉斯·碎补',`Title`='剥皮师' WHERE `entry`=257024 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='剥皮师';
UPDATE `creature_template_locale` SET `Name`='索斯莫尔',`Title`='破碎岭矮子' WHERE `entry`=257281 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='破碎岭矮子';
UPDATE `creature_template_locale` SET `Name`='穆戈尔·微风之须',`Title`='蛮锤部族' WHERE `entry`=257296 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='蛮锤部族';
UPDATE `creature_template_locale` SET `Name`='怯懦的苦工',`Title`='自称勇敢的苦工' WHERE `entry`=257316 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='自称勇敢的苦工';
UPDATE `creature_template_locale` SET `Name`='哈斯汀斯',`Title`='看管者' WHERE `entry`=257743 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='看管者';
UPDATE `creature_template_locale` SET `Name`='卡利亚德',`Title`='清洁工' WHERE `entry`=257750 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='清洁工';
UPDATE `creature_template_locale` SET `Name`='钢轴奶奶',`Title`='制皮图样' WHERE `entry`=258306 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='制皮图样';
UPDATE `creature_template_locale` SET `Name`='凯提尔·燧斧',`Title`='旅店老板' WHERE `entry`=258380 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='旅店老板';
UPDATE `creature_template_locale` SET `Name`='艾莉·石眉',`Title`='裁缝图样' WHERE `entry`=258548 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='裁缝图样';
UPDATE `creature_template_locale` SET `Name`='阿尔方斯·杜马斯',`Title`='中级铁匠' WHERE `entry`=259250 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='中级铁匠';
UPDATE `creature_template_locale` SET `Name`='梅兰妮·萨布尔',`Title`='高级附魔师' WHERE `entry`=259287 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='高级附魔师';
UPDATE `creature_template_locale` SET `Name`='菌类学大师舒罗姆',`Title`='翡翠之环' WHERE `entry`=259585 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='翡翠之环';
UPDATE `creature_template_locale` SET `Name`='玛莎·威尔斯沃斯',`Title`='杂货商' WHERE `entry`=259860 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='杂货商';
UPDATE `creature_template_locale` SET `Name`='血吻',`Title`='斥候长瓦加斯的同伴' WHERE `entry`=260225 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='斥候长瓦加斯的同伴';
UPDATE `creature_template_locale` SET `Name`='格丽塔·密水',`Title`='渔夫' WHERE `entry`=260487 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='渔夫';
UPDATE `creature_template_locale` SET `Name`='克里克斯',`Title`='高级渔夫' WHERE `entry`=260558 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='高级渔夫';
UPDATE `creature_template_locale` SET `Name`='梅尔宾·爆引',`Title`='大师级地精技师' WHERE `entry`=260562 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='大师级地精技师';
UPDATE `creature_template_locale` SET `Name`='科尔加',`Title`='工程学供应商' WHERE `entry`=260565 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='工程学供应商';
UPDATE `creature_template_locale` SET `Name`='菲兹克斯·轰爆',`Title`='枪械商' WHERE `entry`=260566 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='枪械商';
UPDATE `creature_template_locale` SET `Name`='斯蒂奇·针线',`Title`='裁缝供应商' WHERE `entry`=260570 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='裁缝供应商';
UPDATE `creature_template_locale` SET `Name`='监督者迈奥莱斯',`Title`='灰烬统治教派' WHERE `entry`=260823 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='灰烬统治教派';
UPDATE `creature_template_locale` SET `Name`='纳鲁克',`Title`='屠夫' WHERE `entry`=261313 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='屠夫';
UPDATE `creature_template_locale` SET `Name`='戈尔格拉什',`Title`='逃跑的敦霍尔德囚犯' WHERE `entry`=261932 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='逃跑的敦霍尔德囚犯';
UPDATE `creature_template_locale` SET `Name`='基拉拉·晴草',`Title`='银色黎明' WHERE `entry`=262024 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='银色黎明';
UPDATE `creature_template_locale` SET `Name`='布莱茨·大爆',`Title`='热砂建筑公司' WHERE `entry`=262379 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='热砂建筑公司';
UPDATE `creature_template_locale` SET `Name`='朱奥',`Title`='枯木流放者' WHERE `entry`=262388 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='枯木流放者';
UPDATE `creature_template_locale` SET `Name`='格拉夫先生',`Title`='黑市特工' WHERE `entry`=263384 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='黑市特工';
UPDATE `creature_template_locale` SET `Name`='萨姆·萨斯帕里拉',`Title`='冒险者' WHERE `entry`=263399 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='冒险者';
UPDATE `creature_template_locale` SET `Name`='拉安·狂风',`Title`='冒险者' WHERE `entry`=263664 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='冒险者';
UPDATE `creature_template_locale` SET `Name`='苏塔拉·平原行者',`Title`='军需官' WHERE `entry`=264078 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='军需官';
UPDATE `creature_template_locale` SET `Name`='艾萨拉·夜甸',`Title`='知识守护者' WHERE `entry`=264797 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='知识守护者';
UPDATE `creature_template_locale` SET `Name`='布拉克',`Title`='冒险者' WHERE `entry`=265809 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='冒险者';
UPDATE `creature_template_locale` SET `Name`='莉瑞娜·暮刃',`Title`='冒险者' WHERE `entry`=265811 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='冒险者';
UPDATE `creature_template_locale` SET `Name`='埃莉诺·沙克尔顿',`Title`='冒险者' WHERE `entry`=265812 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='冒险者';
UPDATE `creature_template_locale` SET `Name`='埃里克·明锤',`Title`='冒险者' WHERE `entry`=265813 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='冒险者';
UPDATE `creature_template_locale` SET `Name`='特里格·铁手',`Title`='修理' WHERE `entry`=265866 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='修理';
UPDATE `creature_template_locale` SET `Name`='威廉·皮克曼',`Title`='烹饪训练师' WHERE `entry`=265944 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='烹饪训练师';
UPDATE `creature_template_locale` SET `Name`='帕祖拉',`Title`='中级附魔师' WHERE `entry`=266881 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='中级附魔师';
UPDATE `creature_template_locale` SET `Name`='佩克斯米特',`Title`='某人的爪牙' WHERE `entry`=266901 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='某人的爪牙';
UPDATE `creature_template_locale` SET `Name`='佩吉',`Title`='厨师' WHERE `entry`=267000 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='厨师';
UPDATE `creature_template_locale` SET `Name`='玛格丽特·韦弗',`Title`='初级剥皮训练师' WHERE `entry`=267324 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级剥皮训练师';
UPDATE `creature_template_locale` SET `Name`='沃尔特·梅森',`Title`='初级采矿训练师' WHERE `entry`=267325 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级采矿训练师';
UPDATE `creature_template_locale` SET `Name`='弗洛伦斯·夜影',`Title`='初级草药学训练师' WHERE `entry`=267326 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级草药学训练师';
UPDATE `creature_template_locale` SET `Name`='卡吉尔',`Title`='初级剥皮训练师' WHERE `entry`=267327 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级剥皮训练师';
UPDATE `creature_template_locale` SET `Name`='诺兹什',`Title`='初级采矿训练师' WHERE `entry`=267328 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级采矿训练师';
UPDATE `creature_template_locale` SET `Name`='佐拉',`Title`='初级草药学训练师' WHERE `entry`=267329 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级草药学训练师';
UPDATE `creature_template_locale` SET `Name`='纳乌卡·野歌',`Title`='初级剥皮训练师' WHERE `entry`=267330 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级剥皮训练师';
UPDATE `creature_template_locale` SET `Name`='瓦尔萨·岩鬃',`Title`='初级采矿训练师' WHERE `entry`=267331 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级采矿训练师';
UPDATE `creature_template_locale` SET `Name`='加兰·逐日者',`Title`='初级草药学训练师' WHERE `entry`=267332 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级草药学训练师';
UPDATE `creature_template_locale` SET `Name`='泰伦·塑熊者',`Title`='初级剥皮训练师' WHERE `entry`=267333 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级剥皮训练师';
UPDATE `creature_template_locale` SET `Name`='法诺兰·静橡',`Title`='初级采矿训练师' WHERE `entry`=267334 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级采矿训练师';
UPDATE `creature_template_locale` SET `Name`='埃莱娜·暮风',`Title`='初级草药学训练师' WHERE `entry`=267335 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='初级草药学训练师';
UPDATE `creature_template_locale` SET `Name`='爱德华·埃根',`Title`='草药师' WHERE `entry`=275321 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='草药师';
UPDATE `creature_template_locale` SET `Name`='帕蒂卡·埃根',`Title`='炼金师' WHERE `entry`=275322 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='炼金师';
UPDATE `creature_template_locale` SET `Name`='安古斯·锤手',`Title`='铁匠' WHERE `entry`=276067 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='') AND `Name`='铁匠';

-- fill missing/English names
UPDATE `creature_template_locale` SET `Name`='米利乌斯修士' WHERE `entry`=150 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='银色医师' WHERE `entry`=2614 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='激流堡暴徒' WHERE `entry`=2615 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='苏尔哈萨' WHERE `entry`=14242 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='希利苏斯, 塞纳里奥要塞' WHERE `entry`=19211 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='希尔斯布莱德丘陵, 南海镇' WHERE `entry`=19212 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='石爪山脉, 蛛网小径' WHERE `entry`=19215 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='丹莫罗, 铁炉堡大门' WHERE `entry`=19230 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='巴通·阴影图腾' WHERE `entry`=205729 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='埃尔森·夜风' WHERE `entry`=252379 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Name`='绽放鞭笞者' WHERE `entry`=275708 AND `locale`='zhCN' AND (`Name` IS NULL OR `Name`='' OR `Name` NOT REGEXP '[一-龥]');

-- fill missing/English titles
UPDATE `creature_template_locale` SET `Title`='非玩家角色' WHERE `entry`=19 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='木工' WHERE `entry`=230 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='女服务生' WHERE `entry`=379 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='木工补给' WHERE `entry`=841 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='图书管理员' WHERE `entry`=951 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗影议会术士' WHERE `entry`=2598 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='船只商人' WHERE `entry`=2662 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=2704 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='野猪训练师' WHERE `entry`=2939 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=3309 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=3318 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=3320 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='野猪训练师' WHERE `entry`=3697 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='宠物训练师' WHERE `entry`=3698 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='箭矢商人' WHERE `entry`=4174 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='制图补给' WHERE `entry`=4224 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='图腾商人' WHERE `entry`=4443 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银色黎明' WHERE `entry`=4787 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='探险者协会' WHERE `entry`=10301 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=11865 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=11866 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=11867 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=11868 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=11869 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=11870 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='恶魔大师' WHERE `entry`=12807 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器大师' WHERE `entry`=13084 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽栏管理员' WHERE `entry`=16156 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='军火商' WHERE `entry`=17598 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='考古学家' WHERE `entry`=185403 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='考古学家' WHERE `entry`=185404 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='调酒师' WHERE `entry`=203475 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='潜行者训练师？' WHERE `entry`=205729 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='图书管理员' WHERE `entry`=211022 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='图书管理员' WHERE `entry`=211033 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='风暴之母' WHERE `entry`=216463 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='奎尔丹尼小屋使节' WHERE `entry`=221827 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='疯狂博士' WHERE `entry`=227996 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='黑市' WHERE `entry`=228609 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='黑市' WHERE `entry`=228610 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='旅店老板' WHERE `entry`=243815 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='锻造供应商' WHERE `entry`=243855 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='圣骑士训练师' WHERE `entry`=244808 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='圣骑士训练师' WHERE `entry`=246152 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='圣骑士训练师' WHERE `entry`=246344 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='圣骑士训练师' WHERE `entry`=246389 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='瞭望者' WHERE `entry`=246394 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='法师训练师' WHERE `entry`=246797 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='图书馆员助理' WHERE `entry`=247229 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='肯瑞托' WHERE `entry`=247264 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='守望队长' WHERE `entry`=248277 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猎人训练师' WHERE `entry`=248415 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='腐化古树' WHERE `entry`=248709 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='芥末女王' WHERE `entry`=248809 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='满怀抱负的火箭滑翔者' WHERE `entry`=249549 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='黑棘契约' WHERE `entry`=249551 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='班达里安堡守护者' WHERE `entry`=250448 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='伟大的母亲' WHERE `entry`=250936 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽穴之母' WHERE `entry`=251115 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='森达尔林地游侠' WHERE `entry`=251362 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器商' WHERE `entry`=251364 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='布甲与皮甲' WHERE `entry`=251365 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='泽风岛长者' WHERE `entry`=251366 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='森达尔林地游侠' WHERE `entry`=251368 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会' WHERE `entry`=251371 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='德鲁伊训练师' WHERE `entry`=251373 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=251374 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猎人训练师' WHERE `entry`=251376 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='法师训练师' WHERE `entry`=251379 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='潜行者训练师' WHERE `entry`=251389 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='北风召唤者' WHERE `entry`=251461 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者' WHERE `entry`=251487 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='丘陵之灾' WHERE `entry`=251488 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猎人训练师' WHERE `entry`=251507 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者' WHERE `entry`=251523 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='杂货商' WHERE `entry`=251537 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='长者塑风者' WHERE `entry`=251902 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会长者' WHERE `entry`=251903 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='奥拉凯斯传教士' WHERE `entry`=251904 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽栏管理员' WHERE `entry`=251953 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='面包与奶酪商人' WHERE `entry`=251955 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='战士训练师' WHERE `entry`=251964 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='护甲和盾牌供应商' WHERE `entry`=251965 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者的大星灵' WHERE `entry`=251968 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='裁缝供应商' WHERE `entry`=251973 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='珠宝商人' WHERE `entry`=251975 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='珠宝商人' WHERE `entry`=251976 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='玩具商人' WHERE `entry`=251979 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='布甲商' WHERE `entry`=251980 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='皮匠' WHERE `entry`=251981 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='饰品和护符' WHERE `entry`=251999 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='古董商' WHERE `entry`=252000 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='魔杖' WHERE `entry`=252019 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='商人' WHERE `entry`=252020 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='材料商人' WHERE `entry`=252040 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='调酒师' WHERE `entry`=252080 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='烹饪供应商' WHERE `entry`=252083 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='肯瑞托' WHERE `entry`=252085 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='珍奇物品商' WHERE `entry`=252086 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='森达尔林地游侠' WHERE `entry`=252095 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='顾问' WHERE `entry`=252172 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='德鲁伊训练师' WHERE `entry`=252359 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='法师训练师' WHERE `entry`=252373 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='战士训练师' WHERE `entry`=252377 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者' WHERE `entry`=252378 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='潜行者训练师' WHERE `entry`=252379 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=252382 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者队长' WHERE `entry`=252383 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猎人训练师' WHERE `entry`=252389 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='工匠大厅管理员' WHERE `entry`=252392 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会至高法师' WHERE `entry`=252475 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='泽风岛大长者' WHERE `entry`=252476 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='进口商品' WHERE `entry`=252478 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='破坏者' WHERE `entry`=252666 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='旅店老板' WHERE `entry`=252691 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='强盗首领' WHERE `entry`=252863 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='科卡尔氏族' WHERE `entry`=253066 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='可疑的交易者' WHERE `entry`=253280 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者' WHERE `entry`=253576 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者队长' WHERE `entry`=253590 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='瑟莱德丝之音' WHERE `entry`=253713 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会至高法师' WHERE `entry`=253812 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者的大星灵' WHERE `entry`=253813 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者队长' WHERE `entry`=253844 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会至高法师' WHERE `entry`=253847 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者的大星灵' WHERE `entry`=253849 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='德鲁伊训练师' WHERE `entry`=254081 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=254082 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猎人训练师' WHERE `entry`=254084 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='法师训练师' WHERE `entry`=254086 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='潜行者训练师' WHERE `entry`=254087 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='战士训练师' WHERE `entry`=254088 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='非常便利的障碍物' WHERE `entry`=254128 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猛禽德鲁伊' WHERE `entry`=254131 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='杂货商' WHERE `entry`=254358 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='商人' WHERE `entry`=254360 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='宠物训练师' WHERE `entry`=254411 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='铁匠' WHERE `entry`=254717 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猛禽德鲁伊' WHERE `entry`=254915 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='泰丽·远见的同伴' WHERE `entry`=255002 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='强盗头目' WHERE `entry`=255534 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者' WHERE `entry`=255679 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野半神' WHERE `entry`=255683 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野半神' WHERE `entry`=255693 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='商品' WHERE `entry`=255701 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='食物商人' WHERE `entry`=255703 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='饮料商人' WHERE `entry`=255704 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='幽魂烈酒' WHERE `entry`=255705 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野半神幼猫' WHERE `entry`=255773 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='东风领主' WHERE `entry`=255833 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='驭风巨熊之灵' WHERE `entry`=255853 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='丘陵恐魔' WHERE `entry`=255892 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='旅店老板' WHERE `entry`=255940 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='双足飞龙管理员' WHERE `entry`=255993 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者工匠' WHERE `entry`=256083 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会魔导师' WHERE `entry`=256247 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='货物接收员' WHERE `entry`=256386 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='契约协调员' WHERE `entry`=256388 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='货物接收员' WHERE `entry`=256390 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='契约协调员' WHERE `entry`=256391 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='工头' WHERE `entry`=256438 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='法杖商' WHERE `entry`=256507 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='奎尔阿娜·疾风的同伴' WHERE `entry`=256518 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大地之环' WHERE `entry`=256620 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='肯瑞托' WHERE `entry`=256621 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='宝库守卫' WHERE `entry`=256628 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器和护甲' WHERE `entry`=256657 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽栏管理员' WHERE `entry`=256673 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=257036 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='拍卖师' WHERE `entry`=257037 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='博尔德罗克的鲜血大师' WHERE `entry`=257059 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='竞技宣传员' WHERE `entry`=257062 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='狮鹫管理员' WHERE `entry`=257087 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=257292 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=257294 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器商' WHERE `entry`=257421 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器商' WHERE `entry`=257422 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=257446 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='森达尔林地游侠' WHERE `entry`=257551 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='森达尔林地游侠' WHERE `entry`=257554 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='骑士指挥官' WHERE `entry`=257558 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='旅店老板' WHERE `entry`=257595 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='蒙羞的黑石士兵' WHERE `entry`=257673 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=257944 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=258098 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=258113 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258130 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258133 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258134 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258135 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258136 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258137 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258138 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258239 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258253 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258260 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258272 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258275 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258277 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258279 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258282 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258284 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258288 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258289 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258294 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='夜爪德鲁伊' WHERE `entry`=258295 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='裁缝图样' WHERE `entry`=258415 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='乌尔森德里斯的配偶' WHERE `entry`=258443 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='乌尔恩德拉之子' WHERE `entry`=258458 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='图样商人' WHERE `entry`=258463 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='裁缝图样' WHERE `entry`=258466 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='痛击专家' WHERE `entry`=258491 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='裁缝图样' WHERE `entry`=258568 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='裁缝图样' WHERE `entry`=258572 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='牧师训练师' WHERE `entry`=258785 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塞纳里奥德鲁伊' WHERE `entry`=258908 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='宠物训练师' WHERE `entry`=258930 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='艾萨克·陈的同伴' WHERE `entry`=258934 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='腐蚀者' WHERE `entry`=258964 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='班艾萨尔难民' WHERE `entry`=259012 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='班艾萨尔平民' WHERE `entry`=259013 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会' WHERE `entry`=259084 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大地之环' WHERE `entry`=259118 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者' WHERE `entry`=259119 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽栏管理员' WHERE `entry`=259190 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='守望队长' WHERE `entry`=259353 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='黯淡的圣骑士' WHERE `entry`=259431 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野之神' WHERE `entry`=259695 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='锻造供应商' WHERE `entry`=259766 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽栏管理员' WHERE `entry`=259859 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器和护甲' WHERE `entry`=259861 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='食物和饮料' WHERE `entry`=259863 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗炉铁匠' WHERE `entry`=259901 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='工头' WHERE `entry`=260070 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器训练师' WHERE `entry`=260080 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='圣骑士训练师' WHERE `entry`=260093 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='杂货商' WHERE `entry`=260343 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='库卡隆精英卫士' WHERE `entry`=260383 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塔兹克的保镖' WHERE `entry`=260419 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽栏管理员' WHERE `entry`=260525 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=260543 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='商品' WHERE `entry`=260559 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='毒药商' WHERE `entry`=260560 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='飞行管理员' WHERE `entry`=260626 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者队长' WHERE `entry`=260628 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='坦纳尔' WHERE `entry`=261366 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='赏金猎人' WHERE `entry`=261367 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='武器和护甲' WHERE `entry`=261371 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='赞达拉渗透者' WHERE `entry`=261961 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银色黎明' WHERE `entry`=261992 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='华贵秘法师' WHERE `entry`=262469 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大地之环' WHERE `entry`=262492 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='企业家' WHERE `entry`=262502 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=262558 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='德鲁伊训练师' WHERE `entry`=262560 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='森达尔林地游侠' WHERE `entry`=263113 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='稀有货物' WHERE `entry`=263230 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='黑市特工' WHERE `entry`=263326 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗矛群岛战场军官' WHERE `entry`=263349 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大地之环' WHERE `entry`=263445 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塞拉摩远征军军需官' WHERE `entry`=263569 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗矛袭击者军需官' WHERE `entry`=263570 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗矛群岛战场军官' WHERE `entry`=263643 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗矛群岛战场军官' WHERE `entry`=263644 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗矛群岛战场军官' WHERE `entry`=263645 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗矛群岛战场军官' WHERE `entry`=263646 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='暗矛群岛战场军官' WHERE `entry`=263647 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大地之环' WHERE `entry`=264072 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大地之环' WHERE `entry`=264074 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='库卡隆精英卫士' WHERE `entry`=264663 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塞纳里奥议会' WHERE `entry`=264795 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='铁炉堡博学者' WHERE `entry`=264943 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='调酒师' WHERE `entry`=265346 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='厨师' WHERE `entry`=265347 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='棘齿城军需官' WHERE `entry`=265574 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='藏宝海湾军需官' WHERE `entry`=265575 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='加基森军需官' WHERE `entry`=265576 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='永望镇军需官' WHERE `entry`=265577 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='公会注册员' WHERE `entry`=265654 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='调酒师' WHERE `entry`=265730 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='兽栏管理员与骑术训练师' WHERE `entry`=265756 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='冒险者' WHERE `entry`=265810 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='修理' WHERE `entry`=265883 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='面包师' WHERE `entry`=267001 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='诅咒教派' WHERE `entry`=267006 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银色黎明' WHERE `entry`=267008 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银色黎明' WHERE `entry`=267009 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塞纳里奥议会' WHERE `entry`=267109 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野之神' WHERE `entry`=267113 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野之神' WHERE `entry`=267158 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野之王信徒' WHERE `entry`=267182 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='巡山人助手' WHERE `entry`=267279 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='噬灭者' WHERE `entry`=267307 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='初级剥皮训练师' WHERE `entry`=267336 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='初级采矿训练师' WHERE `entry`=267337 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='初级草药学训练师' WHERE `entry`=267338 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='逃跑的实验体' WHERE `entry`=268231 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='旅行远程武器商人' WHERE `entry`=268238 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='上层精灵' WHERE `entry`=268425 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='安瑟的太阳祭司' WHERE `entry`=268557 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者' WHERE `entry`=268592 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='恶作剧之灵' WHERE `entry`=268605 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='水果商' WHERE `entry`=268663 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='带着小狗的女孩' WHERE `entry`=268745 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='安瑟的太阳祭司' WHERE `entry`=269068 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='科多兽坐骑' WHERE `entry`=269152 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='探险者协会' WHERE `entry`=269577 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='游侠队长' WHERE `entry`=269695 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='纠察长' WHERE `entry`=269699 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='皇家药剂师协会学徒' WHERE `entry`=270038 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大使' WHERE `entry`=270054 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='魔导师' WHERE `entry`=270112 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='萨满祭司训练师' WHERE `entry`=270263 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='战争古树' WHERE `entry`=270269 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='战士训练师' WHERE `entry`=270278 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='猎人训练师' WHERE `entry`=270280 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='德鲁伊训练师' WHERE `entry`=270459 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='幻化师' WHERE `entry`=270513 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='军需官' WHERE `entry`=270570 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='圣殿骑士' WHERE `entry`=270571 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='幻化师' WHERE `entry`=270581 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='幻化师' WHERE `entry`=270582 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='调酒师' WHERE `entry`=271005 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='女服务生' WHERE `entry`=271006 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='专家级武器铸造师' WHERE `entry`=271465 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='大师级防具锻造' WHERE `entry`=271478 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='专家级布商' WHERE `entry`=271480 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='专家级皮货商人' WHERE `entry`=271483 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='利爪德鲁伊' WHERE `entry`=271698 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='守夜人' WHERE `entry`=271866 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='驭风巨豹之灵' WHERE `entry`=272049 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='驭风巨豹之灵' WHERE `entry`=272054 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='漫行者' WHERE `entry`=272203 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='恐惧之王' WHERE `entry`=272328 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='护甲商' WHERE `entry`=272435 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='施法材料商' WHERE `entry`=272437 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='梦想家、企业家、理发师' WHERE `entry`=272526 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='先知长老' WHERE `entry`=272633 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='烹饪供应商' WHERE `entry`=272646 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='维和者' WHERE `entry`=273017 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='安德拉克的宠物' WHERE `entry`=274834 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='黑棘契约' WHERE `entry`=275174 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275210 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275212 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275214 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275216 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275240 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275243 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275251 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275252 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='银行职员' WHERE `entry`=275253 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='初级珠宝匠' WHERE `entry`=275350 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='诅咒教派' WHERE `entry`=275437 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='皇家顾问' WHERE `entry`=275491 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='皮甲商' WHERE `entry`=275596 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='皮甲商' WHERE `entry`=275598 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='锁甲商' WHERE `entry`=275603 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='斧与长柄武器商人' WHERE `entry`=275622 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='利剑商人' WHERE `entry`=275623 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='匕首与拳套' WHERE `entry`=275625 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='钉锤商人' WHERE `entry`=275626 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='见习暗影猎手' WHERE `entry`=275811 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='迷失的霜华' WHERE `entry`=276009 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='高阶会布匹军需官' WHERE `entry`=276170 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='塑风者布匹军需官' WHERE `entry`=276171 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='码头管理员' WHERE `entry`=276316 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='理发师' WHERE `entry`=277024 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='理发师' WHERE `entry`=277037 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='理发师' WHERE `entry`=277042 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='理发师' WHERE `entry`=277055 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='老牛仔' WHERE `entry`=277182 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');
UPDATE `creature_template_locale` SET `Title`='荒野之神' WHERE `entry`=278305 AND `locale`='zhCN' AND (`Title` IS NULL OR `Title`='' OR `Title` NOT REGEXP '[一-龥]');

-- rows that did not exist at all
INSERT IGNORE INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES
(138,'zhCN',NULL,NULL,'瑟银兄弟会',NULL,71037),
(1455,'zhCN',NULL,NULL,'箭羽补给',NULL,71037),
(5002,'zhCN',NULL,NULL,'野猪宠物训练师',NULL,71037),
(8999,'zhCN',NULL,NULL,'旅店老板',NULL,71037),
(11111,'zhCN',NULL,NULL,'长袍商',NULL,71037),
(20002,'zhCN',NULL,NULL,'战歌峡谷军官',NULL,71037),
(20010,'zhCN',NULL,NULL,'银翼补给官（中立）',NULL,71037),
(20011,'zhCN',NULL,NULL,'银翼补给官（友好）',NULL,71037),
(20012,'zhCN',NULL,NULL,'银翼补给官（尊敬）',NULL,71037),
(20013,'zhCN',NULL,NULL,'银翼补给官（崇敬）',NULL,71037),
(20014,'zhCN',NULL,NULL,'银翼补给官（崇拜）',NULL,71037),
(20022,'zhCN',NULL,NULL,'战歌补给官（尊敬）',NULL,71037),
(20165,'zhCN',NULL,NULL,'沼地领主穆塞雷克的宠物',NULL,71037),
(21444,'zhCN',NULL,NULL,'临时卡拉赞钥匙商人',NULL,71037),
(22528,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(22551,'zhCN',NULL,NULL,'兽栏管理员',NULL,71037),
(22569,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(22577,'zhCN',NULL,NULL,'兽栏管理员',NULL,71037),
(22605,'zhCN',NULL,NULL,'雷矛上尉',NULL,71037),
(22606,'zhCN',NULL,NULL,'霜狼上尉',NULL,71037),
(22631,'zhCN',NULL,NULL,'冰斧英雄',NULL,71037),
(22641,'zhCN',NULL,NULL,'霜狼将军',NULL,71037),
(22644,'zhCN',NULL,NULL,'雷矛将军',NULL,71037),
(22646,'zhCN',NULL,NULL,'餐饮供应商',NULL,71037),
(22650,'zhCN',NULL,NULL,'锻造供应商',NULL,71037),
(22651,'zhCN',NULL,NULL,'杂货商',NULL,71037),
(22652,'zhCN',NULL,NULL,'材料与毒药商',NULL,71037),
(22653,'zhCN',NULL,NULL,'锻造供应商',NULL,71037),
(22654,'zhCN',NULL,NULL,'杂货商',NULL,71037),
(22655,'zhCN',NULL,NULL,'餐饮供应商',NULL,71037),
(22659,'zhCN',NULL,NULL,'商人',NULL,71037),
(22660,'zhCN',NULL,NULL,'材料与毒药商',NULL,71037),
(22661,'zhCN',NULL,NULL,'商人',NULL,71037),
(22680,'zhCN',NULL,NULL,'雷矛军需官',NULL,71037),
(22681,'zhCN',NULL,NULL,'霜狼军需官',NULL,71037),
(22682,'zhCN',NULL,NULL,'霜狼军需官',NULL,71037),
(22695,'zhCN',NULL,NULL,'雷矛军需官',NULL,71037),
(22699,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(22712,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(31055,'zhCN',NULL,NULL,'霜狼上尉',NULL,71037),
(31818,'zhCN',NULL,NULL,'雷矛将军',NULL,71037),
(31819,'zhCN',NULL,NULL,'霜狼将军',NULL,71037),
(31820,'zhCN',NULL,NULL,'雷矛上尉',NULL,71037),
(31924,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(31926,'zhCN',NULL,NULL,'餐饮供应商',NULL,71037),
(31963,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(31991,'zhCN',NULL,NULL,'兽栏管理员',NULL,71037),
(31996,'zhCN',NULL,NULL,'雷矛军需官',NULL,71037),
(31999,'zhCN',NULL,NULL,'锻造供应商',NULL,71037),
(32001,'zhCN',NULL,NULL,'霜狼军需官',NULL,71037),
(32022,'zhCN',NULL,NULL,'霜狼军需官',NULL,71037),
(32024,'zhCN',NULL,NULL,'杂货商',NULL,71037),
(32028,'zhCN',NULL,NULL,'材料与毒药商',NULL,71037),
(32029,'zhCN',NULL,NULL,'锻造供应商',NULL,71037),
(32049,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(32052,'zhCN',NULL,NULL,'杂货商',NULL,71037),
(32053,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(32054,'zhCN',NULL,NULL,'冰斧英雄',NULL,71037),
(32078,'zhCN',NULL,NULL,'餐饮供应商',NULL,71037),
(32105,'zhCN',NULL,NULL,'兽栏管理员',NULL,71037),
(32106,'zhCN',NULL,NULL,'商人',NULL,71037),
(32112,'zhCN',NULL,NULL,'雷矛军需官',NULL,71037),
(32764,'zhCN',NULL,NULL,'商人',NULL,71037),
(32765,'zhCN',NULL,NULL,'材料与毒药商',NULL,71037),
(37240,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(37242,'zhCN',NULL,NULL,'餐饮供应商',NULL,71037),
(37243,'zhCN',NULL,NULL,'雷矛上尉',NULL,71037),
(37244,'zhCN',NULL,NULL,'霜狼上尉',NULL,71037),
(37281,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(37283,'zhCN',NULL,NULL,'霜狼将军',NULL,71037),
(37310,'zhCN',NULL,NULL,'兽栏管理员',NULL,71037),
(37315,'zhCN',NULL,NULL,'雷矛军需官',NULL,71037),
(37318,'zhCN',NULL,NULL,'锻造供应商',NULL,71037),
(37320,'zhCN',NULL,NULL,'霜狼军需官',NULL,71037),
(37342,'zhCN',NULL,NULL,'霜狼军需官',NULL,71037),
(37344,'zhCN',NULL,NULL,'杂货商',NULL,71037),
(37348,'zhCN',NULL,NULL,'材料与毒药商',NULL,71037),
(37349,'zhCN',NULL,NULL,'锻造供应商',NULL,71037),
(37370,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(37373,'zhCN',NULL,NULL,'杂货商',NULL,71037),
(37374,'zhCN',NULL,NULL,'赏金猎人',NULL,71037),
(37375,'zhCN',NULL,NULL,'冰斧英雄',NULL,71037),
(37399,'zhCN',NULL,NULL,'餐饮供应商',NULL,71037),
(37426,'zhCN',NULL,NULL,'兽栏管理员',NULL,71037),
(37427,'zhCN',NULL,NULL,'商人',NULL,71037),
(37433,'zhCN',NULL,NULL,'雷矛军需官',NULL,71037),
(37444,'zhCN',NULL,NULL,'雷矛将军',NULL,71037),
(37485,'zhCN',NULL,NULL,'材料与毒药商',NULL,71037),
(37486,'zhCN',NULL,NULL,'商人',NULL,71037),
(48944,'zhCN',NULL,NULL,'迪菲亚兄弟会首脑？',NULL,71037),
(58862,'zhCN',NULL,NULL,'灭世者',NULL,71037),
(58863,'zhCN',NULL,NULL,'灭世者',NULL,71037),
(58864,'zhCN',NULL,NULL,'灭世者',NULL,71037),
(61665,'zhCN',NULL,NULL,'黑帮头目',NULL,71037),
(66201,'zhCN',NULL,NULL,'忍者头目',NULL,71037),
(74453,'zhCN',NULL,NULL,'霜狼女猎手的宠物',NULL,71037),
(74921,'zhCN',NULL,NULL,'霜狼白牙的宠物',NULL,71037),
(123134,'zhCN',NULL,NULL,'飞行管理员',NULL,71037),
(173754,'zhCN','玛丁雷少校',NULL,NULL,NULL,71037),
(208842,'zhCN',NULL,NULL,'园丁',NULL,71037),
(208845,'zhCN',NULL,NULL,'黑石氏族斥候',NULL,71037),
(208847,'zhCN',NULL,NULL,'淘气鬼',NULL,71037),
(210995,'zhCN','阿隆索',NULL,'游侠骑士',NULL,71037),
(214589,'zhCN','舒适的睡袋',NULL,NULL,NULL,71037),
(221471,'zhCN','战地队长帕兰达尔',NULL,NULL,NULL,71037),
(221479,'zhCN','战地队长科里安',NULL,NULL,NULL,71037),
(221480,'zhCN','战地队长阿鲁内尔',NULL,NULL,NULL,71037),
(224965,'zhCN',NULL,NULL,'夜行者',NULL,71037),
(228728,'zhCN',NULL,NULL,'暮光领主',NULL,71037),
(231661,'zhCN',NULL,NULL,'被轻视的学生',NULL,71037),
(240654,'zhCN','菲兹福斯',NULL,'投机工程师',NULL,71037),
(242827,'zhCN',NULL,NULL,'航海拍卖师',NULL,71037),
(245332,'zhCN',NULL,NULL,'黑石氏族斥候',NULL,71037),
(246694,'zhCN','小比特·霜投者',NULL,NULL,NULL,71037),
(246704,'zhCN','格林德尔·火星',NULL,NULL,NULL,71037),
(246708,'zhCN','法师范西·善行者',NULL,NULL,NULL,71037),
(246736,'zhCN','埃梅琳·滋滋炸',NULL,NULL,NULL,71037),
(246743,'zhCN','迷你哥布林·法力邦克',NULL,'调皮法师',NULL,71037),
(246745,'zhCN','大法师塞琳德拉',NULL,'肯瑞托',NULL,71037),
(246747,'zhCN','大法师彭塔鲁斯',NULL,'肯瑞托',NULL,71037),
(246748,'zhCN','大法师莫德拉',NULL,NULL,NULL,71037),
(246756,'zhCN','蒂莫西·琼斯',NULL,'珠宝加工学徒',NULL,71037),
(246792,'zhCN','爱德华·伊根',NULL,'草药学训练师',NULL,71037),
(246793,'zhCN','帕特里夏·伊根',NULL,'炼金师',NULL,71037),
(248765,'zhCN','荆棘利齿长者',NULL,NULL,NULL,71037),
(253357,'zhCN','塔楼守望者',NULL,'治安官',NULL,71037),
(254108,'zhCN','追猎者',NULL,NULL,NULL,71037),
(259253,'zhCN','马库斯·蒂尔维尔',NULL,NULL,NULL,71037),
(259256,'zhCN','图恩克',NULL,'铁匠',NULL,71037),
(260300,'zhCN','营火标记',NULL,NULL,NULL,71037),
(260386,'zhCN','指挥官福尔卡',NULL,'库卡隆精英',NULL,71037),
(260674,'zhCN',NULL,NULL,'荒野之王信徒',NULL,71037),
(262465,'zhCN','戴文·歌刃',NULL,NULL,NULL,71037),
(262681,'zhCN','阿丁·草人',NULL,NULL,NULL,71037),
(263389,'zhCN','被激怒的幽灵',NULL,NULL,NULL,71037),
(263390,'zhCN','被折磨的幽魂',NULL,NULL,NULL,71037),
(263467,'zhCN','炽热的助手',NULL,NULL,NULL,71037),
(263470,'zhCN','血犬幼崽',NULL,NULL,NULL,71037),
(263980,'zhCN','爆盐火药粉',NULL,NULL,NULL,71037),
(264770,'zhCN','梅森·康纳利',NULL,NULL,NULL,71037),
(265002,'zhCN','鬼魅随从',NULL,NULL,NULL,71037),
(265701,'zhCN','杜鲁门队长',NULL,NULL,NULL,71037),
(268731,'zhCN','杰克·博伊',NULL,NULL,NULL,71037),
(268743,'zhCN','雷克西·铜爪',NULL,NULL,NULL,71037),
(271322,'zhCN','艾森·维拉德',NULL,NULL,NULL,71037),
(272045,'zhCN','赞德拉斯修士',NULL,NULL,NULL,71037),
(272612,'zhCN','表演者',NULL,'大胆的舞者',NULL,71037),
(274081,'zhCN','公主',NULL,NULL,NULL,71037),
(276788,'zhCN','棕色马',NULL,NULL,NULL,71037);
