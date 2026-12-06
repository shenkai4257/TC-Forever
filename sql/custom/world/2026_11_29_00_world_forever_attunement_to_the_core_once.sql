-- Attunement to the Core: Lothos Riftwaker 14387 offered both versions, 7848 (VMaNGOS) and 7487 (added 2026_11_13_91 from
-- forever-db, which lists 7487 at him on live), so a player could take and finish the attunement twice. They are one quest:
-- an exclusive group lets a player take only one of them. Discord БудьМужиком 11-28 (row 456). Safe to run more than once.
INSERT INTO `quest_template_addon` (`ID`,`ExclusiveGroup`) VALUES (7487,7487),(7848,7487) ON DUPLICATE KEY UPDATE `ExclusiveGroup`=7487;
