
execute if entity @s[tag=siscu.baby] run return run function siscu:entities/wither_skeleton/variants/human_baby

loot replace entity @s weapon loot siscu:entities/wither_skeleton/wither_skeleton_player_weapons
loot replace entity @s weapon.offhand loot siscu:entities/wither_skeleton/wither_skeleton_player_shields

loot replace entity @s armor.head loot siscu:entities/wither_skeleton/wither_skeleton_helmets
loot replace entity @s armor.chest loot siscu:entities/wither_skeleton/wither_skeleton_chestplates
loot replace entity @s armor.legs loot siscu:entities/wither_skeleton/wither_skeleton_leggings
loot replace entity @s armor.feet loot siscu:entities/wither_skeleton/wither_skeleton_boots