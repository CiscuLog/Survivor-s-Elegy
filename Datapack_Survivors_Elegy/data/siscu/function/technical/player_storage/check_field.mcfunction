
# requires {data:"data"}
data remove storage siscu:volatile player_storage
$data merge storage siscu:volatile {player_storage:{UUID:[0,0,0,0],data:"$(data)"}}
data modify storage siscu:volatile player_storage.UUID set from entity @s UUID

return run function siscu:technical/player_storage/ops/check_existence with storage siscu:volatile player_storage