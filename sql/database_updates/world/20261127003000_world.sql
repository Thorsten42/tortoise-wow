-- Stand the Alah'Thalas Sentinel guid 2581365 on the east end of Windrunner Pier.
-- The base data seats it at z 10.3143, 5.8 yards above the pier deck (z 4.48
-- where it stands); every other Sentinel along the pier sits at z 3.7 to 4.8.
-- Clients that draw an idle unit at its server height show it standing in the
-- air.
UPDATE `creature`
SET `position_z`=4.48
WHERE `guid`=2581365 AND `id`=61771 AND `map`=0;
