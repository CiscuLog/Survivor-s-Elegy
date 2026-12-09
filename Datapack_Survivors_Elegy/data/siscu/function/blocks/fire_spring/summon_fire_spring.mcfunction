
execute align xyz run summon minecraft:item_display ~0.5 ~ ~0.5 {Tags:["smithed.entity","smithed.strict","siscu.fire_spring"],item:{id:"minecraft:bone",count:1b,components:{"item_model":"siscu_se:block/fire_spring"}},transformation:{scale:[1.01,1.01,1.01],translation:[0.0,-0.5,0.0],left_rotation:[0,0,0,1],right_rotation:[0,0,0,1]},start_interpolation: 0}

# fire spring counter
execute if score fire_spring_amount siscu.volatile matches 2147483647.. run scoreboard players set fire_spring_amount siscu.volatile 0
scoreboard players add fire_spring_amount siscu.volatile 1
execute store result storage siscu:volatile fire_spring_amount int 1 run scoreboard players get fire_spring_amount siscu.volatile
execute as @e[tag=siscu.fire_spring] unless score @s siscu.fire_spring matches 0.. run function siscu:blocks/fire_spring/set_name with storage siscu:volatile

execute unless entity @s[type=player] run function siscu:world/kill_dead