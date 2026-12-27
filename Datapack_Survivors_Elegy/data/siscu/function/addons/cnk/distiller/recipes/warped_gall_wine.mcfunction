
# Function that runs when it finishes distilling

# Remove water
function cnk:recipes/distiller/generic/water
# Remove fruit
function cnk:recipes/distiller/generic/fruit
# Remove Gall
data modify storage cnk:temp distiller.slot set from storage cnk:temp distiller.Items[{components:{"minecraft:custom_data":{SE_data:{id:"siscu:warped_gall"}}}}].Slot
function cnk:recipes/remove with storage cnk:temp distiller

# Wine color
data modify storage cnk:temp distiller.color set value 3240812
data modify storage cnk:temp distiller.callback set value "siscu:addons/cnk/distiller/drinks/warped_gall_wine/main"
data modify storage cnk:temp distiller.liquid set value "warped_gall_wine"

# Animations
function cnk:distiller/crafting/finish_distilling
function siscu:addons/cnk/distiller/pouring_particles {particle:{type:"entity_effect",color: -13536404},basin_duration:100}