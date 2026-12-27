# Refried egg
execute store result storage cnk:temp register.page_number int 1 run scoreboard players get $global_cookbook_page cnk.dummy
data modify storage cnk:temp register.page_name set value "cnk.siscu.diced_tofu"

data modify storage cnk:temp register.tool set value "cnk.cutting_board"
data modify storage cnk:temp register.recipe_icon_font set value "siscu_se:addons/cnk.icons"

data modify storage cnk:temp register.ingredients set value [ \
    {key:"cnk.siscu.tofu", font:"siscu_se:addons/cnk.icons"}, \
]

data modify storage cnk:temp register.source set value {key:"cnk.pack.siscu", font:"siscu_se:addons/cnk.icons"}

#data modify storage cnk:temp register.stamp set value { \
    icon:"book.cnk.siscu.stamp.parity", \
    text:"book.cnk.siscu.stamp.parity.text" \
}
data modify storage cnk:temp register.discoverable set value true

function cnk:cookbook/pages/register