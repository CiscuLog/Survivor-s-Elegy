
function siscu:entities/skeleton/baby_skeleton

item replace entity @s weapon.* with air
execute unless predicate siscu:entities/skeleton_is_riding if predicate siscu:utils/25_percent run loot replace entity @s weapon loot siscu:entities/skeleton/baby_skeleton_weapons

data merge entity @s {drop_chances:{mainhand:0.0}}