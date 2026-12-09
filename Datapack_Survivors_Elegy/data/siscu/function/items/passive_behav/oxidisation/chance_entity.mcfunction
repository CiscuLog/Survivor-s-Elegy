data merge storage siscu:volatile {String:"",String2:""}
scoreboard players set min_ox siscu.volatile 2
scoreboard players set tool_ox siscu.volatile -1
scoreboard players set shield_ox siscu.volatile -1
scoreboard players set helmet_ox siscu.volatile -1
scoreboard players set chestplate_ox siscu.volatile -1
scoreboard players set leggings_ox siscu.volatile -1
scoreboard players set boots_ox siscu.volatile -1
scoreboard players set body_ox siscu.volatile -1

# Get all ox values if said piece is copper
data merge storage siscu:volatile {data:{Slot:"weapon.mainhand"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score tool_ox siscu.volatile run data get entity @s equipment.mainhand.components."minecraft:custom_data".SE_data.Oxidation
data merge storage siscu:volatile {data:{Slot:"weapon.offhand"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score shield_ox siscu.volatile run data get entity @s equipment.offhand.components."minecraft:custom_data".SE_data.Oxidation
data merge storage siscu:volatile {data:{Slot:"armor.head"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score helmet_ox siscu.volatile run data get entity @s equipment.head.components."minecraft:custom_data".SE_data.Oxidation
data merge storage siscu:volatile {data:{Slot:"armor.chest"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score chestplate_ox siscu.volatile run data get entity @s equipment.chest.components."minecraft:custom_data".SE_data.Oxidation
data merge storage siscu:volatile {data:{Slot:"armor.legs"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score leggings_ox siscu.volatile run data get entity @s equipment.legs.components."minecraft:custom_data".SE_data.Oxidation
data merge storage siscu:volatile {data:{Slot:"armor.feet"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score boots_ox siscu.volatile run data get entity @s equipment.feet.components."minecraft:custom_data".SE_data.Oxidation
data merge storage siscu:volatile {data:{Slot:"body"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score body_ox siscu.volatile run data get entity @s equipment.body.components."minecraft:custom_data".SE_data.Oxidation

# Compare all positive ox values and get the minimum one
execute if score tool_ox siscu.volatile matches 0..2 run scoreboard players operation min_ox siscu.volatile = tool_ox siscu.volatile
execute if score shield_ox siscu.volatile matches 0..2 if score shield_ox siscu.volatile < min_ox siscu.volatile run scoreboard players operation min_ox siscu.volatile = shield_ox siscu.volatile
execute if score helmet_ox siscu.volatile matches 0..2 if score helmet_ox siscu.volatile < min_ox siscu.volatile run scoreboard players operation min_ox siscu.volatile = helmet_ox siscu.volatile
execute if score chestplate_ox siscu.volatile matches 0..2 if score chestplate_ox siscu.volatile < min_ox siscu.volatile run scoreboard players operation min_ox siscu.volatile = chestplate_ox siscu.volatile
execute if score leggings_ox siscu.volatile matches 0..2 if score leggings_ox siscu.volatile < min_ox siscu.volatile run scoreboard players operation min_ox siscu.volatile = leggings_ox siscu.volatile
execute if score boots_ox siscu.volatile matches 0..2 if score boots_ox siscu.volatile < min_ox siscu.volatile run scoreboard players operation min_ox siscu.volatile = boots_ox siscu.volatile
execute if score body_ox siscu.volatile matches 0..2 if score body_ox siscu.volatile < min_ox siscu.volatile run scoreboard players operation min_ox siscu.volatile = body_ox siscu.volatile

# Oxidise a piece if the chance succeeds
execute if score tool_ox siscu.volatile = min_ox siscu.volatile if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"weapon.mainhand",Slot_raw:"equipment.mainhand",op:"add"}
execute if score shield_ox siscu.volatile = min_ox siscu.volatile if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"weapon.offhand",Slot_raw:"equipment.offhand",op:"add"}
execute if score helmet_ox siscu.volatile = min_ox siscu.volatile if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"armor.head",Slot_raw:"equipment.head",op:"add"}
execute if score chestplate_ox siscu.volatile = min_ox siscu.volatile if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"armor.chest",Slot_raw:"equipment.chest",op:"add"}
execute if score leggings_ox siscu.volatile = min_ox siscu.volatile if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"armor.legs",Slot_raw:"equipment.legs",op:"add"}
execute if score boots_ox siscu.volatile = min_ox siscu.volatile if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"armor.feet",Slot_raw:"equipment.feet",op:"add"}
execute if score body_ox siscu.volatile = min_ox siscu.volatile if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"armor.body",Slot_raw:"equipment.body",op:"add"}
