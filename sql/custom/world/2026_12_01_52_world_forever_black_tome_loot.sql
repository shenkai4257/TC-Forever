-- Shadowfang Keep: the Black Tome 659376 on Arugal's desk opened to nothing (dumpins, bug-reports 1577111239371522179). Its chest
-- loot 141991 had no rows. EG Link (wowf 70862/70938, github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0) saw live's desk give
-- item 276561 Black Tome every time it was opened. Added only while the loot is still empty. Safe to run again.
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 141991,0,276561,100,0,1,0,1,1,'Black Tome 659376 (Arugal''s desk, Shadowfang Keep) - Black Tome' FROM DUAL
    WHERE NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `Entry`=141991);
