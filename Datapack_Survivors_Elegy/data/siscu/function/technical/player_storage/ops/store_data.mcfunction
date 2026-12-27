
# requires {UUID:[UUID], data:{a:b,c:d}}
# the data will be merged in the storage, without deleting other data
$data modify storage siscu:player_storage players[{UUID:"$(UUID)"}] merge value $(data)