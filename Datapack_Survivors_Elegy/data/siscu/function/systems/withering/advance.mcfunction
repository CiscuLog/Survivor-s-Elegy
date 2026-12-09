execute if biome ~ ~ ~ #siscu:warped_biomes run return 0

execute if predicate siscu:entities/is_wearing_stray_armor run return run function siscu:systems/withering/stray_armor/effects
execute if items entity @s armor.* #siscu:withering_protective_armor if function siscu:systems/withering/protective_armor run return fail

# add-on tag for interrupting withering
execute if function #siscu:world/withering_interrupt run return fail

# advance withering
scoreboard players add @s siscu.withering 1
execute at @s[type=#siscu:withering_damage] if biome ~ ~ ~ siscu:withered_grounds if predicate siscu:utils/50_percent run scoreboard players add @s siscu.withering 1
