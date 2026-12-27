## CNK content ##

advancement revoke @s only siscu:items/cnk/consume/diced_tofu

# bump up a new heart
function siscu:items/consume/ancient_tofu/increase_hp {score:300}

# apply effects
function siscu:items/consume/ancient_tofu/decrease_boost_2

schedule function siscu:items/consume/ancient_tofu/decrease_boost 1s
