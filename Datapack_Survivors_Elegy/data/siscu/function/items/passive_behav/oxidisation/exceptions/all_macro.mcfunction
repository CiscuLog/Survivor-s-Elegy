
# don't oxidise if it's an ancient shield or any body copper armor for mobs
# most of those are as placeholders until the module for each item is fully fleshed out
$execute if items entity @s $(Slot) copper_horse_armor[!custom_data] run return 1
$execute if items entity @s $(Slot) copper_nautilus_armor[!custom_data] run return 1
return fail