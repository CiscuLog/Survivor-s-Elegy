
# not respawned yet
execute if entity @s[tag=!siscu.dead_player] run function siscu:player/death/main
execute store result score @s siscu.entity_health run data get entity @s Health
execute unless score @s siscu.entity_health matches 1.. run return 0

# else
tag @s remove siscu.dead_player
scoreboard players set @s siscu.death 0

# Death coordinates
execute unless score death_message siscu.integer matches 0 run function siscu:player/death_message/main with entity @s LastDeathLocation
execute at @s run function siscu:systems/phasing/player_respawn
