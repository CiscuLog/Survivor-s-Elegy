
# Give Wine to the player. CNK handled
$loot $(give_or_spawn) loot {"pools":[{"rolls":1,entries:[{"type":"minecraft:loot_table","value":"siscu:items/food/cnk/warped_gall_wine",modifier:["cnk:wine_age/set_lore","cnk:wine_age/set_data"]}]}]}
execute as @n[type=minecraft:interaction, tag=cnk.basin_interaction, nbt={interaction: {}}, distance=..20] at @s on vehicle if score @s cnk.level matches ..1 run kill @n[type=area_effect_cloud,tag=siscu.basin_particles] 
execute as @n[type=minecraft:interaction, tag=cnk.basin_interaction, nbt={interaction: {}}, distance=..20] at @s run particle entity_effect{color:-13536404} ~ ~0.3 ~ 0.2 0 0.2 0 8