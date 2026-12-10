
data merge storage siscu:volatile {data:{entity:"drowned",data:{}}}
data modify storage siscu:volatile data.data set from entity @s
data remove storage siscu:volatile data.data.UUID
# reset drowning
data modify storage siscu:volatile data.data.DrownedConversionTime set value -1

execute if entity @s[type=husk] run data modify storage siscu:volatile data.entity set value "zombie"
execute if entity @s[type=#siscu:frostbite] run data modify storage siscu:volatile data.entity set value "zombie"

execute if entity @s[type=husk] run playsound entity.husk.converted_to_zombie hostile @a
execute if entity @s[type=#siscu:frostbite] run playsound entity.frostbite.converted_to_zombie hostile @a
execute if entity @s[type=!husk,type=!#siscu:frostbite] run playsound entity.zombie.converted_to_drowned hostile @a

execute anchored eyes run particle bubble_column_up ~ ~1 ~ 0.3 0.7 0.3 0 10

function siscu:entities/generic/transformation/main with storage siscu:volatile data
data remove storage siscu:volatile data
function siscu:world/kill_dead
