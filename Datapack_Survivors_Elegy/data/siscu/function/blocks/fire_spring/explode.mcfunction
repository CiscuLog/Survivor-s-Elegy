advancement grant @e[type=player,distance=..20] only siscu:minecraft/nether/fire_spring
execute at @s run particle lava ~ ~-0.5 ~ 0 0 0 0.5 30 force
execute at @s run particle flame ~ ~-0.5 ~ 0 0 0 0.5 100 force
execute at @s run particle explosion_emitter
execute at @s run playsound minecraft:entity.blaze.death ambient @a ~ ~ ~

#summon creeper ~ ~ ~ {ignited:true,Fuse:0,CustomName:'{"translate":"entity.siscu.fire_spring"}',Tags:["smithed.entity","siscu.creeper_checked"],Invulnerable:1b}
summon armor_stand ~ ~ ~ {Invisible:true,equipment:{body:{id:"poisonous_potato",count:1,components:{enchantments:{"siscu:fire_spring_burst":1}}}}}

return run kill @s