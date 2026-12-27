
## Porting (1.1.6): PascalCase to snake_case in siscu:world
execute if data storage siscu:world PackVersion run data modify storage siscu:world pack_version set from storage siscu:world PackVersion
data remove storage siscu:world PackVersion
execute if data storage siscu:world MajorUpdate run data modify storage siscu:world major_update set from storage siscu:world MajorUpdate
data remove storage siscu:world MajorUpdate
execute if data storage siscu:world FirstLogin run data modify storage siscu:world first_login set from storage siscu:world FirstLogin
data remove storage siscu:world FirstLogin
execute if data storage siscu:world DragonSlayer run data modify storage siscu:world dragon_slayer set from storage siscu:world DragonSlayer
data remove storage siscu:world DragonSlayer