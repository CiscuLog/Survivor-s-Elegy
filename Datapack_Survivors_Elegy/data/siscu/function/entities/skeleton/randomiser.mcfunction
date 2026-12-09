# Tag the entity as checked

tag @s add siscu.skeleton_checked

execute if predicate siscu:utils/5_percent run tag @s add siscu.baby

## Piglin skeletons
execute at @s if predicate siscu:utils/75_percent if dimension the_nether run tag @s[tag=!siscu.villager] add siscu.piglin
execute if entity @s[tag=siscu.piglin] run return run function siscu:entities/skeleton/variants/piglin

## Villager Skeletons
execute at @s if predicate siscu:utils/5_percent if dimension overworld run tag @s add siscu.villager
execute at @s if predicate siscu:locations/check_village run tag @s add siscu.villager
execute if entity @s[tag=siscu.villager] run return run function siscu:entities/skeleton/variants/villager

# Human Skeletons
function siscu:entities/skeleton/variants/human
