
data remove storage siscu:volatile data
execute if entity @s[type=player] run return run function siscu:items/passive_behav/oxidisation/chance_player
execute if entity @s[type=#siscu:item_frames] run return run function siscu:items/passive_behav/oxidisation/chance_item_frame
function siscu:items/passive_behav/oxidisation/chance_entity