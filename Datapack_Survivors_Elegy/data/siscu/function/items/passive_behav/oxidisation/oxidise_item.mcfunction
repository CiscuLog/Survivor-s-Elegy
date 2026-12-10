
# Main oxidisation function. Requires:
# {Slot, Slot_raw, op (scoreboard operation)}

# Setup Storage
$data merge storage siscu:volatile {data:{Slot:"$(Slot)",Slot_raw:"$(Slot_raw)"}}

# Return if it cannot oxidise
execute unless function siscu:items/passive_behav/oxidisation/check_item/main run return fail
execute if function #siscu:items/interrupts_oxidisation run return 1

# Update vanilla item's data
$execute if items entity @s $(Slot) #siscu:oxidisable_items[!custom_data~{SE_data:{oxidisable:{}}}] run function siscu:items/passive_behav/oxidisation/setup_vanilla_item with storage siscu:volatile data

# Increase Oxidation value
$execute store result score ox_stage siscu.volatile run data get entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.Oxidation
$execute store result storage siscu:volatile data.Oxidation int 1 run scoreboard players $(op) ox_stage siscu.volatile 1
execute if score ox_stage siscu.volatile matches ..-1 run return 2
execute if score ox_stage siscu.volatile matches 4.. run return 3

# early return
$execute unless data entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.oxidisable.item_names[3] run return fail
$execute unless data entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.oxidisable.item_models[3] run return fail
$execute if items entity @s $(Slot) *[equippable,custom_data~{SE_data:{oxidisable:{armor_assets:[]}}}] unless data entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.oxidisable.armor_assets[3] run return fail

# Change Oxidation value
function siscu:items/passive_behav/oxidisation/item_modifier/oxidisation with storage siscu:volatile data
function siscu:items/passive_behav/oxidisation/set_item_model with storage siscu:volatile data
function siscu:items/passive_behav/oxidisation/set_item_name with storage siscu:volatile data

## Armor model
# Return if it cannot be worn
$execute unless items entity @s $(Slot) *[equippable] run return 0
$execute if items entity @s $(Slot) *[blocks_attacks] run return 0
$execute unless data entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.oxidisable.armor_assets[3] run return 0
# Update minecraft:equippable component
data merge storage siscu:volatile {data:{Slot_component:"head",armor_asset:"copper",armor_sound:"item.armor.equip_generic"}}
function siscu:items/passive_behav/oxidisation/item_slots with storage siscu:volatile data
$execute if data entity @s $(Slot_raw).components.minecraft:custom_data.SE_data.oxidisable.armor_sound run data modify storage siscu:volatile data.armor_sound set from entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.oxidisable.armor_sound
function siscu:items/passive_behav/oxidisation/set_armor_asset with storage siscu:volatile data
