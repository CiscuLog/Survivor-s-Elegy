
execute if entity @s[tag=siscu.baby] run return run function siscu:entities/skeleton/variants/human_baby

execute unless predicate siscu:entities/skeleton_is_riding run loot replace entity @s weapon loot siscu:entities/skeleton/skeleton_weapons
execute if predicate siscu:utils/10_percent run loot replace entity @s weapon.offhand loot siscu:entities/skeleton/skeleton_shields