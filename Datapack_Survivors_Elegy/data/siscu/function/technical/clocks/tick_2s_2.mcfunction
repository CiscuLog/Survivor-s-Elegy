
## Player Respawn ##
#execute as @a if score @s siscu.death matches 1.. at @s run function siscu:player/death/main

## Breach Ambient Effects ##
execute as @a[predicate=siscu:utils/1_percent] run function siscu:systems/phasing/particles_on_breach

## Worldgen Starters
execute as @e[type=#siscu:worldgen_starters,tag=siscu.worldgen] at @s if loaded ~ ~ ~ run function siscu:world/worldgen_entity_starters