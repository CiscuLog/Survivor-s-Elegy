
data remove storage siscu:volatile data
$data merge storage siscu:volatile {data:{Slot:"$(Slot)",Charge:0}}
$execute store result score charge siscu.volatile run data get entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.Charge
execute if score charge siscu.volatile matches 512.. run return 0
execute store result storage siscu:volatile data.Charge int 1 run scoreboard players add charge siscu.volatile 3
function siscu:items/passive_behav/charge/charge/item_modifier/set_charge with storage siscu:volatile data
function siscu:items/passive_behav/charge/charge/item_modifier/charge_lore with storage siscu:volatile data