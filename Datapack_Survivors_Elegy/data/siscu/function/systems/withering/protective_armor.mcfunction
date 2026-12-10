
execute if items entity @s armor.body #siscu:withering_protective_armor if predicate siscu:utils/80_percent run return 1

data remove storage siscu:volatile data
execute if predicate {type:"random_chance",chance:{type:"add",inputs:[\
    {type:"conditional","on_true":0.20,on_false:0,condition:{type:"entity_properties",entity:"this",predicate:{"slots":{armor.head:{items:"#siscu:withering_protective_armor"}}}}},\
    {type:"conditional","on_true":0.20,on_false:0,condition:{type:"entity_properties",entity:"this",predicate:{"slots":{armor.chest:{items:"#siscu:withering_protective_armor"}}}}},\
    {type:"conditional","on_true":0.20,on_false:0,condition:{type:"entity_properties",entity:"this",predicate:{"slots":{armor.legs:{items:"#siscu:withering_protective_armor"}}}}},\
    {type:"conditional","on_true":0.20,on_false:0,condition:{type:"entity_properties",entity:"this",predicate:{"slots":{armor.feet:{items:"#siscu:withering_protective_armor"}}}}}\
]}} run return 1
return fail