
$execute if data storage siscu:world {pack_version:"$(pack_version)"} run return 0

# Storages
function siscu:technical/load/port/1.1.6

## check if it's updating from pre 1.21.4
# warn if pack_version exists but major_update doesn't
execute if data storage siscu:world pack_version unless data storage siscu:world major_update run schedule function siscu:technical/load/update_warning/1.21.4 5s

# Update (siscu:world)
$data merge storage siscu:world {pack_version:"$(pack_version)",major_update:1,difficulty:2}
execute unless data storage siscu:world active_tooltips run data merge storage siscu:world {active_tooltips:1}
execute unless data storage siscu:world dragon_slayer run data merge storage siscu:world {dragon_slayer:"null"}
execute unless data storage siscu:world day_length run data merge storage siscu:world {day_length:3}

# Per-player storage
function siscu:technical/player_storage/initialise
# Databases (siscu:database)
function siscu:entities/enderman/list

# create scoreboards
function siscu:technical/load/scoreboards
# set scores
function siscu:technical/load/scoreboards_config

# Setup daytime advance
function siscu:world/day_features/config/normal_cycle

# announce
tellraw @a [{"text":"   Survivor's Elegy","color":"gold","bold":true}]
tellraw @a [{"text":"Succesfully updated to version ","color":"yellow","bold":false},{"storage":"siscu:world","nbt":"PackVersion","bold":true}]
tellraw @s [{"text":"Resourcepack: ",color:gray},{"translate":"pack.siscu.version",color:green,"fallback":"%s",with:[{text:"-missing-",color:"red"}]}]
