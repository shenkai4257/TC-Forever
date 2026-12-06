-- Divine Grace (human priest, level 10, teaches Divine Grace): the realm has all live versions but one; this puts them in one
-- group and takes away a starter that belongs to another version.
--   94773 starts and ends at High Priestess Laurena (376, Stormwind); 94774 is the Northshire/Elwynn pickup from Priestess
--   Josetta (377) to Laurena; 94775 (Laurna Morninglight 3600), 94776 (Maxan Anvol 1226), 94777 (Nara Meideros 11397) and
--   94778 (High Priest Rohan 11406) send you from elsewhere. Sources: Icy Veins WoW Forever quest pages (read 3 Dec 2026)
--   and Wowhead WoW Forever.
-- Laurena also offered 94774 (row from 2026_10_24_61), so she showed Divine Grace twice; she keeps 94773.
-- One of a set: 2026_11_06_10 gave 94774 group 94773 "so the rest joins it when added"; the others were added without it.
-- 94779 (a Darnassus version EG Link saw once) is still not on the realm: no source names its giver.
-- Safe to run again.
DELETE FROM `creature_queststarter` WHERE `id`=376 AND `quest`=94774;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=94773 WHERE `ID` IN (94773,94774,94775,94776,94777,94778) AND `ExclusiveGroup`=0;
