-- Second batch of VMaNGOS world fixes Turtle WoW never received: gossip, quest
-- texts, rare spawn respawn times, waypoints, duplicate mailboxes, skinning loot.
-- Same checks as 20261203120000_world.sql; spawn GUIDs were checked to name the
-- same creature here and in VMaNGOS.
-- Generated from VMaNGOS migrations by replaying them against a copy of this
-- world database. A change was kept only where every row it replaces still
-- holds a value VMaNGOS itself had at some point (so Turtle never edited it),
-- and every spell, text, creature, condition, script and loot reference it
-- adds exists here with the same meaning. Script target types were translated
-- to this core's enum. Where a migration touched creatures or quests that Turtle
-- did change, only those creatures/quests were left out (listed per section).

-- ===== VMaNGOS 20200517212603  25f2b7acf Fix completion text for quests 4297 and 4298.
UPDATE `quest_template` SET `OfferRewardText` = 'These\'ll do nicely, and if I\'m not mistaken, your little egg\'s just about ready to hatch. How does it feel? You know, you about to be a $gfather:mother;? Haha, didn\'t think ya\'d have to deal with such responsibility, now did ya?' WHERE `entry` <=> '4297';
UPDATE `quest_template` SET `OfferRewardText` = 'Here, take the egg... better you have it so it bonds to you and looks to you to be its $gdadda:momma;.$B$BCongrats, $N. You\'re a parent... kinda.' WHERE `entry` <=> '4298';

