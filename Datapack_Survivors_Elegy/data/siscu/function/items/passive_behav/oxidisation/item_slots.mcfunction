
$execute if data entity @s $(Slot_raw).components."minecraft:equippable".slot run return run data modify storage siscu:volatile data.Slot_component set from entity @s $(Slot_raw).components."minecraft:equippable".slot

$execute if items entity @s $(Slot) copper_helmet run return run data merge storage siscu:volatile {data:{Slot_component:"head"}}
$execute if items entity @s $(Slot) copper_chestplate run return run data merge storage siscu:volatile {data:{Slot_component:"chest"}}
$execute if items entity @s $(Slot) copper_leggings run return run data merge storage siscu:volatile {data:{Slot_component:"legs"}}
$execute if items entity @s $(Slot) copper_boots run return run data merge storage siscu:volatile {data:{Slot_component:"feet"}}

$execute if items entity @s $(Slot) copper_horse_armor run return run data merge storage siscu:volatile {data:{Slot_component:"body"}}
$execute if items entity @s $(Slot) copper_nautilus_armor run return run data merge storage siscu:volatile {data:{Slot_component:"body"}}