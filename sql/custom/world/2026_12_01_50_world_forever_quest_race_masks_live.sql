-- Quest race masks as live has them (EG Link wowf builds 70205-71139, github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0: the
-- quests' AllowableRaces as live's quest query sends them). Only quests where live lets in a playable race of ours that dev did
-- not, e.g. Garments of the Light 5625 (gnome priests), Piercing the Veil 1470 (troll warlocks), Beginnings 1599, plus the two
-- Forsaken paladin steps 91858/91859 that live keeps to Undead like the rest of that line (BUGS-ALL 401 item 5). 147 quests.
-- Each row changes only while it still has the mask dev had (questfarm-1129 dump), so a later fix of ours is never overwritten.
-- Masks where dev lets in races that live does not are NOT in here (a list for a later look). Safe to run again.
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=4294967373 AND `ID` IN (
    1384,1386,1598,1599,2977,2994,4508,7788,7863,7871,7872,7873,8080,8154,8155,8156,8260,8261,8266,8291,8297,79091,79093,
    87760,91724,91732,91736,91738,91751,91753,92818,93227,94473,94616,95041,95161,95217,95795,97220,97222,97234,97237,97284,
    98013,98042,98046,98065,98209,98283,98313,98326,98403,98895,98896);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=8589934770 AND `ID` IN (
    2967,4509,7487,7789,7874,7875,7876,8123,8160,8161,8162,8268,8294,8299,65597,65601,79094,79095,79364,93062,93128,94872,
    94873,95883,95884,95885,98298,98299,98887,98888,98906);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=4294967295 AND `ID` IN (
    807,820,988,989,1290,1291,1292,1298,1533,1662,1663,1664,3023,4541,6003,6843,7741,7869,7870,8152,8230,8247,8248);
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `AllowableRaces`=12261800583900083616 AND `ID` IN (
    84205,84206,84209,95163,97413,97414);
UPDATE `quest_template` SET `AllowableRaces`=12261800583900083122 WHERE `AllowableRaces`=8589934624 AND `ID` IN (
    6126,6127,6128,6129,6130);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=6130900294268439629 AND `ID` IN (
    84151,84152,84153,84377,97883);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=146 AND `ID` IN (
    1485,1499,65593,65610);
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `AllowableRaces`=4294967304 AND `ID` IN (
    6121,6122,6123,6125);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=12261800583900083122 AND `ID` IN (
    96830,97185,98285);
UPDATE `quest_template` SET `AllowableRaces`=68 WHERE `AllowableRaces`=4 AND `ID` IN (
    5625,5626);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=65 AND `ID` IN (
    65602,65603);
UPDATE `quest_template` SET `AllowableRaces`=16 WHERE `AllowableRaces`=8589934770 AND `ID` IN (
    91858,91859);
UPDATE `quest_template` SET `AllowableRaces`=8589934752 WHERE `AllowableRaces`=8589934624 AND `ID` IN (
    31);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=18 AND `ID` IN (
    1470);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=8589934738 AND `ID` IN (
    65604);
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `AllowableRaces`=5 AND `ID` IN (
    78091);
UPDATE `quest_template` SET `AllowableRaces`=6130900294268439629 WHERE `AllowableRaces`=4294967296 AND `ID` IN (
    92481);
UPDATE `quest_template` SET `AllowableRaces`=18446744073709551615 WHERE `AllowableRaces`=4294967296 AND `ID` IN (
    94493);
