
# if it's not oxidised, return
execute unless score oxidisation siscu.volatile matches 1.. run return 1

# change texture and data
data merge storage siscu:volatile {data:{Vibrations:0,Charge:0,CMD:0,Oxidation:0}}

execute if score oxidisation siscu.volatile matches 1 run advancement grant @s only siscu:minecraft/adventure/clean_ancient_shield

function siscu:items/use/ancient_shield/item_modifier/ancient_shield with storage siscu:volatile data
$function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"$(Slot)",Slot_raw:"$(Slot_raw)",op:"remove"}

# Effects
execute at @s run playsound siscu_se:item.ancient_shield.cleanse player @a ~ ~ ~ 1 1
