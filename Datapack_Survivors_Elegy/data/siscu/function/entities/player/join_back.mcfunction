advancement revoke @s only siscu:entities/player_join_back
scoreboard players set @s siscu.left_game 0
# rp message
#title @s reset
#title @s times 20 200 100
#title @s title ""
#title @s subtitle {translate:"text.siscu.blank","fallback":"⚠ Missing Resource Pack! ⚠",color:"red"}
tellraw @s {translate:"text.siscu.blank","fallback":"⚠ Missing Resource Pack! ⚠",color:"red"}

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

execute at @s run function siscu:systems/phasing/player_respawn