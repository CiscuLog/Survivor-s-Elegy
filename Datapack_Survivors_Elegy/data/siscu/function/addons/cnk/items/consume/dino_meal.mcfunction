## CNK content ##
advancement revoke @s only siscu:items/cnk/consume/dino_meal

# HP
function siscu:items/consume/ancient_tofu/increase_hp {score:1200}
function siscu:items/consume/ancient_tofu/increase_hp {score:1190}
function siscu:items/consume/ancient_tofu/increase_hp {score:1180}
execute if entity @n[type=minecraft:item_display, predicate=cnk:feast_enhancer, distance=..16] run function siscu:items/consume/ancient_tofu/increase_hp {score:1170}

# apply effects
function siscu:items/consume/ancient_tofu/decrease_boost_2

schedule function siscu:items/consume/ancient_tofu/decrease_boost 1s
