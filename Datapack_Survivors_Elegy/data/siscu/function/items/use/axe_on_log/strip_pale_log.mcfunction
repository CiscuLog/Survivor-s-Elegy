
advancement revoke @s only siscu:items/use/axe_on_pale_log

# 1% chance
execute unless predicate siscu:utils/1_percent run return 0

# give resin
# check 5 blocks in front of the player, in increases of 0.1 blocks
execute store result score ray siscu.volatile run attribute @s block_interaction_range get 10
execute at @s anchored eyes rotated as @s positioned ^ ^ ^0.2 run function siscu:items/use/axe_on_log/raycast_strip_pale_log
