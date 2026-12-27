
# Reload if the pack has not loaded for some reason
execute unless data storage siscu:world pack_version run function siscu:technical/load/load

## first_login is set by this player, not by the load function
# First Day Check #
execute store result score Day siscu.day run time query day repetition
execute unless data storage siscu:world {first_login:1} if score Day siscu.day matches 0 run function siscu:world/day_features/day_set_morning
# Give Config Book
execute unless data storage siscu:world {first_login:1} run loot give @s loot siscu:items/operator_utilities/config
execute unless data storage siscu:world {first_login:1} run data modify storage siscu:world first_login set value 1
#execute if entity @s[tag=!siscu.breach_spawned] run function siscu:world/day_features/announce_day
function siscu:technical/player_storage/init_player

# Give Pamphlet
loot give @s loot siscu:items/tools/pamphlet

# Summon breach #
execute as @n[tag=!siscu.breach_spawned] run function siscu:systems/phasing/player_breach/spawn_and_store

function siscu:systems/warped_food/increase_macro {poisoning:19,withering:-10}