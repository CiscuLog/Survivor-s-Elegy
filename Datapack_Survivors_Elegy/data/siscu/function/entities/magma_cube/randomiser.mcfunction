
tag @s add siscu.magma_cube_checked

execute if predicate siscu:utils/10_percent if biome ~ ~ ~ #siscu:fire_spring_biomes if block ~ ~-1 ~ #siscu:fire_spring_blocks unless entity @e[tag=siscu.fire_spring,distance=..16] unless entity @p[distance=..16] if score fire_springs_enabled siscu.integer matches 1 run return run function siscu:blocks/fire_spring/summon_fire_spring
