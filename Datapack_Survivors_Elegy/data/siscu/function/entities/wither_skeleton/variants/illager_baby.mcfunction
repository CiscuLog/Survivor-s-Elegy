
execute unless items entity @s weapon.mainhand *[custom_data] run item replace entity @s weapon.mainhand with air
execute unless items entity @s weapon.offhand *[custom_data] run item replace entity @s weapon.offhand with air
item replace entity @s armor.* with air

function siscu:entities/wither_skeleton/baby_skeleton

data merge entity @s {drop_chances:{mainhand:0.0}}