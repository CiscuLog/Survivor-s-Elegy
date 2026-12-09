
execute unless data entity @s {Item:{id:"minecraft:painting"}} run return run tag @s remove siscu.painting
function siscu:world/paintings/correct_rotation
data modify storage siscu:volatile data.variant set from entity @s Item.components."minecraft:painting/variant"
execute at @s run function siscu:world/paintings/macro with storage siscu:volatile data
data remove storage siscu:volatile data
kill @s
