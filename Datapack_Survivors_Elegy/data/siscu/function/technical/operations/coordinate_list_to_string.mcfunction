
# requires {origin:"path",endpoint:"path",tag:"variable_in_path"}
$data modify $(endpoint) set value {endpoint:"$(endpoint).$(tag)",x:0,y:-100,z:0}
$data modify $(endpoint).x set from $(origin)[0]
$data modify $(endpoint).y set from $(origin)[1]
$data modify $(endpoint).z set from $(origin)[2]

$function siscu:technical/operations/xyz_to_string with $(endpoint)