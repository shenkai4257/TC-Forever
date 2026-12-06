-- The Dying God 96321 and A Fitting End 96435 give their start item on accept (Faintly Glowing Staff 273845, Warlock Bones 273296),
-- but had no quest_template_addon row, so ProvidedItemCount was 0 and the server logged "StartItem ... ProvidedItemCount = 0, set to
-- 1 but need fix in DB" (dev run of snf1203b, 3 Dec). Live gives one of each (the capture shows one item pushed on accept), as our
-- 96131 already has. Rows already there keep everything else; only ProvidedItemCount is set. Safe to run again.
INSERT INTO `quest_template_addon` (`ID`,`ProvidedItemCount`) VALUES (96321,1),(96435,1)
  ON DUPLICATE KEY UPDATE `ProvidedItemCount`=1;
