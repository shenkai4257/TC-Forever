-- WANTED: Blademaster Kaijo 95912 (Riverglades, Farholde Keep): live has two posters there. EG Link (wowf 70938-71139,
-- github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0) sees "WANTED!" 645166 offer only WANTED: Ghostmaw 95991 and a second
-- poster, "Wanted" 707245 (display 15, size 0.5, questgiver data 30951), offer 95912 at -9090.3 -5089.1. Ours had 645166 offer
-- both and no 707245. Template exactly as the live client has it; spawn at EG's spot, height from 645166 next to it (INFERRED,
-- the kit reads the floor there). Rows are only added while missing. Safe to run again.
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`VerifiedBuild`)
SELECT 707245,2,15,'Wanted','','','',0.5,0,30951,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `gameobject_template` WHERE `entry`=707245);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 48167000,707245,0,0,0,'0',0,0,0,-1,-9090.3,-5089.1,42.51,0,0,0,0,1,300,255,1,'',NULL,0 FROM DUAL
    WHERE NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid`=48167000) AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=707245);
DELETE FROM `gameobject_queststarter` WHERE `id`=645166 AND `quest`=95912
    AND EXISTS (SELECT 1 FROM (SELECT `id` FROM `gameobject` WHERE `id`=707245) `x`);
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) SELECT 707245,95912,71139 FROM DUAL
    WHERE NOT EXISTS (SELECT 1 FROM `gameobject_queststarter` WHERE `id`=707245 AND `quest`=95912);
