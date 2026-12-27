advancement revoke @s only siscu:items/cnk/consume/warped_gall_wine

# starts at base poisoning and withering recovery of 7 and 5
# adds 7 minutes of withering recovery per year
# adds 7 minutes of warped poisoning per year

function cnk:drinks/aging_wine

execute if score $year cnk.dummy matches 10.. run advancement grant @s only siscu:minecraft/cnk/warped_gall_wine

scoreboard players set x siscu.volatile 0
scoreboard players operation x siscu.volatile = $year cnk.dummy
scoreboard players add x siscu.volatile 1

data merge storage cnk:temp {wine:{poisoning:0,withering:0}}
scoreboard players set $poisoning siscu.volatile 7
scoreboard players set $withering siscu.volatile 5
execute store result storage cnk:temp wine.poisoning int 1 run scoreboard players operation $poisoning siscu.volatile *= x siscu.volatile
execute store result storage cnk:temp wine.withering int -1 run scoreboard players operation $withering siscu.volatile *= x siscu.volatile

execute at @s run function siscu:addons/cnk/drinks/warped_gall_wine/effect/effect with storage cnk:temp wine

scoreboard players reset $poisoning siscu.volatile
scoreboard players reset $withering siscu.volatile