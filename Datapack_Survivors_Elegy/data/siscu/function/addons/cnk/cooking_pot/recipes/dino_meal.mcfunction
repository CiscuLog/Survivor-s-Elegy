
# remove the ingredient
data modify storage cnk:temp cooking_pot.slot set from storage cnk:temp cooking_pot.Items[{components:{'minecraft:custom_data':{SE_data:{id:"siscu:ancient_tofu"}}}}].Slot
function cnk:recipes/remove with storage cnk:temp cooking_pot
data modify storage cnk:temp cooking_pot.slot set from storage cnk:temp cooking_pot.Items[{components:{'minecraft:custom_data':{cnk:{ingredient:{type:'dino_nugget'}}}}}].Slot
function cnk:recipes/remove with storage cnk:temp cooking_pot
data modify storage cnk:temp cooking_pot.slot set from storage cnk:temp cooking_pot.Items[{components:{'minecraft:custom_data':{cnk:{ingredient:{type:'vegetable_soup'}}}}}].Slot
function cnk:recipes/remove with storage cnk:temp cooking_pot
data modify storage cnk:temp cooking_pot.slot set from storage cnk:temp cooking_pot.Items[{components:{'minecraft:custom_data':{cnk:{ingredient:{type:'spring_salad'}}}}}].Slot
function cnk:recipes/remove with storage cnk:temp cooking_pot

# spawn meal
loot spawn ~ ~0.25 ~ loot siscu:items/food/cnk/dino_meal

# MUST be called, handles animations/sounds and reset of data
function cnk:cooking_pot/effects/finish_cooking