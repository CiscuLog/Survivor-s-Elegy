
execute at @s run playsound minecraft:entity.enderman.teleport ambient @a[tag=!siscu.blind_to_this] ~ ~ ~ 1 0.75
execute at @s run particle dragon_breath ~ ~1 ~ 0 0.25 0 0.05 10 normal @a[tag=!siscu.blind_to_this]

function siscu:systems/phasing/particles_on_breach
