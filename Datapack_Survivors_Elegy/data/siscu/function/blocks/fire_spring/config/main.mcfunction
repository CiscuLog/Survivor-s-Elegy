# Inline menu (simple toggle)
# called from:
#function siscu:items/config/menu

$execute if score fire_springs_enabled siscu.integer matches 1 run tellraw @s [{"text":"- Fire Springs are: ","color":"gold","bold":false,"hover_event":{"action":"show_text","value":{"text":"Enables new fire springs naturally spawning on metamorphic biomes"}}},{"text":" [Enabled]","bold":true,"color":"green","click_event":{"action":"run_command","command":"/function siscu:blocks/fire_spring/config/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Click to change"}}}]
$execute unless score fire_springs_enabled siscu.integer matches 1 run tellraw @s [{"text":"- Fire Springs are: ","color":"gold","bold":false,"hover_event":{"action":"show_text","value":{"text":"Enables new fire springs naturally spawning on metamorphic biomes"}}},{"text":" [Disabled]","bold":true,"color":"red","click_event":{"action":"run_command","command":"/function siscu:blocks/fire_spring/config/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Click to change"}}}]
