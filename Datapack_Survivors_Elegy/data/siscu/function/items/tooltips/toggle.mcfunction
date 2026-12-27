
scoreboard players set x siscu.volatile 0
execute store result score x siscu.volatile run data get storage siscu:world active_tooltips
scoreboard players add x siscu.volatile 1
execute if score x siscu.volatile matches 2.. run scoreboard players set x siscu.volatile 0
execute store result storage siscu:world active_tooltips int 1 run scoreboard players get x siscu.volatile

execute if score x siscu.volatile matches 1.. run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1
execute if score x siscu.volatile matches 0 run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 0.5

$function $(menu)
