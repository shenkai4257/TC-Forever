-- Thamarian 12656 at the Auberdine docks (gossip 4308, npc_text 5480, BroadcastText 8106) still gave the old text: the west
-- dock to Azuremyst Isle and the south dock to Stormwind Harbor (Discord, Mansen 11-25). The boats here are different. From
-- the boats' stops in TaxiPathNode (71139), measured from Thamarian (6494, 802):
--   Moonspray 176244 (path 293) docks at 6594, 760, the north dock, to Rut'theran Village.
--   The Bravery 176310 (path 11167) docks at 6406, 823, the south dock, to Menethil Harbor and Southshore.
--   Mistbound 656308 (path 11616) docks at 6548, 942, the west dock at the end of the pier, to Stormwind Harbor.
-- The client has no record 8106, so this row is what players see; the hotfix_data row makes cached clients fetch it again.
-- hotfix_data id 2106872. Safe to run again.
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`VerifiedBuild`) VALUES
(8106,'On the northern dock, you can board a ship that will carry you to Rut''theran Village and Darnassus.  From the southern dock, The Bravery sails to Menethil Harbor and Southshore.  The dock to the west, at the end of the pier, leads across the Great Sea to Stormwind Harbor. Safe journeys to you!','',0,0,0,65,71139)
ON DUPLICATE KEY UPDATE `Text`=VALUES(`Text`), `VerifiedBuild`=VALUES(`VerifiedBuild`);
DELETE FROM `hotfix_data` WHERE `Id` = 2106872;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2106872,1398106872,35137211,8106,1,0);
