
advancement revoke @s only siscu:items/use/ancient_shield_block

data remove storage siscu:volatile data
execute if predicate siscu:items/ancient_shield_mainhand run return run function siscu:items/use/ancient_shield/add_charge {Slot:"weapon.mainhand",Slot_raw:"SelectedItem"}
execute if predicate siscu:items/ancient_shield_offhand run return run function siscu:items/use/ancient_shield/add_charge {Slot:"weapon.offhand",Slot_raw:"equipment.offhand"}
