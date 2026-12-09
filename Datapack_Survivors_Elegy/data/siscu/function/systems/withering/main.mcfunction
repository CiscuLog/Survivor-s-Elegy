
execute if dimension the_nether run function siscu:systems/withering/advance
execute if score @s siscu.withering matches 1.. unless dimension the_nether run function siscu:systems/withering/recover
execute if entity @s[type=#siscu:withering_damage] if predicate siscu:utils/50_percent if score @s siscu.withering matches 1.. run function siscu:systems/withering/damage