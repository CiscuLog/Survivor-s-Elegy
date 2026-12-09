data merge entity @s {drop_chances:{head:0.0}}
item replace entity @s armor.head with bone[item_model="siscu_se:baby_skull_withered"]
item replace entity @s[tag=siscu.piglin] armor.head with bone[item_model="siscu_se:baby_skull_piglin_withered"]
item replace entity @s[tag=siscu.villager] armor.head with bone[item_model="siscu_se:baby_skull_villager_withered"]
attribute @s minecraft:scale base set 0.5

function siscu:entities/generic/baby_undead_modifications
loot replace entity @s weapon.mainhand loot siscu:entities/piglin/baby_piglin_weapons
data merge entity @s {drop_chances:{mainhand:0.0}}