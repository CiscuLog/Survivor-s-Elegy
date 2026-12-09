
advancement revoke @s only siscu:items/update/unset_compass

execute if items entity @s weapon.mainhand *[custom_data~{SE_data:{unset:true}}] run function siscu:items/use/custom_compass/main {Slot:"weapon.mainhand",Slot_raw:"SelectedItem"}
execute if items entity @s weapon.offhand *[custom_data~{SE_data:{unset:true}}] run function siscu:items/use/custom_compass/main {Slot:"weapon.offhand",Slot_raw:"equipment.offhand"}