
# Check basin is empty or there's the same wine in it
execute if data storage cnk:temp distiller.basin{liquid:"warped_gall_wine"} run return 1
execute if data storage cnk:temp distiller.basin{liquid:""} run return 1
return fail