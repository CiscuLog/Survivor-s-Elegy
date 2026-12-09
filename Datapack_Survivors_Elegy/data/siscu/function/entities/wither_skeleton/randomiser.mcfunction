# Tag the entity as checked

tag @s add siscu.skeleton_checked

execute if predicate siscu:utils/5_percent run tag @s add siscu.baby

execute at @s if predicate siscu:locations/check_nether_fortress run tag @s add siscu.player
execute at @s[tag=!siscu.player] if predicate siscu:utils/1_percent run tag @s add siscu.villager
execute at @s[tag=!siscu.villager,tag=!siscu.player] if predicate siscu:utils/75_percent run tag @s add siscu.piglin

execute as @s[tag=siscu.villager] run function siscu:entities/wither_skeleton/variants/illager
execute as @s[tag=siscu.piglin] run function siscu:entities/wither_skeleton/variants/piglin
function siscu:entities/wither_skeleton/variants/human
