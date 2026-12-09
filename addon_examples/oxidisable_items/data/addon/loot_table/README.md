
The single loot table included in this folder is an example for a custom oxidisable item. Item assets not provided.

## Required data

Any customisable item must contain the following data structure in its `minecraft:custom_data` component:
```
{
  SE_data: {
    Oxidation: 0,
    oxidisable: {
      item_names: ["base_name","exposed_name","weathered_name","oxidised_name"], 
      item_models: ["base_model","exposed_model","weathered_model","oxidised_model"]
    }
  }
}
```
`Oxidation` stores the current oxidation stage, and it's an integer between 0 and 3. It can be left blank.

`item_names` points at a translation key containing the item names for each stage. Custom fonts aren't supported.

`item_models` points at the model (`assets/namespace/items/`) that will replace in the `minecraft:item_model` data component.

If it's an oxidisable wearable piece of gear, its full form would be the following:
```
{
  SE_data: {
    Oxidation: 0,
    oxidisable: {
      item_names: ["base_name","exposed_name","weathered_name","oxidised_name"], 
      item_models: ["base_model","exposed_model","weathered_model","oxidised_model"], 
      armor_assets: ["worn_base","worn_exposed","worn_weathered","worn_oxidised"],
      armor_sound: "sound_key"
    }
  }
}
```
`armor_assets` points at the equipment definition `assets/namespace/equipment/` each stage will use.

`armor_sound` is the id of the sound that will be reproduced when equipping the gear.

## Testing
For manual oxidising and deoxidising of handheld tools, execute the following functions:
- `siscu:addons/dev/oxidise_handheld_item`
- `siscu:addons/dev/deoxidise_handheld_item`

The functions will return error messages in chat if they cannot execute