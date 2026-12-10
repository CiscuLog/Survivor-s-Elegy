
# Get all ox values if said piece is copper
data merge storage siscu:volatile {data:{Slot:"contents"}}
execute if function siscu:items/passive_behav/oxidisation/check_item/main store result score tool_ox siscu.volatile run data get entity @s Item.components."minecraft:custom_data".SE_data.Oxidation

execute if block ^ ^ ^-1 honeycomb_block run return fail

# Oxidise a piece if chance succeeds
execute if predicate siscu:random/oxidisation_chance run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"contents",Slot_raw:"Item",op:"add"}

