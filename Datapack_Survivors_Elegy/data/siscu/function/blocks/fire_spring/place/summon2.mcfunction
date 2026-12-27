tag @s add siscu.fire_spring
tag @s add smithed.entity
tag @s add smithed.strict

data merge entity @s {item:{id:"minecraft:bone",count:1b,components:{"item_model":"siscu_se:block/fire_spring"}},transformation:{scale:[1.01,1.01,1.01],translation:[0.0,-0.5,0.0],left_rotation:[0,0,0,1],right_rotation:[0,0,0,1]},start_interpolation: 0}

# fire spring counter
execute if score fire_spring_amount siscu.volatile matches 2147483647.. run scoreboard players set fire_spring_amount siscu.volatile 0
scoreboard players add fire_spring_amount siscu.volatile 1
execute store result storage siscu:volatile fire_spring_amount int 1 run scoreboard players get fire_spring_amount siscu.volatile
function siscu:blocks/fire_spring/place/set_name with storage siscu:volatile
