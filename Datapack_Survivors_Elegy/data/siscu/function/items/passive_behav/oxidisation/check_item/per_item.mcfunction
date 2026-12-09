# True if:
# - Is vanilla oxidisable item
# - Has SE custom data oxidisable:true
$execute if items entity @s $(Slot) #siscu:oxidisable_items[!custom_data] run return 1
$execute if items entity @s $(Slot) *[custom_data~{SE_data:{oxidisable:{}}}] run return 2
$execute if items entity @s $(Slot) *[custom_data~{SE_data:{oxidisable:false}}] run return 0
return fail