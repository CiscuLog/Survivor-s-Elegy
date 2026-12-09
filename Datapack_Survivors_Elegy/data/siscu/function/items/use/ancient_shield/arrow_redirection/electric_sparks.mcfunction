
particle electric_spark ~ ~ ~ 0 0 0 0.2 1
execute if predicate siscu:utils/10_percent at @s run particle soul_fire_flame ~ ~ ~ 0 0 0 0.01 1
execute if score @s siscu.volatile matches ..30 run return run scoreboard players add @s siscu.volatile 1

tag @s remove siscu.electric_particle
scoreboard players reset @s siscu.volatile
return fail