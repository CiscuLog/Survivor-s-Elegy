
# called as breach marker
execute unless entity @s[type=marker,tag=siscu.breach] run return fail
tag @r add siscu.potential_breach_port
execute unless entity @p[tag=siscu.potential_breach_port] run return fail

execute as @p[tag=siscu.potential_breach_port] run function siscu:technical/player_storage/init_player
execute as @p[tag=siscu.potential_breach_port] store success score success siscu.volatile run function siscu:technical/player_storage/check_field {data:"first_spawn_location"}

execute if score success siscu.volatile matches 1 run return run tag @a[tag=siscu.potential_breach_port] remove siscu.potential_breach_port

# else
execute at @s as @p[tag=siscu.potential_breach_port] run function siscu:systems/phasing/player_breach/spawn_and_store

execute as @p[tag=siscu.potential_breach_port] store success score success siscu.volatile run function siscu:technical/player_storage/check_field {data:"first_spawn_location"}
execute if score success siscu.volatile matches 0 run return run tag @a[tag=siscu.potential_breach_port] remove siscu.potential_breach_port

tag @a[tag=siscu.potential_breach_port] remove siscu.potential_breach_port
kill @s