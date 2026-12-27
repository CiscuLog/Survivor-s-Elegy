
# assume it's called by the player itself

data remove storage siscu:volatile player_storage.data
$data merge storage siscu:volatile {player_storage:{data:$(data),UUID:[0,0,0,0]}}
data modify storage siscu:volatile player_storage.UUID set from entity @s UUID

function siscu:technical/player_storage/ops/store_data with storage siscu:volatile player_storage
data remove storage siscu:volatile player_storage.data