
execute if entity @s[tag=siscu.baby] run return run function siscu:entities/skeleton/variants/villager_baby

execute unless predicate siscu:entities/skeleton_is_riding run loot replace entity @s weapon loot siscu:entities/skeleton/villager_skeleton_weapons
loot replace entity @s armor.head loot siscu:entities/skeleton/villager_skeleton_heads_natural
data merge entity @s {drop_chances:{head:0.0}}