-- Items missing from the 1.60 hotfix data, restored from ForeverDB 2026-12-10
-- (item: name/quality/reqLevel/itemLevel/class/subclass/inventoryType/icon...).
INSERT IGNORE INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`VerifiedBuild`) VALUES
(249696,12,0,0,0,0,0,-1,1029749,0,71037),
(249697,12,0,0,0,0,0,-1,134296,0,71037),
(252893,9,1,0,0,0,0,-1,134942,0,71037),
(252938,9,1,0,0,0,0,-1,134942,0,71037),
(270180,12,0,0,0,0,0,-1,134187,0,71037),
(272027,12,0,0,0,0,0,-1,136149,0,71037),
(273128,15,1,0,0,0,0,-1,237016,0,71037),
(273883,12,0,0,0,0,0,-1,1391616,0,71037),
(274029,12,0,0,0,0,0,-1,237379,0,71037),
(276160,15,0,0,0,0,0,-1,134088,0,71037),
(276890,12,0,0,0,0,0,-1,4624793,0,71037),
(276893,12,0,0,0,0,0,-1,136008,0,71037);

INSERT IGNORE INTO `item_sparse` (`ID`,`OverallQualityID`,`ItemLevel`,`RequiredLevel`,`InventoryType`,`Stackable`,`MaxCount`,`SellPrice`,`BuyPrice`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`Bonding`,`Material`,`SheatheType`,`AllowableClass`,`AllowableRace1`,`AllowableRace2`,`RequiredSkill`,`RequiredSkillRank`,`MinFactionID`,`MinReputation`,`VerifiedBuild`) VALUES
(249696,1,1,0,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037),
(249697,1,1,0,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037),
(252893,4,60,0,0,1,1,30000,7500,80,24580,0,0,0,0,0,0,-1,-1,-1,165,300,0,0,71037),
(252938,4,60,0,0,1,1,30000,7500,80,24580,0,0,0,0,0,0,-1,-1,-1,165,300,0,0,71037),
(270180,1,25,0,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037),
(272027,3,60,0,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037),
(273128,2,60,0,0,1,1,20000,5000,0,24576,0,0,0,0,0,0,-1,-1,-1,0,0,0,0,71037),
(273883,1,1,0,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037),
(274029,1,1,0,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037),
(276160,0,1,0,0,1,1,530,450,0,24576,0,0,0,0,0,0,-1,-1,-1,0,0,0,0,71037),
(276890,1,1,1,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037),
(276893,1,1,1,0,1,1,0,0,0,24576,0,0,0,4,0,0,-1,-1,-1,0,0,0,0,71037);

INSERT IGNORE INTO `item_sparse_locale` (`ID`,`locale`,`Description_lang`,`Display3_lang`,`Display2_lang`,`Display1_lang`,`Display_lang`,`VerifiedBuild`) VALUES
(249696,'zhCN',NULL,NULL,NULL,NULL,'不屈者之牙',0),
(249697,'zhCN',NULL,NULL,NULL,NULL,'巨熊之爪',0),
(252893,'zhCN',NULL,NULL,NULL,NULL,'图样：木喉外套',0),
(252938,'zhCN',NULL,NULL,NULL,NULL,'图样：蓝龙鳞片头盔',0),
(270180,'zhCN',NULL,NULL,NULL,NULL,'可怕的根核',0),
(272027,'zhCN',NULL,NULL,NULL,NULL,'萨维斯的印记',0),
(273128,'zhCN',NULL,NULL,NULL,NULL,'造物者火花',0),
(273883,'zhCN',NULL,NULL,NULL,NULL,'卡扎斯的徽记',0),
(274029,'zhCN',NULL,NULL,NULL,NULL,'华丽的镣铐钥匙',0),
(276160,'zhCN',NULL,NULL,NULL,NULL,'法力碎片',0),
(276890,'zhCN',NULL,NULL,NULL,NULL,'扎拉的日记',0),
(276893,'zhCN',NULL,NULL,NULL,NULL,'黑喉仪祭图腾',0);
