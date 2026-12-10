

data merge storage siscu:volatile {data:{entity:"frostbite",data:{}}}
data modify storage siscu:volatile data.data set from entity @s
data remove storage siscu:volatile data.data.UUID
# reset freezing
data modify storage siscu:volatile data.data.FrostbiteConversionTime set value -1

execute if entity @s[type=husk] run data modify storage siscu:volatile data.entity set value "zombie"
execute if entity @s[type=drowned] run data modify storage siscu:volatile data.entity set value "zombie"

execute if entity @s[type=husk] run playsound minecraft:entity.husk.converted_to_zombie hostile @a
execute if entity @s[type=drowned] run playsound minecraft:entity.drowned.converted_to_zombie hostile @a
execute if entity @s[type=!husk,type=!drowned] run playsound minecraft:entity.zombie.converted_to_frostbite hostile @a

execute anchored eyes run particle freezing ~ ~-1 ~ 0.3 0.7 0.3 0 10

function siscu:entities/generic/transformation/main with storage siscu:volatile data
data remove storage siscu:volatile data
function siscu:world/kill_dead
