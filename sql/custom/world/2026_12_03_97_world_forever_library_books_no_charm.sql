-- Library book hand-ins (35 quests, Nar'thalas Almanac 78124 and the rest): on the WoW Forever live realm they give money and
-- experience only. Ours also gave a Comprehension Charm (211779), a Season of Discovery item that live Forever no longer hands out
-- (Lumen, Discord bug-report 1577676113088610384, 12-02/12-03; Wowhead Forever comments of 10/18/26 say the same).
-- Live data: Efficient Games quest records, builds 1.60.1.70938 / 70959, list no item for any of the 35, only money (125, 350, 600
-- or 900 copper by tier) and xp (difficulty 1). Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Changed: only the missing item reward is used here.
-- Nothing on our side needs the charm: no quest objective asks for it. Guarded on the charm, safe to run again.
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0 WHERE `RewardItem1`=211779 AND `ID` IN
(78124,78127,78142,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79535,79947,79948,79949,79950,79951,79952,
 81947,81949,81952,81953,81954,81955,81956,84395,84396,84397,84398,84399,84400,84401,84402);