-- ===== VMaNGOS 20200716194833  d2c9bf380 Update progress text for Call of Water quest. (#746)
UPDATE `quest_template` SET `RequestItemsText` = 'Ya have the sapta, $G brotha:sista;?$B$BI know another that had trouble after defeating da corrupt water spirit--seems he waited too long and he came out of the spirit world too quick fer his taste. Hate to see dat happen to another, so I\'ll just wait here fer a bit to make sure no one else be needin\' me help.' WHERE `entry` <=> '1103';

-- ===== VMaNGOS 20201109223224  95f3d6e85 Correct gossip menu for Rwag (#853)
UPDATE `creature_template` SET `gossip_menu_id` = '141', `npc_flags` = '19' WHERE `entry` <=> '3155';
UPDATE `gossip_menu_option` SET `option_text` = 'I would like training.', `option_broadcast_text` = '2603' WHERE `menu_id` <=> '141' and `id` <=> '0';

-- ===== VMaNGOS 20210618144718  ba35193f7 Add missing fake transport check and fix middle car in deeprun tram.
UPDATE `gameobject_template` SET `data5` = '4294967295' WHERE `entry` <=> '176084';

-- ===== VMaNGOS 20210725153921  a1d225c2d Update Rare Creature Respawn Times (#1287)
-- left out 'creature', ("'1068625'",): Turtle value differs
-- left out 'creature', ("'1068626'",): Turtle value differs
-- left out 'creature', ("'1068643'",): Turtle value differs
-- left out 'creature', ("'12260'",): Turtle value differs
-- left out 'creature', ("'45749'",): Turtle value differs
-- left out 'creature', ("'1068621'",): Turtle value differs
-- left out 'creature', ("'1068620'",): Turtle value differs
-- left out 'creature', ("'1068618'",): Turtle value differs
-- left out 'creature', ("'1068619'",): Turtle value differs
-- left out 'creature', ("'1068617'",): Turtle value differs
-- left out 'creature', ("'1183498'",): Turtle value differs
-- left out 'creature', ("'1183500'",): Turtle value differs
-- left out 'creature', ("'1183499'",): Turtle value differs
-- left out 'creature', ("'90511'",): Turtle value differs
-- left out 'creature', ("'1068642'",): Turtle value differs
-- left out 'creature', ("'2582221'",): Turtle value differs
-- left out 'creature', ("'1068647'",): Turtle value differs
-- left out 'creature', ("'1068641'",): Turtle value differs
-- left out 'creature', ("'1068639'",): Turtle value differs
-- left out 'creature', ("'1068638'",): Turtle value differs
-- left out 'creature', ("'1068637'",): Turtle value differs
-- left out 'creature', ("'1068636'",): Turtle value differs
-- left out 'creature', ("'1068634'",): Turtle value differs
-- left out 'creature', ("'1068633'",): Turtle value differs
-- left out 'creature', ("'1068632'",): Turtle value differs
-- left out 'creature', ("'1068631'",): Turtle value differs
-- left out 'creature', ("'1068630'",): Turtle value differs
-- left out 'creature', ("'1068628'",): Turtle value differs
-- left out 'creature', ("'1068623'",): Turtle value differs
-- left out 'creature', ("'1068622'",): Turtle value differs
-- left out 'creature', ("'1068506'",): Turtle value differs
-- left out 'creature', ("'1068504'",): Turtle value differs
-- left out 'creature', ("'1068502'",): Turtle value differs
-- left out 'creature', ("'1068627'",): Turtle value differs
-- left out 'creature', ("'1183845'",): Turtle value differs
-- left out 'creature', ("'1183844'",): Turtle value differs
-- left out 'creature', ("'1183843'",): Turtle value differs
-- left out 'creature', ("'1183630'",): Turtle value differs
-- left out 'creature', ("'1183629'",): Turtle value differs
-- left out 'creature', ("'1183628'",): Turtle value differs
-- left out 'creature', ("'1183506'",): Turtle value differs
-- left out 'creature', ("'1183505'",): Turtle value differs
-- left out 'creature', ("'1183504'",): Turtle value differs
-- left out 'creature', ("'1183502'",): Turtle value differs
-- left out 'creature', ("'1183501'",): Turtle value differs
-- left out 'creature', ("'1183495'",): Turtle value differs
-- left out 'creature', ("'1183496'",): Turtle value differs
-- left out 'creature', ("'1183497'",): Turtle value differs
-- left out 'creature', ("'2561491'",): Turtle value differs
-- left out 'creature', ("'2568023'",): Turtle value differs
-- left out 'creature', ("'1300003'",): Turtle value differs
UPDATE `creature` SET `spawntimesecsmin` = '30600', `spawntimesecsmax` = '45000' WHERE `guid` <=> '6710';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '5126';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '5037';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '5015';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '4277';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '2470';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '3934';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '3930';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '3902';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '2938';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '3127';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '3154';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '14498';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '1577';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '17988';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '17600';
UPDATE `creature` SET `spawntimesecsmin` = '75600' WHERE `guid` <=> '17066';
UPDATE `creature` SET `spawntimesecsmin` = '37800' WHERE `guid` <=> '16973';
UPDATE `creature` SET `spawntimesecsmin` = '61200', `spawntimesecsmax` = '91800' WHERE `guid` <=> '11183';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '10872';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '10745';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '16047';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '15973';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '15970';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '32879';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '32872';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '32869';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '15839';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '9677';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '9192';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '8370';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '29981';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '29214';
UPDATE `creature` SET `spawntimesecsmin` = '30600', `spawntimesecsmax` = '45000' WHERE `guid` <=> '52010';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '52009';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '51900';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '51899';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51898';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '26179';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '26081';
UPDATE `creature` SET `spawntimesecsmin` = '5400', `spawntimesecsmax` = '9000' WHERE `guid` <=> '26055';
UPDATE `creature` SET `spawntimesecsmin` = '18000' WHERE `guid` <=> '285001';
UPDATE `creature` SET `spawntimesecsmin` = '61200', `spawntimesecsmax` = '91800' WHERE `guid` <=> '45220';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '24438';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '24434';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '7862';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51897';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '21564';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '21388';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '20939';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '20877';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '20854';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '20736';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '20685';
UPDATE `creature` SET `spawntimesecsmin` = '5400', `spawntimesecsmax` = '9000' WHERE `guid` <=> '20635';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '20614';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '20430';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '7144';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '20409';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51896';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51895';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51894';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '910';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '28459';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '28458';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '15079';
UPDATE `creature` SET `spawntimesecsmin` = '18000' WHERE `guid` <=> '160358';
UPDATE `creature` SET `spawntimesecsmin` = '61200', `spawntimesecsmax` = '91800' WHERE `guid` <=> '14033';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '6240';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '6229';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '6218';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '5469';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '49152';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51893';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '12384';
UPDATE `creature` SET `spawntimesecsmin` = '5400', `spawntimesecsmax` = '9000' WHERE `guid` <=> '12322';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51892';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51891';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51890';
UPDATE `creature` SET `spawntimesecsmin` = '5400', `spawntimesecsmax` = '9000' WHERE `guid` <=> '12218';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51889';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '51887';
UPDATE `creature` SET `spawntimesecsmin` = '30600', `spawntimesecsmax` = '45000' WHERE `guid` <=> '51885';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51883';
UPDATE `creature` SET `spawntimesecsmin` = '30600', `spawntimesecsmax` = '45000' WHERE `guid` <=> '51884';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51870';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51869';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51863';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51858';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51855';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51853';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51852';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51851';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51850';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51849';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51848';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51847';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51846';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '51845';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51844';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51843';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51842';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51839';
UPDATE `creature` SET `spawntimesecsmin` = '172800', `spawntimesecsmax` = '259200' WHERE `guid` <=> '51838';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51837';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51836';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51835';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51834';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51833';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51832';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51831';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51830';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '49058';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '45166';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '41881';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '38303';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '38089';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '38083';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '32043';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '28408';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51827';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '51825';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '80395';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '80647';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '80989';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '81107';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '81122';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '49126';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '7781';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '86154';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '86170';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '86172';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '28407';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '48345';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '48204';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '45860';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '28480';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '38975';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '31612';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '31614';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51822';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51820';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '10169';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '10195';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '10459';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '51818';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '51817';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '51816';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '51815';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '51813';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '51810';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '51809';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '51808';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '31806';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '51807';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '38936';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '42112';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '43604';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '90206';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '90207';
UPDATE `creature` SET `spawntimesecsmin` = '7200', `spawntimesecsmax` = '10800' WHERE `guid` <=> '90209';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '90212';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '90413';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '18198';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '18410';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '26125';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '49223';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '49222';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '49204';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '42141';
UPDATE `creature` SET `spawntimesecsmin` = '3600' WHERE `guid` <=> '42142';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '42143';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '42144';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '43909';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '44569';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '44864';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '45454';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '92138';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '92220';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '92657';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '93302';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '93605';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '49330';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '49764';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '49765';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '49768';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '49769';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '52725';
UPDATE `creature` SET `spawntimesecsmin` = '172800', `spawntimesecsmax` = '259200' WHERE `guid` <=> '53783';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '53933';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '61634';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '69113';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '69114';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '69115';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '69116';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '27546';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '27567';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '69117';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '69118';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '69119';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '72002';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '77480';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '82469';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '85478';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '86257';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '86600';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '86601';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '86602';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '86603';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '86604';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '86605';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '86606';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '86607';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '86625';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '86626';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '86755';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '86756';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '90782';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '90783';
UPDATE `creature` SET `spawntimesecsmin` = '30600', `spawntimesecsmax` = '45000' WHERE `guid` <=> '90785';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '91111';
UPDATE `creature` SET `spawntimesecsmin` = '30600', `spawntimesecsmax` = '45000' WHERE `guid` <=> '91113';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '91114';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '35864';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '36093';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '36519';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '37089';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '37432';
UPDATE `creature` SET `spawntimesecsmin` = '14400', `spawntimesecsmax` = '21600' WHERE `guid` <=> '37852';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '39624';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '40656';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '42304';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '42305';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '42306';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '42307';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '43119';
UPDATE `creature` SET `spawntimesecsmin` = '115200', `spawntimesecsmax` = '172800' WHERE `guid` <=> '43120';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '43125';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '43126';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '46350';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '46351';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '46352';
UPDATE `creature` SET `spawntimesecsmin` = '3600', `spawntimesecsmax` = '7200' WHERE `guid` <=> '46354';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '47536';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51679';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51681';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '51683';
UPDATE `creature` SET `spawntimesecsmin` = '172800', `spawntimesecsmax` = '259200' WHERE `guid` <=> '51862';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '83187';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '83186';
UPDATE `creature` SET `spawntimesecsmin` = '5400' WHERE `guid` <=> '83185';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '134222';
UPDATE `creature` SET `spawntimesecsmin` = '18000' WHERE `guid` <=> '285002';
UPDATE `creature` SET `spawntimesecsmin` = '18000' WHERE `guid` <=> '285003';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99118';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99119';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99120';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99121';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99122';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99123';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99124';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99125';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99126';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99127';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99128';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99129';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99130';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99131';
UPDATE `creature` SET `spawntimesecsmin` = '75600', `spawntimesecsmax` = '115200' WHERE `guid` <=> '99132';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '73370';
UPDATE `creature` SET `spawntimesecsmin` = '18000', `spawntimesecsmax` = '28800' WHERE `guid` <=> '73466';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '73874';
UPDATE `creature` SET `spawntimesecsmin` = '37800', `spawntimesecsmax` = '57600' WHERE `guid` <=> '74754';

-- ===== VMaNGOS 20210731105804  7f3845228 Add Correct Gossip to Lights Hope Creatures (#1293)
-- left out 'creature', 16115: creature_ai_events ("'1611502'",): action1_script 1611502 missing
DELETE FROM `gossip_menu` WHERE `entry` <=> '50235' and `text_id` <=> '7224';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7108' and `text_id` <=> '8365';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7118' and `text_id` <=> '8380';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7119' and `text_id` <=> '8381';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7121' and `text_id` <=> '8383';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7122' and `text_id` <=> '8384';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7112' and `text_id` <=> '8370';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7123' and `text_id` <=> '8385';
DELETE FROM `gossip_menu` WHERE `entry` <=> '7125' and `text_id` <=> '8387';
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7125', '8385', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7123', '8387', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7112', '8368', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7122', '8380', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7121', '8381', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7119', '8383', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7118', '8384', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7108', '8363', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('6074', '7224', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7138', '8400', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7110', '8367', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7136', '8399', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7137', '8398', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7113', '8371', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7114', '8372', '0', '0');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('7115', '8373', '0', '0');
DELETE FROM `gossip_menu_option` WHERE `menu_id` <=> '7107' and `id` <=> '0';
DELETE FROM `gossip_menu_option` WHERE `menu_id` <=> '7118' and `id` <=> '0';
DELETE FROM `gossip_menu_option` WHERE `menu_id` <=> '7111' and `id` <=> '0';
DELETE FROM `gossip_menu_option` WHERE `menu_id` <=> '7123' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `action_menu_id` = '6074' WHERE `menu_id` <=> '50234' and `id` <=> '1';
UPDATE `gossip_menu_option` SET `action_menu_id` = '7108', `condition_id` = '74' WHERE `menu_id` <=> '7099' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `option_text` = 'What? Bonescythe?', `option_broadcast_text` = '12007', `action_menu_id` = '7120', `box_text` = NULL WHERE `menu_id` <=> '7121' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `action_menu_id` = '7119' WHERE `menu_id` <=> '7120' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `option_text` = 'Hey wait, Gadgetzan has a disco?', `option_broadcast_text` = '12011', `action_menu_id` = '7118', `box_text` = NULL WHERE `menu_id` <=> '7119' and `id` <=> '0';
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7122', '0', '0', 'So what brings you to Light\'s Hope?', '12005', '1', '1', '7121', '0', '0', '0', '0', NULL, '0', '0');
UPDATE `gossip_menu_option` SET `action_menu_id` = '7122', `condition_id` = '74' WHERE `menu_id` <=> '7101' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `action_menu_id` = '7112', `condition_id` = '74' WHERE `menu_id` <=> '7102' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `action_menu_id` = '7123' WHERE `menu_id` <=> '7124' and `id` <=> '0';
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7108', '0', '0', 'Continue please.', '4432', '1', '1', '7107', '0', '0', '0', '0', NULL, '0', '0');
UPDATE `gossip_menu_option` SET `action_menu_id` = '7125', `condition_id` = '74' WHERE `menu_id` <=> '7104' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `option_broadcast_text` = '11835' WHERE `menu_id` <=> '7054' and `id` <=> '0';
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7112', '0', '0', 'Continue please.', '4432', '1', '1', '7111', '0', '0', '0', '0', NULL, '0', '0');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7125', '0', '0', 'Are these lands not beyond healing? They look pretty beat up.', '12017', '1', '1', '7124', '0', '0', '0', '0', NULL, '0', '0');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7098', '0', '0', 'Tell me about faith, Father.', '12045', '1', '1', '7138', '0', '0', '0', '0', NULL, '0', '74');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7097', '0', '0', 'What is Redemption armor?', '11976', '1', '1', '7110', '0', '0', '0', '0', NULL, '0', '74');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7105', '0', '0', 'What is Plagueheart armor?', '12041', '1', '1', '7137', '0', '0', '0', '0', NULL, '0', '74');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7137', '1', '0', 'I also seek such power.', '12043', '1', '1', '7136', '0', '0', '0', '0', NULL, '0', '0');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7173', '5', '0', 'Tell me about dungeons I could explore.', '9882', '1', '1', '6025', '0', '0', '0', '0', NULL, '0', '0');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7103', '0', '0', 'What brings a tauren to the Plaguelands?', '11983', '1', '1', '7113', '0', '0', '0', '0', NULL, '0', '74');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7113', '0', '0', 'Continue please.', '11985', '1', '1', '7114', '0', '0', '0', '0', NULL, '0', '0');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7114', '0', '0', 'Continue please.', '11985', '1', '1', '7115', '0', '0', '0', '0', NULL, '0', '0');
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`) VALUES ('7219', '0', '1', 'Show me your wares, Wilhelm.', '12274', '3', '4', '0', '0', '0', '0', '0', NULL, '0', '0');
INSERT INTO `npc_text` (`ID`, `BroadcastTextID0`, `Probability0`, `BroadcastTextID1`, `Probability1`, `BroadcastTextID2`, `Probability2`, `BroadcastTextID3`, `Probability3`, `BroadcastTextID4`, `Probability4`, `BroadcastTextID5`, `Probability5`, `BroadcastTextID6`, `Probability6`, `BroadcastTextID7`, `Probability7`) VALUES ('8371', '11984', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `npc_text` (`ID`, `BroadcastTextID0`, `Probability0`, `BroadcastTextID1`, `Probability1`, `BroadcastTextID2`, `Probability2`, `BroadcastTextID3`, `Probability3`, `BroadcastTextID4`, `Probability4`, `BroadcastTextID5`, `Probability5`, `BroadcastTextID6`, `Probability6`, `BroadcastTextID7`, `Probability7`) VALUES ('8372', '11986', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `npc_text` (`ID`, `BroadcastTextID0`, `Probability0`, `BroadcastTextID1`, `Probability1`, `BroadcastTextID2`, `Probability2`, `BroadcastTextID3`, `Probability3`, `BroadcastTextID4`, `Probability4`, `BroadcastTextID5`, `Probability5`, `BroadcastTextID6`, `Probability6`, `BroadcastTextID7`, `Probability7`) VALUES ('8373', '11987', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0');

-- ===== VMaNGOS 20211202160230  c5af56a23 Update Goblin and Gnome Engineer Gossips (#1404)
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('1469', '2133', '0', '1367');
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('1468', '2134', '0', '1368');
UPDATE `gossip_menu_option` SET `option_text` = 'Access secret goblin engineering schemata!', `option_broadcast_text` = '4551' WHERE `menu_id` <=> '1469' and `id` <=> '0';
UPDATE `gossip_menu_option` SET `option_text` = 'Access secret goblin engineering schemata!', `option_broadcast_text` = '4553' WHERE `menu_id` <=> '1465' and `id` <=> '0';

-- ===== VMaNGOS 20221216203924  6641bd6b6 Remove Duplicate Mailboxes (#1739)
-- left out 'gameobject', ("'7197'",): Turtle value differs
-- left out 'gameobject', ("'7848'",): Turtle value differs
-- left out 'gameobject', ("'7999'",): Turtle value differs
-- left out 'gameobject', ("'32540'",): Turtle value differs
-- left out 'gameobject', ("'29365'",): Turtle value differs
-- left out 'gameobject', ("'42497'",): Turtle value differs
-- left out 'gameobject', ("'17424'",): Turtle value differs
-- left out 'gameobject', ("'17022'",): Turtle value differs
-- left out 'gameobject', ("'14131'",): Turtle value differs
-- left out 'gameobject', ("'44775'",): Turtle value differs
-- left out 'gameobject', ("'33370'",): Turtle value differs
-- left out 'gameobject', ("'15866'",): Turtle value differs
-- left out 'gameobject', ("'16510'",): Turtle value differs
-- left out 'gameobject', ("'16541'",): Turtle value differs
-- left out 'gameobject', ("'13770'",): Turtle value differs
-- left out 'gameobject', ("'11824'",): Turtle value differs
-- left out 'gameobject', ("'26784'",): Turtle value differs
-- left out 'gameobject', ("'12634'",): Turtle value differs
-- left out 'gameobject', ("'33339'",): Turtle value differs
-- left out 'gameobject', ("'32101'",): Turtle value differs
-- left out 'gameobject', ("'46048'",): Turtle value differs
-- left out 'gameobject', ("'47829'",): Turtle value differs
-- left out 'gameobject', ("'48629'",): Turtle value differs
-- left out 'gameobject', ("'48996'",): Turtle value differs
-- left out 'gameobject', ("'49532'",): Turtle value differs
-- left out 'gameobject', ("'49947'",): Turtle value differs
-- left out 'gameobject', ("'50044'",): Turtle value differs
-- left out 'gameobject', ("'21841'",): Turtle value differs
-- left out 'gameobject', ("'22201'",): Turtle value differs
-- left out 'gameobject', ("'24846'",): Turtle value differs
-- left out 'gameobject', ("'25478'",): Turtle value differs
-- left out 'gameobject', ("'27594'",): Turtle value differs
-- left out 'gameobject', ("'72611'",): Turtle value differs
DELETE FROM `gameobject` WHERE `guid` <=> '47458';
DELETE FROM `gameobject` WHERE `guid` <=> '8382';
DELETE FROM `gameobject` WHERE `guid` <=> '44987';
DELETE FROM `gameobject` WHERE `guid` <=> '49531';
DELETE FROM `gameobject` WHERE `guid` <=> '29704';
DELETE FROM `gameobject` WHERE `guid` <=> '73671';

-- ===== VMaNGOS 20230314050619  192f63e7f Add better waypoints for some mobs in Desolace.
UPDATE `creature_movement` SET `position_x` = '-1879.78', `position_y` = '646.323', `position_z` = '107.364', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '26';
UPDATE `creature_movement` SET `position_x` = '-1899.61', `position_y` = '642.185', `position_z` = '107.364', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '25';
UPDATE `creature_movement` SET `position_x` = '-1905.11', `position_y` = '643.078', `position_z` = '107.371', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '24';
UPDATE `creature_movement` SET `position_x` = '-1914.94', `position_y` = '641.09', `position_z` = '107.483', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '23';
UPDATE `creature_movement` SET `position_x` = '-1906.14', `position_y` = '628.597', `position_z` = '108.235', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '22';
UPDATE `creature_movement` SET `position_x` = '-1903.37', `position_y` = '610.912', `position_z` = '110.641', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '21';
UPDATE `creature_movement` SET `position_x` = '-1893.99', `position_y` = '605.323', `position_z` = '111.459', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '20';
UPDATE `creature_movement` SET `position_x` = '-1906.37', `position_y` = '615.537', `position_z` = '108.527', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '19';
UPDATE `creature_movement` SET `position_x` = '-1909.16', `position_y` = '635.039', `position_z` = '108.262', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '18';
UPDATE `creature_movement` SET `position_x` = '-1913.21', `position_y` = '644.393', `position_z` = '107.381', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '17';
UPDATE `creature_movement` SET `position_x` = '-1897.37', `position_y` = '642.652', `position_z` = '107.364', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '16';
UPDATE `creature_movement` SET `position_x` = '-1870.37', `position_y` = '650.063', `position_z` = '107.343', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '15';
UPDATE `creature_movement` SET `position_x` = '-1860.51', `position_y` = '653.042', `position_z` = '107.299', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '14';
UPDATE `creature_movement` SET `position_x` = '-1860.13', `position_y` = '633.216', `position_z` = '107.378', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '13';
UPDATE `creature_movement` SET `position_x` = '-1857.05', `position_y` = '666.788', `position_z` = '107.191', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '12';
UPDATE `creature_movement` SET `position_x` = '-1853.11', `position_y` = '678.194', `position_z` = '107.466', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '11';
UPDATE `creature_movement` SET `position_x` = '-1842.47', `position_y` = '699.99', `position_z` = '108.345', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '10';
UPDATE `creature_movement` SET `position_x` = '-1834.42', `position_y` = '718.55', `position_z` = '108.135', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '9';
UPDATE `creature_movement` SET `position_x` = '-1827.29', `position_y` = '737.371', `position_z` = '108.893', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '8';
UPDATE `creature_movement` SET `position_x` = '-1824.62', `position_y` = '753.237', `position_z` = '110.32', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '7';
UPDATE `creature_movement` SET `position_x` = '-1829', `position_y` = '731.416', `position_z` = '108.741', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '6';
UPDATE `creature_movement` SET `position_x` = '-1836.89', `position_y` = '712.759', `position_z` = '108.224', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '5';
UPDATE `creature_movement` SET `position_x` = '-1846.88', `position_y` = '690.653', `position_z` = '108.507', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '4';
UPDATE `creature_movement` SET `position_x` = '-1855.51', `position_y` = '672.489', `position_z` = '107.241', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '3';
UPDATE `creature_movement` SET `position_x` = '-1858.2', `position_y` = '660.731', `position_z` = '107.163', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '2';
UPDATE `creature_movement` SET `position_x` = '-1860.32', `position_y` = '635.18', `position_z` = '107.364', `orientation` = '100' WHERE `id` <=> '27932' and `point` <=> '1';
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '1', '-2002.51', '673.277', '112.728', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '2', '-2024.04', '665.218', '117.895', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '3', '-2028.93', '652.797', '118.969', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '4', '-2026.13', '614.329', '129.833', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '5', '-2026.26', '603.491', '135.188', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '6', '-2016.72', '585.562', '146.595', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '7', '-1996.65', '564.511', '165.022', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '8', '-2013.33', '581.285', '150.461', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '9', '-2025.24', '597.736', '137.93', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '10', '-2026.07', '608.035', '132.386', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '11', '-2029.42', '646.069', '119.743', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '12', '-2027.27', '661.274', '120.728', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '13', '-2012.67', '670.375', '114.288', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '14', '-1985.5', '675.351', '109.767', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '15', '-1976.01', '664.126', '107.381', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '16', '-1965.05', '647.179', '107.622', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '17', '-1945.11', '634.565', '107.572', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '18', '-1958.2', '643.646', '107.568', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '19', '-1957.95', '654.086', '107.404', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '20', '-1951', '668.615', '107.836', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '21', '-1935.45', '674.947', '109.533', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '22', '-1943.09', '674.198', '108.733', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '23', '-1955.46', '660.513', '107.405', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '24', '-1959.32', '649.051', '107.465', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '25', '-1943.41', '634.142', '107.48', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '26', '-1957.37', '640.276', '107.962', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '27', '-1970.27', '655.148', '107.299', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27929', '28', '-1980.98', '672.205', '108.783', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27932', '27', '-1862.26', '655.776', '107.295', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '1', '-1871.52', '937.52', '90.6892', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '2', '-1887.93', '948.895', '91.9299', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '3', '-1897.04', '928.527', '100.304', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '4', '-1901.75', '908.485', '111.834', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '5', '-1896.97', '896.945', '114.777', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '6', '-1890.19', '881.655', '121.684', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '7', '-1872.05', '874.874', '119.306', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '8', '-1838.05', '861.539', '97.4977', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '9', '-1830.58', '860.958', '94.8815', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '10', '-1825.87', '855.958', '94.9584', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '11', '-1819.23', '844.942', '95.5405', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '12', '-1817.58', '823.877', '102.937', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '13', '-1796.09', '809.128', '103.074', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '14', '-1748.7', '813.959', '101.245', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '15', '-1725.05', '825.586', '96.8414', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '16', '-1683.14', '833.861', '95.0866', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '17', '-1661.74', '836.185', '95.2523', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '18', '-1636.02', '853.506', '91.3718', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '19', '-1614.3', '837.757', '100.769', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '20', '-1597.29', '826.893', '111.999', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '21', '-1610.89', '835.258', '102.564', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '22', '-1632.21', '852.165', '92.1563', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '23', '-1655.14', '838.731', '95.0233', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '24', '-1675.7', '834.882', '94.9905', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '25', '-1720.71', '827.001', '96.2679', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '26', '-1744.35', '815.198', '100.565', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '27', '-1791.98', '807.858', '102.944', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '28', '-1815.5', '820.283', '103.098', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '29', '-1817.7', '841.089', '95.4243', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '30', '-1822.44', '849.697', '96.028', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '31', '-1827.12', '858.77', '94.6908', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '32', '-1833.6', '861.008', '95.4984', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '33', '-1868.12', '873.696', '116.667', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '34', '-1887.04', '878.592', '122.502', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '35', '-1893.92', '890.665', '116.741', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '36', '-1901.14', '904.323', '113.158', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '37', '-1898.63', '922.737', '103.698', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '38', '-1890.76', '948.396', '92.3263', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '39', '-1872.95', '940.874', '90.7473', '100', '0', '0', '0', '0');
INSERT INTO `creature_movement` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`, `straight_path`) VALUES ('27113', '40', '-1875.83', '911.294', '93.9645', '100', '0', '0', '0', '0');

