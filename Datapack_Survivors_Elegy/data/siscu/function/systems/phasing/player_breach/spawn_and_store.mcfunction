
execute if entity @s[tag=!siscu.breach_spawned] run function siscu:world/end_travel

function siscu:technical/player_storage/init_player

execute store success score x siscu.volatile run function siscu:technical/player_storage/check_field {data:"first_spawn_location"}
execute if score x siscu.volatile matches 1 run return fail

data remove storage siscu:volatile data
function siscu:technical/operations/get_block_location {endpoint:"storage siscu:volatile data.first_spawn_location"}

function siscu:technical/player_storage/store_data with storage siscu:volatile

execute if entity @s[tag=!siscu.breach_spawned] run function siscu:world/end_travel
tag @s add siscu.breach_spawned