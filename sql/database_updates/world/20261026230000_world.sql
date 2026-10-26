-- Let the Teldrassil Timberling guid 49499 wander again, as in VMaNGOS and
-- CMaNGOS. The Tortoise base data moves it 28 yards onto the wandering 49493 at
-- 9531.26, 712.729 and makes it idle (wander_distance 0, movement_type 0), so it
-- stands still. VMaNGOS db_latest (db-4641790) and CMaNGOS classic-db (z2815)
-- both spawn it at 9549.59, 690.513, 1264.92 with wander_distance 5 and random
-- movement; orientation and respawn times already match.
UPDATE `creature`
SET `position_x`=9549.59, `position_y`=690.513, `position_z`=1264.92,
    `orientation`=2.11989, `wander_distance`=5, `movement_type`=1
WHERE `guid`=49499 AND `id`=2022;
