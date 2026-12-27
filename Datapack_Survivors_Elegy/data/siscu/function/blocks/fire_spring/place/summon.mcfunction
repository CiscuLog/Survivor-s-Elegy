
execute align xyz positioned ~0.5 ~ ~0.5 summon item_display run function siscu:blocks/fire_spring/place/summon2

# kill spawner entity
execute unless entity @s[type=player,tag=!smithed.entity] run function siscu:world/kill_dead