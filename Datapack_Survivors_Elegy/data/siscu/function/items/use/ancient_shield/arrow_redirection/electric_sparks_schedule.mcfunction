
execute as @e[type=#siscu:deflectable_projectiles,tag=siscu.electric_particle] at @s if function siscu:items/use/ancient_shield/arrow_redirection/electric_sparks run schedule function siscu:items/use/ancient_shield/arrow_redirection/electric_sparks_schedule 1t