-- ===== VMaNGOS 20240617091747  6071de645 Add missing skinning loot to various creatures.
-- left out 'skinning_loot_template', 11357: Turtle value differs
-- left out 'skinning_loot_template', 11583: Turtle value differs
-- left out 'skinning_loot_template', 12496: Turtle value differs
-- left out 'skinning_loot_template', 2759: Turtle value differs
-- left out 'skinning_loot_template', 5314: Turtle value differs
-- left out 'skinning_loot_template', 5762: Turtle value differs
-- left out 'skinning_loot_template', 8138: Turtle value differs
-- left out 'skinning_loot_template', 8926: Turtle value differs
-- left out 'skinning_loot_template', 9701: Turtle value differs
-- left out 'creature', 119: Turtle value differs
-- left out 'creature', 8927: Turtle value differs
-- left out 'creature', 8928: Turtle value differs
-- left out 'creature', 10258: Turtle value differs
-- left out 'creature', 10683: Turtle value differs
-- left out 'creature', 10981: Turtle value differs
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('119', '2934', '60', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('119', '2318', '40', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('8927', '4304', '70', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('8927', '8170', '25', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('8927', '8169', '5', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('8928', '4304', '70', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('8928', '8170', '25', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('8928', '8169', '5', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10258', '8170', '55', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10258', '15416', '25', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10258', '8165', '10', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10258', '8171', '5', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10258', '4304', '5', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10683', '8170', '55', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10683', '15416', '25', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10683', '8165', '10', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10683', '8171', '5', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10683', '4304', '5', '1', '1', '2', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10981', '4304', '72', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10981', '8170', '20', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10981', '8169', '5', '1', '1', '1', '0');
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`) VALUES ('10981', '8368', '3', '1', '1', '1', '0');

-- ===== VMaNGOS 20240828201652  ce50f98c9 Fix gossip of Xizk Goodstitch.
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES ('2685', '3357', '0', '0');
UPDATE `gossip_menu` SET `condition_id` = '67' WHERE `entry` <=> '2685' and `text_id` <=> '3358';

