
advancement revoke @s only siscu:items/update/unset_compass

data remove storage siscu:volatile data
$data merge storage siscu:volatile {data:{Slot:"$(Slot)",name_component:"item_name",count:1}}


$data modify storage siscu:volatile data.name set from entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.name
$execute if items entity @s $(Slot) *[custom_name] run data modify storage siscu:volatile data.name_component set value "custom_name"
$execute if items entity @s $(Slot) *[custom_name] run data modify storage siscu:volatile data.name set from entity @s $(Slot_raw).components."minecraft:custom_name".translate
$data modify storage siscu:volatile data.model set from entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.model

$data modify storage siscu:volatile data.lore set from entity @s $(Slot_raw).components."minecraft:lore"
data remove storage siscu:volatile data.lore[0]
$data modify storage siscu:volatile data.id set from entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.id
$data modify storage siscu:volatile data.count set from entity @s $(Slot_raw).count

$data modify storage siscu:volatile data.dimension set from entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.dimension
$execute store result storage siscu:volatile data.x int 1 run data get entity @s $(Slot_raw).components."minecraft:map_decorations".+.x 1
$execute store result storage siscu:volatile data.z int 1 run data get entity @s $(Slot_raw).components."minecraft:map_decorations".+.z 1

function siscu:items/use/custom_compass/macro with storage siscu:volatile data

playsound item.lodestone_compass.lock
execute at @s run particle crit ~ ~1 ~ 0.5 0.5 0.5 0 5