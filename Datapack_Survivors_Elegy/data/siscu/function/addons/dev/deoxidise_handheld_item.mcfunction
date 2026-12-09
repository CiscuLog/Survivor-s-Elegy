
data merge storage siscu:volatile {data:{Slot:"weapon.mainhand",Slot_raw:"SelectedItem"}}
execute store success score success siscu.volatile store result score x siscu.volatile run function siscu:items/passive_behav/oxidisation/check_item/main
execute if score success siscu.volatile matches 0 run return run tellraw @s [{text:"Item can't deoxidise: unoxidisable",color:"red"}]
execute if score x siscu.volatile matches 0 run return run tellraw @s [{text:"Item can't deoxidise: \"minecraft:custom_data\".SE_data.{ oxidisable: false }",color:"red"}]

scoreboard players set tool_ox siscu.volatile 0
execute store result score tool_ox siscu.volatile run data get entity @s SelectedItem.components."minecraft:custom_data".SE_data.Oxidation
execute store success score success siscu.volatile store result score x siscu.volatile run function siscu:items/passive_behav/oxidisation/oxidise_item {Slot:"weapon.mainhand",Slot_raw:"SelectedItem",op:"remove"}

execute if score success siscu.volatile matches 0 run return run tellraw @s [{text:"Item failed to oxidise",color:"red"}]
execute if score x siscu.volatile matches 1 run return run tellraw @s [{text:"Item can't oxidise: #items/interrupts_oxidisation returned true",color:"aqua"}]
execute if score x siscu.volatile matches 2 run return run tellraw @s [{text:"Item is already deoxidised",color:"aqua"}]
execute if score x siscu.volatile matches 3 run return run tellraw @s [{text:"Item is already oxidised",color:"aqua"}]