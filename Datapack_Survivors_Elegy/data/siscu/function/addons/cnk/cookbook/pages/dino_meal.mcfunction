# Dino Meal
execute store result storage cnk:temp register.page_number int 1 run scoreboard players get $global_cookbook_page cnk.dummy
data modify storage cnk:temp register.page_name set value "cnk.siscu.dino_meal"

data modify storage cnk:temp register.tool set value "cnk.cooking_pot"
data modify storage cnk:temp register.recipe_icon_font set value "siscu_se:addons/cnk.icons"

data modify storage cnk:temp register.ingredients set value [ \
    {key:"cnk.siscu.tofu", font:"siscu_se:addons/cnk.icons"}, \
    {key:"item.cnk.dino_nugget", font:"siscu_se:addons/cnk.icons"}, \
    {key:"item.cnk.vegetable_soup", font:"cnk.book:icons"}, \
    {key:"item.cnk.spring_salad", font:"cnk.book:icons"} \
]

data modify storage cnk:temp register.source set value {key:"cnk.pack.siscu", font:"siscu_se:addons/cnk.icons"}

data modify storage cnk:temp register.stamp set value {\
    icon: "book.cnk.stamp.plateable.icon", \
    text: "book.cnk.stamp.plateable.text" \
}
data modify storage cnk:temp register.discoverable set value true

function cnk:cookbook/pages/register