
execute if entity @s[advancements={siscu:items/generate_loot/main={pillager_outpost=true}}] run function siscu:blocks/loot_blocks/technical/start {loot_table:"pillager_outpost"}
execute if entity @s[advancements={siscu:items/generate_loot/main={stronghold_library=true}}] run function siscu:blocks/loot_blocks/technical/start {loot_table:"stronghold_library"}
execute if entity @s[advancements={siscu:items/generate_loot/main={phage_arrow=true}}] run function siscu:blocks/loot_blocks/technical/start {loot_table:"phage_arrow"}

advancement revoke @s from siscu:items/generate_loot/main