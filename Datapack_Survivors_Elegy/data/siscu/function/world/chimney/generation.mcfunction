
execute if entity @s[tag=siscu.chimney_generated] run return 0

execute unless loaded ~ ~ ~ run return fail
execute unless data entity @s data.old_biome run data merge entity @s {data:{old_biome:"basalt_deltas"}}
execute if biome ~ ~ ~ #siscu:incendium/ash_barrens run data merge entity @s {data:{old_biome:"incendium:ash_barrens"}}
execute if biome ~ ~ ~ #siscu:incendium/volcanic_deltas run data merge entity @s {data:{old_biome:"incendium:volcanic_deltas"}}

function siscu:world/chimney/biome/generation