# Inline menu (simple toggle)
# called from:
#function siscu:items/config/menu

$execute if score enderman_block_pick_enabled siscu.integer matches 1 run tellraw @s [{"text":"- Endermen block holding is: ","bold":false,"color":"gold","hover_event":{"action":"show_text","value":{"text":"Enables endermen spawning with a wide variety of blocks from explored dimensions"}}},{"text":" [Enabled]","bold":true,"color":"green","click_event":{"action":"run_command","command":"/function siscu:entities/enderman/block_pick/config/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Click to change"}}}]
$execute unless score enderman_block_pick_enabled siscu.integer matches 1 run tellraw @s [{"text":"- Endermen block holding is: ","bold":false,"color":"gold","hover_event":{"action":"show_text","value":{"text":"Enables endermen spawning with a wide variety of blocks from explored dimensions"}}},{"text":" [Disabled]","bold":true,"color":"red","click_event":{"action":"run_command","command":"/function siscu:entities/enderman/block_pick/config/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Click to change"}}}]
