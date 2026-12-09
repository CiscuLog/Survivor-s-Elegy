
$data merge storage siscu:volatile {data:{Slot:"$(Slot)",Slot_raw:"$(Slot_raw)"}}

# update data of old shields for oxidation compatibility
$execute unless data entity @s $(Slot_raw).components."minecraft:custom_data".SE_data.oxidisable run item modify entity @s $(Slot) {type:"set_custom_data",tag:{SE_data:{oxidisable:{translation_prefix: "item.siscu.", item:"ancient_shield", item_models: ["siscu_se:ancient_shield/base","siscu_se:ancient_shield/base_exposed","siscu_se:ancient_shield/base_weathered","siscu_se:ancient_shield/base_oxidised"]}}}}

function siscu:items/use/ancient_shield/get_data with storage siscu:volatile data

# if it has max charge, return and clean
execute if score charges siscu.volatile matches 6.. run return run function siscu:items/use/ancient_shield/clean_shield with storage siscu:volatile data

# else, calculate
scoreboard players add vibrations siscu.volatile 1
execute if score vibrations siscu.volatile > vibrations_max siscu.integer run scoreboard players add charges siscu.volatile 1
execute if score vibrations siscu.volatile > vibrations_max siscu.integer run scoreboard players set vibrations siscu.volatile 0
scoreboard players operation CMD siscu.volatile = charges siscu.volatile
execute if score vibrations siscu.volatile matches 0 run playsound siscu_se:item.ancient_shield.charge_up ambient @a ~ ~ ~ 1 2

execute store result storage siscu:volatile data.Vibrations byte 1 run scoreboard players get vibrations siscu.volatile
execute store result storage siscu:volatile data.Charge byte 1 run scoreboard players get charges siscu.volatile
execute store result storage siscu:volatile data.CMD int 1 run scoreboard players get CMD siscu.volatile

function siscu:items/use/ancient_shield/item_modifier/ancient_shield with storage siscu:volatile data

# Effects
execute positioned ~ ~1 ~ run particle minecraft:electric_spark ^ ^ ^0.9 0.1 0.3 0.1 0.1 5 normal
# charging up playsound
scoreboard players set x siscu.volatile 60
scoreboard players operation x siscu.volatile *= vibrations siscu.volatile
scoreboard players operation x siscu.volatile /= vibrations_max siscu.integer
execute store result storage siscu:volatile data.x float 0.01 run scoreboard players add x siscu.volatile 80

function siscu:items/use/ancient_shield/vibration_sound with storage siscu:volatile data
