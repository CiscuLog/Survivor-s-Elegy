
execute if biome ~ ~ ~ #siscu:warped_biomes run return fail
execute if score @s siscu.warped_food matches 1.. run scoreboard players remove @s siscu.warped_food 1
execute if score @s siscu.warped_food matches ..-1 run scoreboard players set @s siscu.warped_food 0
