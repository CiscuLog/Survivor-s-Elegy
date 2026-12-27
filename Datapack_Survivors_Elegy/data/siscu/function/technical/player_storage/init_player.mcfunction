
# run when joining game
function siscu:technical/player_storage/initialise

data remove storage siscu:volatile data
function siscu:technical/player_name {output:"storage siscu:volatile data.String"}
data modify storage siscu:volatile data.UUID set from entity @s UUID
execute as @s run function siscu:technical/player_storage/init_player2 with storage siscu:volatile data

#tellraw @s[gamemode=creative] [{storage:"siscu:player_storage",nbt:"players"}]
