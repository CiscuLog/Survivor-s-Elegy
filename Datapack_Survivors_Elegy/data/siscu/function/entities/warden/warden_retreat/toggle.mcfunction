
scoreboard players set x siscu.volatile 0

execute store success score x siscu.volatile if score warden_retreat siscu.integer matches 1.. store result storage siscu:world config.warden_retreat int 1 run scoreboard players set warden_retreat siscu.integer 0
execute unless score x siscu.volatile matches 1 store result storage siscu:world config.warden_retreat int 1 run scoreboard players set warden_retreat siscu.integer 1

execute if score warden_retreat siscu.integer matches 1.. run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1
execute if score warden_retreat siscu.integer matches 0 run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 0.5

$function $(menu)
