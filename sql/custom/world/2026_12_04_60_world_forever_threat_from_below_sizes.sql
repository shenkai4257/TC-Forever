-- Threat from Below (99049, Durotar coast): the Weapon Piece and the Strange Debris were imported at size 1.0. Live shows the
-- Weapon Piece (the trident) at 1.6 and the Strange Debris at 0.5 (live object data of builds 70790 and 70840); the Abandoned
-- Dagger is 1.0 on both sides.
UPDATE `gameobject_template` SET `size`=1.6 WHERE `entry`=693669 AND `size`=1;
UPDATE `gameobject_template` SET `size`=0.5 WHERE `entry`=693670 AND `size`=1;
