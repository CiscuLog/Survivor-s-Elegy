
execute if loaded ~ ~ ~ unless block ~ ~-1 ~ #siscu:fire_spring_blocks run return run function siscu:blocks/fire_spring/explode
execute if score @s siscu.fire_spring >= fire_spring_limit siscu.integer run return run function siscu:blocks/fire_spring/erupt

execute if predicate siscu:utils/10_percent run particle campfire_signal_smoke ~0.1 ~0.05 ~0.1 0 0.1 0 1 0 force
execute if predicate siscu:utils/10_percent run particle campfire_signal_smoke ~-0.1 ~0.05 ~0.1 0 0.1 0 1 0 force
execute if predicate siscu:utils/10_percent run particle campfire_signal_smoke ~0.1 ~0.05 ~-0.1 0 0.1 0 1 0 force
execute if score @s siscu.fire_spring >= fire_spring_lava siscu.integer if score @s siscu.fire_spring < fire_spring_intense siscu.integer if predicate siscu:utils/10_percent run particle lava ~ ~0.01 ~ 0 0 0 0.03 1
execute if score @s siscu.fire_spring >= fire_spring_flame siscu.integer if score @s siscu.fire_spring < fire_spring_intense siscu.integer if predicate siscu:utils/25_percent run particle flame ~ ~0.1 ~ 0 0 0 0.03 1
execute if score @s siscu.fire_spring >= fire_spring_intense siscu.integer if predicate siscu:utils/50_percent run particle lava ~ ~0.1 ~ 0 0 0 0.05 2
execute if score @s siscu.fire_spring >= fire_spring_intense siscu.integer if predicate siscu:utils/50_percent run particle flame ~ ~0.1 ~ 0 0 0 0.05 2

execute if score @s siscu.fire_spring = fire_spring_limit siscu.integer run playsound minecraft:block.lava.ambient ambient @a ~ ~ ~
# sound event
execute unless score @s siscu.fire_spring = fire_spring_sound siscu.integer run return 1
playsound minecraft:block.lava.pop ambient @a ~ ~ ~
scoreboard players add @s siscu.fire_spring 1
return 1