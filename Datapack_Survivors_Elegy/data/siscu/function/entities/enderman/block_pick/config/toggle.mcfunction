
scoreboard players set x siscu.volatile 0

execute store success score x siscu.volatile if score enderman_block_pick_enabled siscu.integer matches 1.. store result storage siscu:world config.enderman_block_pick_enabled int 1 run scoreboard players set enderman_block_pick_enabled siscu.integer 0
execute unless score x siscu.volatile matches 1 store result storage siscu:world config.enderman_block_pick_enabled int 1 run scoreboard players set enderman_block_pick_enabled siscu.integer 1

execute if score enderman_block_pick_enabled siscu.integer matches 1.. run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1
execute if score enderman_block_pick_enabled siscu.integer matches 0 run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 0.5

$function $(menu)
