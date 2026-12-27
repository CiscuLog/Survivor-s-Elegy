
# Warped Gall Wine recipe
# 1 Water bottle + 1 Warped Gall + 1 any fruit
# Takes 1 day to brew
execute \
        if score $unique_items cnk.dummy matches 3 \
        if function cnk:distiller/crafting/generic/water if score $water_count cnk.dummy matches 1 \
        if function cnk:distiller/crafting/generic/fruit \
        if data storage cnk:temp distiller.Items[{components:{"minecraft:custom_data":{SE_data:{id:"siscu:warped_gall"}}}}] \
        if function siscu:addons/cnk/distiller/liquid_check/warped_gall_wine \
        if function cnk:distiller/crafting/lock \
        run return run function siscu:addons/cnk/distiller/recipes/warped_gall_wine
