# the cooking pot has its recipe functions split up based on the number of unique items in the pot, mainly for performance reasons
# - #cnk:tags/function/recipes/cooking_pot/2.json

# Dino meal
execute if data storage cnk:temp cooking_pot.Items[{components:{"minecraft:custom_data":{SE_data:{id:"siscu:ancient_tofu"}}}}] \
        if data storage cnk:temp cooking_pot.Items[{components:{"minecraft:custom_data":{cnk:{ingredient:{type:"dino_nugget"}}}}}] \
        if data storage cnk:temp cooking_pot.Items[{components:{"minecraft:custom_data":{cnk:{ingredient:{type:"vegetable_soup"}}}}}] \
        if data storage cnk:temp cooking_pot.Items[{components:{"minecraft:custom_data":{cnk:{ingredient:{type:"spring_salad"}}}}}] \
        if function cnk:cooking_pot/crafting/lock \
        run return run function siscu:addons/cnk/cooking_pot/recipes/dino_meal
