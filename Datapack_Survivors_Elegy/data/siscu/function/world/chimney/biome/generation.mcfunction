
execute store result storage siscu:volatile max_block_modifications int 1 run gamerule max_block_modifications
gamerule max_block_modifications 65536

execute positioned ~ ~-67 ~ unless function siscu:world/chimney/biome/generation_2 run return run function siscu:world/chimney/biome/generation_end with storage siscu:volatile
execute positioned ~ ~-35 ~ unless function siscu:world/chimney/biome/generation_2 run return run function siscu:world/chimney/biome/generation_end with storage siscu:volatile
execute positioned ~ ~-3 ~ unless function siscu:world/chimney/biome/generation_2 run return run function siscu:world/chimney/biome/generation_end with storage siscu:volatile
execute positioned ~ ~29 ~ unless function siscu:world/chimney/biome/generation_2 run return run function siscu:world/chimney/biome/generation_end with storage siscu:volatile

tag @s add siscu.chimney_generated
function siscu:world/chimney/biome/generation_end with storage siscu:volatile