advancement revoke @s only siscu:entities/player_join_back
scoreboard players set @s siscu.left_game 0

tellraw @s {translate:"text.siscu.blank","fallback":"⚠ Missing Resource Pack! ⚠",color:"red"}

function siscu:technical/player_storage/init_player

# Tags
tag @s remove siscu.fisherman

# Triggers
scoreboard players enable @s siscu.spam_lectern_dismiss

# Flags
execute if score @s siscu.grass_stealth matches 1.. run scoreboard players set .someone_sneaks siscu.grass_stealth 1

# functions
function siscu:technical/clear_advancements
schedule function siscu:entities/mirage_display/empty_effects 40t append
schedule function siscu:items/consume/ancient_tofu/decrease_boost 1s

tag @s add siscu.blind_to_this
execute at @s run function siscu:systems/phasing/player_respawn
tag @s remove siscu.blind_to_this