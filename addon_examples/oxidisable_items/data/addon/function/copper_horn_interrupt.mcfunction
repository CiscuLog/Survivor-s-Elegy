
# This function is an example for conditions that will interrupt the item oxidisation
# it must return 1 to prompt the interruption
# the function is called from the function tag #siscu:items/interrupts_oxidisation, so it must be included in its list

# For example, don't oxidise if the player is standing on a honey or honeycomb block
execute at @s if block ~ ~-1 ~ honey_block run return 1
execute at @s if block ~ ~-1 ~ honeycomb_block run return 1

# Returning fail will allow the item to proceed oxidising.
return fail