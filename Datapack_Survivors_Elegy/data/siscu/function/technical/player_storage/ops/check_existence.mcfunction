
# requires {UUID:[UUID], data:"key",endpoint:""}
# the data will be merged in the storage, without deleting other data
$return run data get storage siscu:player_storage players[{UUID:"$(UUID)"}].$(data)
