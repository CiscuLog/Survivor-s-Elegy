execute align xyz positioned ~.5 ~.1 ~.5 if entity @n[tag=siscu.sculk_plantoid,distance=..0.5] run return fail

execute align xyz positioned ~.5 ~.1 ~.5 run summon item_display ~ ~ ~ {Tags:["smithed.entity","smithed.strict","siscu.block","siscu.sculk_plantoid"],item:{id:"minecraft:leather",count:1,components:{"item_model":"siscu_se:sculk_plantoid_block"}},transformation:{translation:[0.0,1.65,0.0],left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],scale:[1,1,1]},interpolation_duration:1,start_interpolation:0}
execute align xyz positioned ~.5 ~.1 ~.5 run summon interaction ~ ~ ~ {Tags:["smithed.entity","smithed.strict","siscu.block","siscu.sculk_plantoid"],width:0.8, height:1.5, response:1b,data:{Xp:0,BloomingStage:0}}
