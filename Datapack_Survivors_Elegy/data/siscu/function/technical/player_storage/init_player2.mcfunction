
$execute if data storage siscu:player_storage players[{UUID:"$(UUID)"}] run return 1

$data modify storage siscu:player_storage players append value {UUID:"$(UUID)",Name:"$(String)"}
