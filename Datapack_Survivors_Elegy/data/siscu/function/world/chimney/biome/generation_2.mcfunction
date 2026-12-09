#particle block_marker{block_state:{id:"barrier"}}
execute unless loaded ~ ~ ~ run return fail
fillbiome ~-15 ~-4 ~-15 ~15 ~31 ~15 siscu:metamorphic_caves
execute if biome ~ ~ ~ siscu:metamorphic_caves run return 1
#particle block_marker{block_state:{id:"blue_wool"}} ~ ~2 ~