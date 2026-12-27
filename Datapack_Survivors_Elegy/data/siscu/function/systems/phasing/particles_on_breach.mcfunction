
data remove storage siscu:volatile data
data merge storage siscu:volatile {data:{Pos:[0,0,0],Pos2:{x:0,y:-1,z:0,string:"0 -100 0"}}}
execute store success score x siscu.volatile run function siscu:technical/player_storage/get_list {endpoint:"storage siscu:volatile data.Pos",data:"first_spawn_location"}
execute if score x siscu.volatile matches 0 run return run execute as @n[type=marker,tag=siscu.breach] run function siscu:systems/phasing/player_breach/port

#execute align xyz positioned ~0.5 ~0.5 ~0.5 run function siscu:technical/operations/get_block_location {endpoint:"storage siscu:volatile data.Pos"}
execute align xyz positioned ~0.5 ~0.5 ~0.5 run function siscu:technical/operations/coordinate_list_to_string {origin:"storage siscu:volatile data.Pos",endpoint:"storage siscu:volatile data.Pos2",tag:"string"}

function siscu:systems/phasing/particles_on_breach_2 with storage siscu:volatile data.Pos2