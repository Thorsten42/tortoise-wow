-- Follow-up to 20261203120000_world.sql and 20261203120100_world.sql (VMaNGOS backport),
-- after the world server's startup log was checked against the rows those files changed.

-- VMaNGOS 20240117173840 replaced the prerequisite of Shard of a Felhound (4962) and
-- Shard of an Infernal (4963) with RequiredCondition 1799, but the condition comes from
-- VMaNGOS 20211127183758, which was not ported: both quests had no requirement at all.
-- Condition type 9 (CONDITION_QUESTTAKEN, value2 1 = accepted and incomplete) has the
-- same meaning here: the quests need Fragments of the Orb of Orahil (1799) accepted and incomplete.
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`) VALUES (1799, 9, 1799, 1, 0, 0, 0);

-- VMaNGOS 20251227015702 (Guard Slip'kik not buffing players when frozen) changed script
-- 573300, but here gossip menu 5733 still uses the older id 2 for the same cast.
-- Move the fix (cast flag 2, CF_TRIGGERED) to script 2 and drop the unused copy.
UPDATE `gossip_scripts` SET `datalong2`=2 WHERE `id`=2 AND `command`=15 AND `datalong`=22820;
DELETE FROM `gossip_scripts` WHERE `id`=573300;

-- VMaNGOS 20260729132723 rewrote the Zandalar Enforcer waypoint script 1491102, which
-- nothing here uses (no waypoints for creature 14911).
DELETE FROM `creature_movement_scripts` WHERE `id`=1491102;

-- Quest item and skinning loot rows the backport added to loot entries no creature or
-- object here uses (mostly VMaNGOS's unused/test creatures that Tortoise does not have;
-- Anvilrage Overseer 8889 uses Turtle's shared loot 2000397 instead).

DELETE FROM `creature_loot_template` WHERE `entry`=201 AND `item`=2378;
DELETE FROM `creature_loot_template` WHERE `entry`=200 AND `item`=2378;
DELETE FROM `creature_loot_template` WHERE `entry`=566 AND `item`=725;
DELETE FROM `creature_loot_template` WHERE `entry`=567 AND `item`=725;
DELETE FROM `creature_loot_template` WHERE `entry`=725 AND `item`=2378;
DELETE FROM `creature_loot_template` WHERE `entry`=1066 AND `item`=5233;
DELETE FROM `creature_loot_template` WHERE `entry`=1067 AND `item`=725;
DELETE FROM `creature_loot_template` WHERE `entry`=1541 AND `item`=2859;
DELETE FROM `creature_loot_template` WHERE `entry`=1810 AND `item`=20610;
DELETE FROM `creature_loot_template` WHERE `entry`=1810 AND `item`=20611;
DELETE FROM `creature_loot_template` WHERE `entry`=1811 AND `item`=20610;
DELETE FROM `creature_loot_template` WHERE `entry`=1811 AND `item`=20611;
DELETE FROM `creature_loot_template` WHERE `entry`=1979 AND `item`=750;
DELETE FROM `creature_loot_template` WHERE `entry`=1980 AND `item`=750;
DELETE FROM `creature_loot_template` WHERE `entry`=1987 AND `item`=5166;
DELETE FROM `creature_loot_template` WHERE `entry`=1990 AND `item`=3297;
DELETE FROM `creature_loot_template` WHERE `entry`=2741 AND `item`=4616;
DELETE FROM `creature_loot_template` WHERE `entry`=2889 AND `item`=4610;
DELETE FROM `creature_loot_template` WHERE `entry`=2889 AND `item`=5797;
DELETE FROM `creature_loot_template` WHERE `entry`=2890 AND `item`=4610;
DELETE FROM `creature_loot_template` WHERE `entry`=2890 AND `item`=5797;
DELETE FROM `creature_loot_template` WHERE `entry`=2891 AND `item`=5797;
DELETE FROM `creature_loot_template` WHERE `entry`=3259 AND `item`=5085;
DELETE FROM `creature_loot_template` WHERE `entry`=3262 AND `item`=5085;
DELETE FROM `creature_loot_template` WHERE `entry`=3642 AND `item`=6443;
DELETE FROM `creature_loot_template` WHERE `entry`=4439 AND `item`=5825;
DELETE FROM `creature_loot_template` WHERE `entry`=4683 AND `item`=6252;
DELETE FROM `creature_loot_template` WHERE `entry`=4703 AND `item`=7271;
DELETE FROM `creature_loot_template` WHERE `entry`=4704 AND `item`=6067;
DELETE FROM `creature_loot_template` WHERE `entry`=4704 AND `item`=6074;
DELETE FROM `creature_loot_template` WHERE `entry`=4717 AND `item`=15881;
DELETE FROM `creature_loot_template` WHERE `entry`=4862 AND `item`=7679;
DELETE FROM `creature_loot_template` WHERE `entry`=5059 AND `item`=6067;
DELETE FROM `creature_loot_template` WHERE `entry`=5264 AND `item`=6259;
DELETE FROM `creature_loot_template` WHERE `entry`=5315 AND `item`=21148;
DELETE FROM `creature_loot_template` WHERE `entry`=5825 AND `item`=6767;
DELETE FROM `creature_loot_template` WHERE `entry`=5868 AND `item`=5797;
DELETE FROM `creature_loot_template` WHERE `entry`=6214 AND `item`=9309;
DELETE FROM `creature_loot_template` WHERE `entry`=7270 AND `item`=9523;
DELETE FROM `creature_loot_template` WHERE `entry`=7896 AND `item`=20021;
DELETE FROM `creature_loot_template` WHERE `entry`=8889 AND `item`=11468;
DELETE FROM `creature_loot_template` WHERE `entry`=10236 AND `item`=6067;
DELETE FROM `creature_loot_template` WHERE `entry`=10237 AND `item`=6067;
DELETE FROM `creature_loot_template` WHERE `entry`=10238 AND `item`=6067;
DELETE FROM `creature_loot_template` WHERE `entry`=10239 AND `item`=6067;
DELETE FROM `creature_loot_template` WHERE `entry`=10402 AND `item`=13174;
DELETE FROM `creature_loot_template` WHERE `entry`=10403 AND `item`=13174;
DELETE FROM `creature_loot_template` WHERE `entry`=10404 AND `item`=13174;
DELETE FROM `creature_loot_template` WHERE `entry`=10898 AND `item`=22138;
DELETE FROM `creature_loot_template` WHERE `entry`=11468 AND `item`=22224;
DELETE FROM `creature_loot_template` WHERE `entry`=11474 AND `item`=22224;
DELETE FROM `creature_loot_template` WHERE `entry`=11597 AND `item`=6249;
DELETE FROM `creature_loot_template` WHERE `entry`=11597 AND `item`=7271;
DELETE FROM `creature_loot_template` WHERE `entry`=11779 AND `item`=17756;
DELETE FROM `creature_loot_template` WHERE `entry`=12177 AND `item`=17684;
DELETE FROM `creature_loot_template` WHERE `entry`=14406 AND `item`=7271;
DELETE FROM `creature_loot_template` WHERE `entry`=15121 AND `item`=14619;
DELETE FROM `gameobject_loot_template` WHERE `entry`=1711 AND `item`=3744;
DELETE FROM `gameobject_loot_template` WHERE `entry`=3081 AND `item`=5570;
DELETE FROM `gameobject_loot_template` WHERE `entry`=4766 AND `item`=7569;
DELETE FROM `gameobject_loot_template` WHERE `entry`=4767 AND `item`=7568;
DELETE FROM `skinning_loot_template` WHERE `entry`=119 AND `item`=2934;
DELETE FROM `skinning_loot_template` WHERE `entry`=119 AND `item`=2318;
DELETE FROM `skinning_loot_template` WHERE `entry`=8927 AND `item`=4304;
DELETE FROM `skinning_loot_template` WHERE `entry`=8927 AND `item`=8170;
DELETE FROM `skinning_loot_template` WHERE `entry`=8927 AND `item`=8169;
DELETE FROM `skinning_loot_template` WHERE `entry`=8928 AND `item`=4304;
DELETE FROM `skinning_loot_template` WHERE `entry`=8928 AND `item`=8170;
DELETE FROM `skinning_loot_template` WHERE `entry`=8928 AND `item`=8169;
DELETE FROM `skinning_loot_template` WHERE `entry`=10258 AND `item`=8170;
DELETE FROM `skinning_loot_template` WHERE `entry`=10258 AND `item`=15416;
DELETE FROM `skinning_loot_template` WHERE `entry`=10258 AND `item`=8165;
DELETE FROM `skinning_loot_template` WHERE `entry`=10258 AND `item`=8171;
DELETE FROM `skinning_loot_template` WHERE `entry`=10258 AND `item`=4304;
DELETE FROM `skinning_loot_template` WHERE `entry`=10683 AND `item`=8170;
DELETE FROM `skinning_loot_template` WHERE `entry`=10683 AND `item`=15416;
DELETE FROM `skinning_loot_template` WHERE `entry`=10683 AND `item`=8165;
DELETE FROM `skinning_loot_template` WHERE `entry`=10683 AND `item`=8171;
DELETE FROM `skinning_loot_template` WHERE `entry`=10683 AND `item`=4304;
DELETE FROM `skinning_loot_template` WHERE `entry`=10981 AND `item`=4304;
DELETE FROM `skinning_loot_template` WHERE `entry`=10981 AND `item`=8170;
DELETE FROM `skinning_loot_template` WHERE `entry`=10981 AND `item`=8169;
DELETE FROM `skinning_loot_template` WHERE `entry`=10981 AND `item`=8368;
