
# requires {endpoint:"endpoint_path",data:"data"}
data remove storage siscu:volatile player_storage.data
$data merge storage siscu:volatile {player_storage:{data:{UUID:[0,0,0,0],endpoint:"$(endpoint)",data:"$(data)"}}}
data modify storage siscu:volatile player_storage.data.UUID set from entity @s UUID

execute store success score get_field siscu.volatile run function siscu:technical/player_storage/ops/get_field with storage siscu:volatile player_storage.data

execute if score get_field siscu.volatile matches 1 run return 1
return fail