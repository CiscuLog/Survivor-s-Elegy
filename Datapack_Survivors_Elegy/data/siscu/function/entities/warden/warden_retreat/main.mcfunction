# Inline menu (simple toggle)
# called from:
#function siscu:items/config/menu

$execute if score warden_retreat siscu.integer matches 1 run tellraw @s [{"text":"- Wardens retreating is: ","color":"gold","bold":false,"hover_event":{"action":"show_text","value":{"text":"Allows Wardens retreating from the fight when its health is too low"}}},{"text":" [Enabled]","bold":true,"color":"green","click_event":{"action":"run_command","command":"/function siscu:entities/warden/warden_retreat/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Click to change"}}}]
$execute unless score warden_retreat siscu.integer matches 1 run tellraw @s [{"text":"- Wardens retreating is: ","color":"gold","bold":false,"hover_event":{"action":"show_text","value":{"text":"Allows Wardens retreating from the fight when its health is too low"}}},{"text":" [Disabled]","bold":true,"color":"red","click_event":{"action":"run_command","command":"/function siscu:entities/warden/warden_retreat/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Click to change"}}}]
