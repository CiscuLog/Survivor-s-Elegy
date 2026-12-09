advancement revoke @s only siscu:items/use/elytra_recover
# Failsafe
execute unless items entity @s armor.chest elytra run return fail
execute unless data entity @s equipment.chest.components.minecraft:custom_data.SE_data.closed_elytra run return fail

# Recover elytra 
item modify entity @s armor.chest {"type":"set_custom_data","tag":{"SE_data":{"closed_elytra":false}}}
item modify entity @s armor.chest {type:"set_components","components":{"glider":{}}}
return 1
