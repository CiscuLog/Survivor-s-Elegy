
# Player ticking functions
execute as @a at @s run function siscu:player/tick

# Load balancer
scoreboard players add tick siscu.balancer 1
execute if score tick siscu.balancer matches 20.. run scoreboard players set tick siscu.balancer 0

# Timers
scoreboard players add tick_2 siscu.timers 1
execute if score tick_2 siscu.timers matches 4.. run scoreboard players set tick_2 siscu.timers 0
scoreboard players add tick_4 siscu.timers 1
execute if score tick_4 siscu.timers matches 4.. run scoreboard players set tick_4 siscu.timers 0
scoreboard players add tick_6 siscu.timers 1
execute if score tick_6 siscu.timers matches 6.. run scoreboard players set tick_6 siscu.timers 0


execute as @e[type=interaction,tag=siscu.broth_cauldron] at @s if loaded ~ ~ ~ run function siscu:blocks/broth_cauldron/tick

execute as @e[type=arrow,tag=!siscu.entity_checked] at @s run function siscu:entities/arrow/main

execute if score tick_4 siscu.timers matches 0 as @e[type=item_display,tag=siscu.fire_spring] at @s if loaded ~ ~ ~ run function siscu:blocks/fire_spring/clock_4t

execute if score tick_6 siscu.timers matches 0 as @e[type=interaction,tag=siscu.sculk_plantoid] at @s if loaded ~ ~ ~ run function siscu:blocks/sculk_plantoid/clock_6t

# Flags
execute if score .someone_sneaks siscu.grass_stealth matches 1.. if score tick_2 siscu.timers matches 0 unless function siscu:player/grass_stealth/tick run scoreboard players set .someone_sneaks siscu.grass_stealth 0
execute if score .trident_exists siscu.volatile matches 1.. if score tick_4 siscu.timers matches 1 unless function siscu:entities/trident/tick run scoreboard players set .trident_exists siscu.volatile 0