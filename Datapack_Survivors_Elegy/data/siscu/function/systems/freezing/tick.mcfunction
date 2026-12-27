
execute if predicate siscu:entities/check_frozen run function siscu:systems/freezing/freeze
execute if entity @s[type=skeleton] run return run data merge entity @s {StrayConversionTime: 900}
schedule function siscu:systems/freezing/tick_schedule 1t