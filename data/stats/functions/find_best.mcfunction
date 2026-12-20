# --- 1. Гроза сервера ---
tag @a remove win_01
scoreboard players set #w01 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_p_kills > #w01 st_tmp run scoreboard players operation #w01 st_tmp = @s st_p_kills
execute as @a[scores={st_participated=1}] if score #w01 st_tmp matches 1.. if score @s st_p_kills = #w01 st_tmp run tag @s add win_01
execute if entity @a[tag=win_01] run tellraw @a ["",{"text":"Гроза сервера — ","color":"gold"},{"selector":"@a[tag=win_01,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w01","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_01] run tellraw @a ["",{"text":"Гроза сервера — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 2. Охотник ---
tag @a remove win_02
scoreboard players set #w02 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_m_kills > #w02 st_tmp run scoreboard players operation #w02 st_tmp = @s st_m_kills
execute as @a[scores={st_participated=1}] if score #w02 st_tmp matches 1.. if score @s st_m_kills = #w02 st_tmp run tag @s add win_02
execute if entity @a[tag=win_02] run tellraw @a ["",{"text":"Охотник — ","color":"gold"},{"selector":"@a[tag=win_02,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w02","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_02] run tellraw @a ["",{"text":"Охотник — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 3. Снайпер ---
tag @a remove win_03
scoreboard players set #w03 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_proj_dmg > #w03 st_tmp run scoreboard players operation #w03 st_tmp = @s st_proj_dmg
execute as @a[scores={st_participated=1}] if score #w03 st_tmp matches 1.. if score @s st_proj_dmg = #w03 st_tmp run tag @s add win_03
execute if entity @a[tag=win_03] run tellraw @a ["",{"text":"Снайпер — ","color":"gold"},{"selector":"@a[tag=win_03,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w03","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_03] run tellraw @a ["",{"text":"Снайпер — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 4. Берсерк ---
tag @a remove win_04
scoreboard players set #w04 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_melee_dmg > #w04 st_tmp run scoreboard players operation #w04 st_tmp = @s st_melee_dmg
execute as @a[scores={st_participated=1}] if score #w04 st_tmp matches 1.. if score @s st_melee_dmg = #w04 st_tmp run tag @s add win_04
execute if entity @a[tag=win_04] run tellraw @a ["",{"text":"Берсерк — ","color":"gold"},{"selector":"@a[tag=win_04,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w04","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_04] run tellraw @a ["",{"text":"Берсерк — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 5. Мастер щита ---
tag @a remove win_05
scoreboard players set #w05 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_shield > #w05 st_tmp run scoreboard players operation #w05 st_tmp = @s st_shield
execute as @a[scores={st_participated=1}] if score #w05 st_tmp matches 1.. if score @s st_shield = #w05 st_tmp run tag @s add win_05
execute if entity @a[tag=win_05] run tellraw @a ["",{"text":"Мастер щита — ","color":"gold"},{"selector":"@a[tag=win_05,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w05","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_05] run tellraw @a ["",{"text":"Мастер щита — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 6. Несгибаемый ---
tag @a remove win_06
scoreboard players set #w06 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_unbreakable > #w06 st_tmp run scoreboard players operation #w06 st_tmp = @s st_unbreakable
execute as @a[scores={st_participated=1}] if score #w06 st_tmp matches 1.. if score @s st_unbreakable = #w06 st_tmp run tag @s add win_06
execute if entity @a[tag=win_06] run tellraw @a ["",{"text":"Несгибаемый — ","color":"gold"},{"selector":"@a[tag=win_06,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w06","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_06] run tellraw @a ["",{"text":"Несгибаемый — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 7. Invincible (минимум смертей при st_playtime >= 1200, ничья по st_dmg_taken) ---
tag @a remove win_07
scoreboard players set #w07 st_tmp 2147483647
scoreboard players set #min_dmg st_tmp 2147483647
execute as @a[scores={st_participated=1,st_playtime=1200..}] if score @s st_deaths < #w07 st_tmp run scoreboard players operation #w07 st_tmp = @s st_deaths
execute as @a[scores={st_participated=1,st_playtime=1200..}] if score @s st_deaths = #w07 st_tmp if score @s st_dmg_taken < #min_dmg st_tmp run scoreboard players operation #min_dmg st_tmp = @s st_dmg_taken
execute as @a[scores={st_participated=1,st_playtime=1200..}] if score @s st_deaths = #w07 st_tmp if score @s st_dmg_taken = #min_dmg st_tmp run tag @s add win_07
execute if entity @a[tag=win_07] run tellraw @a ["",{"text":"Invincible — ","color":"gold"},{"selector":"@a[tag=win_07,limit=1]","color":"white"},{"text":" (Смертей: ","color":"gray"},{"score":{"name":"#w07","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_07] run tellraw @a ["",{"text":"Invincible — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 8. Кишкоблуд ---
tag @a remove win_08
scoreboard players set #w08 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_food > #w08 st_tmp run scoreboard players operation #w08 st_tmp = @s st_food
execute as @a[scores={st_participated=1}] if score #w08 st_tmp matches 1.. if score @s st_food = #w08 st_tmp run tag @s add win_08
execute if entity @a[tag=win_08] run tellraw @a ["",{"text":"Кишкоблуд — ","color":"gold"},{"selector":"@a[tag=win_08,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w08","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_08] run tellraw @a ["",{"text":"Кишкоблуд — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 9. Марафонец ---
tag @a remove win_09
scoreboard players set #w09 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_marathon > #w09 st_tmp run scoreboard players operation #w09 st_tmp = @s st_marathon
execute as @a[scores={st_participated=1}] if score #w09 st_tmp matches 1.. if score @s st_marathon = #w09 st_tmp run tag @s add win_09
execute if entity @a[tag=win_09] run tellraw @a ["",{"text":"Марафонец — ","color":"gold"},{"selector":"@a[tag=win_09,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w09","objective":"st_tmp"},"color":"yellow"},{"text":" бл.)","color":"gray"}]
execute unless entity @a[tag=win_09] run tellraw @a ["",{"text":"Марафонец — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 10. Капитан дальнего плавания ---
tag @a remove win_10
scoreboard players set #w10 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_sailor > #w10 st_tmp run scoreboard players operation #w10 st_tmp = @s st_sailor
execute as @a[scores={st_participated=1}] if score #w10 st_tmp matches 1.. if score @s st_sailor = #w10 st_tmp run tag @s add win_10
execute if entity @a[tag=win_10] run tellraw @a ["",{"text":"Капитан дальнего плавания — ","color":"gold"},{"selector":"@a[tag=win_10,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w10","objective":"st_tmp"},"color":"yellow"},{"text":" бл.)","color":"gray"}]
execute unless entity @a[tag=win_10] run tellraw @a ["",{"text":"Капитан дальнего плавания — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 11. Попрыгунчик ---
tag @a remove win_11
scoreboard players set #w11 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_jump > #w11 st_tmp run scoreboard players operation #w11 st_tmp = @s st_jump
execute as @a[scores={st_participated=1}] if score #w11 st_tmp matches 1.. if score @s st_jump = #w11 st_tmp run tag @s add win_11
execute if entity @a[tag=win_11] run tellraw @a ["",{"text":"Попрыгунчик — ","color":"gold"},{"selector":"@a[tag=win_11,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w11","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_11] run tellraw @a ["",{"text":"Попрыгунчик — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 12. НеCtrlируемый ---
tag @a remove win_12
scoreboard players set #w12 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_crouch > #w12 st_tmp run scoreboard players operation #w12 st_tmp = @s st_crouch
execute as @a[scores={st_participated=1}] if score #w12 st_tmp matches 1.. if score @s st_crouch = #w12 st_tmp run tag @s add win_12
scoreboard players operation #w12 st_tmp /= #100 st_const
execute if entity @a[tag=win_12] run tellraw @a ["",{"text":"НеCtrlируемый — ","color":"gold"},{"selector":"@a[tag=win_12,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w12","objective":"st_tmp"},"color":"yellow"},{"text":" бл.)","color":"gray"}]
execute unless entity @a[tag=win_12] run tellraw @a ["",{"text":"НеCtrlируемый — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 13. Тру игрок ---
tag @a remove win_13
scoreboard players set #w13 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_ores > #w13 st_tmp run scoreboard players operation #w13 st_tmp = @s st_ores
execute as @a[scores={st_participated=1}] if score #w13 st_tmp matches 1.. if score @s st_ores = #w13 st_tmp run tag @s add win_13
execute if entity @a[tag=win_13] run tellraw @a ["",{"text":"Тру игрок — ","color":"gold"},{"selector":"@a[tag=win_13,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w13","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_13] run tellraw @a ["",{"text":"Тру игрок — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 14. Повезло, зуб даю ---
tag @a remove win_14
scoreboard players set #w14 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_diamonds > #w14 st_tmp run scoreboard players operation #w14 st_tmp = @s st_diamonds
execute as @a[scores={st_participated=1}] if score #w14 st_tmp matches 1.. if score @s st_diamonds = #w14 st_tmp run tag @s add win_14
execute if entity @a[tag=win_14] run tellraw @a ["",{"text":"Повезло, зуб даю — ","color":"gold"},{"selector":"@a[tag=win_14,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w14","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_14] run tellraw @a ["",{"text":"Повезло, зуб даю — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 15. Верстания ---
tag @a remove win_15
scoreboard players set #w15 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_table > #w15 st_tmp run scoreboard players operation #w15 st_tmp = @s st_table
execute as @a[scores={st_participated=1}] if score #w15 st_tmp matches 1.. if score @s st_table = #w15 st_tmp run tag @s add win_15
execute if entity @a[tag=win_15] run tellraw @a ["",{"text":"Верстания — ","color":"gold"},{"selector":"@a[tag=win_15,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w15","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_15] run tellraw @a ["",{"text":"Верстания — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 16. Ремесленник ---
tag @a remove win_16
scoreboard players set #w16 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_craft > #w16 st_tmp run scoreboard players operation #w16 st_tmp = @s st_craft
execute as @a[scores={st_participated=1}] if score #w16 st_tmp matches 1.. if score @s st_craft = #w16 st_tmp run tag @s add win_16
execute if entity @a[tag=win_16] run tellraw @a ["",{"text":"Ремесленник — ","color":"gold"},{"selector":"@a[tag=win_16,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w16","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_16] run tellraw @a ["",{"text":"Ремесленник — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 17. Работящий ---
tag @a remove win_17
scoreboard players set #w17 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_broken > #w17 st_tmp run scoreboard players operation #w17 st_tmp = @s st_broken
execute as @a[scores={st_participated=1}] if score #w17 st_tmp matches 1.. if score @s st_broken = #w17 st_tmp run tag @s add win_17
execute if entity @a[tag=win_17] run tellraw @a ["",{"text":"Работящий — ","color":"gold"},{"selector":"@a[tag=win_17,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w17","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_17] run tellraw @a ["",{"text":"Работящий — ","color":"gold"},{"text":"— (нет кандидатов)","color":"dark_gray"}]
