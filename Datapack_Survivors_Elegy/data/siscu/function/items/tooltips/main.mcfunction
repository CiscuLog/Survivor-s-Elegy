# Inline menu (simple toggle)
# called from:
#function siscu:items/config/menu

data get storage siscu:world active_tooltips
$execute if data storage siscu:world {active_tooltips:1} run return run tellraw @s [{"text":"- Item tooltips: ","bold":false,"color":"gold","hover_event":{action:"show_text",value:{translate:"text.siscu.tooltip",font:"siscu_se:sprites"}}},{"text":" [Enabled]","bold":true,"color":"green","click_event":{"action":"run_command","command":"/function siscu:items/tooltips/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Disable tooltips"}}}]
$tellraw @s [{"text":"- Item tooltips: ","bold":false,"color":"gold","hover_event":{action:"show_text",value:{translate:"text.siscu.tooltip",font:"siscu_se:sprites"}}},{"text":" [Disabled]","bold":true,"color":"gray","click_event":{"action":"run_command","command":"/function siscu:items/tooltips/toggle {menu: \"$(menu)\"}"},"hover_event":{"action":"show_text","value":{"text":"Enable tooltips"}}}]
