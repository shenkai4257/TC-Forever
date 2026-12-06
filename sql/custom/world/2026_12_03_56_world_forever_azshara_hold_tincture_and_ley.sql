-- Azshara: Transmuted Tincture 86812 and Ley of the Land 91685 wait for live data again (fix to 2026_12_03_55). Their items
-- cannot work yet: the Satyrweed Tincture needs beasts that carry the corruption aura 1217128, which no source shows on which
-- creatures, and the Mana-Siphoning Wand (247238) has no use spell in the client data. A quest that can be taken but never
-- done is worse than none, so both come off the realm until a live capture shows how they work; _55 keeps their build rows
-- for that day. Blue Gold 91569 no longer leads into Ley of the Land.
-- Safe to run again.
DELETE FROM `creature_queststarter` WHERE `quest` IN (86812,91685);
DELETE FROM `creature_questender` WHERE `quest` IN (86812,91685);
DELETE FROM `gameobject_queststarter` WHERE `quest` IN (86812,91685);
DELETE FROM `gameobject_questender` WHERE `quest` IN (86812,91685);
DELETE FROM `quest_objectives` WHERE `QuestID` IN (86812,91685);
DELETE FROM `quest_template_addon` WHERE `ID` IN (86812,91685);
DELETE FROM `quest_classic_money` WHERE `ID` IN (86812,91685);
DELETE FROM `quest_classic_level` WHERE `ID` IN (86812,91685);
DELETE FROM `quest_template_classic_level` WHERE `ID` IN (86812,91685);
DELETE FROM `quest_request_items` WHERE `ID` IN (86812,91685);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (86812,91685);
DELETE FROM `quest_template` WHERE `ID` IN (86812,91685);
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=91569 AND `RewardNextQuest`=91685;
