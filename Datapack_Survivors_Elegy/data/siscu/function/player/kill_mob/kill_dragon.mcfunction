advancement revoke @s only siscu:entities/kill_dragon
execute at @s run advancement grant @a[distance=..200] only minecraft:end/kill_dragon
execute at @s if data storage siscu:world {dragon_slayer: "null"} run function siscu:player/kill_mob/kill_dragon_first