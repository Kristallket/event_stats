# --- 18. Пацифист ---
tag @a remove win_18
tag @a remove pac_cand
tag @a[scores={st_participated=1,st_p_kills=0,st_playtime=1200..}] add pac_cand
scoreboard players set #w18 st_tmp 2147483647
scoreboard players set #min_hos st_tmp 2147483647
scoreboard players set #min_dmg st_tmp 2147483647
execute as @a[tag=pac_cand] if score @s st_passive_k < #w18 st_tmp run scoreboard players operation #w18 st_tmp = @s st_passive_k
execute as @a[tag=pac_cand] if score @s st_passive_k = #w18 st_tmp if score @s st_hostile_k < #min_hos st_tmp run scoreboard players operation #min_hos st_tmp = @s st_hostile_k
execute as @a[tag=pac_cand] if score @s st_passive_k = #w18 st_tmp if score @s st_hostile_k = #min_hos st_tmp if score @s st_dmg_dealt < #min_dmg st_tmp run scoreboard players operation #min_dmg st_tmp = @s st_dmg_dealt
execute as @a[tag=pac_cand] if score @s st_passive_k = #w18 st_tmp if score @s st_hostile_k = #min_hos st_tmp if score @s st_dmg_dealt = #min_dmg st_tmp run tag @s add win_18
tag @a remove pac_cand
execute if entity @a[tag=win_18] run tellraw @a ["",{"text":"Пацифист — ","color":"dark_red"},{"selector":"@a[tag=win_18,limit=1]","color":"white"},{"text":" (Мирных: ","color":"gray"},{"score":{"name":"#w18","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_18] run tellraw @a ["",{"text":"Пацифист — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 19. Груша для битья ---
tag @a remove win_19
scoreboard players set #w19 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_dmg_taken > #w19 st_tmp run scoreboard players operation #w19 st_tmp = @s st_dmg_taken
execute as @a[scores={st_participated=1}] if score #w19 st_tmp matches 1.. if score @s st_dmg_taken = #w19 st_tmp run tag @s add win_19
execute if entity @a[tag=win_19] run tellraw @a ["",{"text":"Груша для битья — ","color":"dark_red"},{"selector":"@a[tag=win_19,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w19","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_19] run tellraw @a ["",{"text":"Груша для битья — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 20. Главный бедолага ---
tag @a remove win_20
scoreboard players set #w20 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_deaths > #w20 st_tmp run scoreboard players operation #w20 st_tmp = @s st_deaths
execute as @a[scores={st_participated=1}] if score #w20 st_tmp matches 1.. if score @s st_deaths = #w20 st_tmp run tag @s add win_20
execute if entity @a[tag=win_20] run tellraw @a ["",{"text":"Главный бедолага — ","color":"dark_red"},{"selector":"@a[tag=win_20,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w20","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_20] run tellraw @a ["",{"text":"Главный бедолага — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 21. Любитель гравитации ---
tag @a remove win_21
scoreboard players set #w21 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_d_fall > #w21 st_tmp run scoreboard players operation #w21 st_tmp = @s st_d_fall
execute as @a[scores={st_participated=1}] if score #w21 st_tmp matches 1.. if score @s st_d_fall = #w21 st_tmp run tag @s add win_21
execute if entity @a[tag=win_21] run tellraw @a ["",{"text":"Любитель гравитации — ","color":"dark_red"},{"selector":"@a[tag=win_21,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w21","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_21] run tellraw @a ["",{"text":"Любитель гравитации — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 22. Шашлык ---
tag @a remove win_22
scoreboard players set #w22 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_d_fire > #w22 st_tmp run scoreboard players operation #w22 st_tmp = @s st_d_fire
execute as @a[scores={st_participated=1}] if score #w22 st_tmp matches 1.. if score @s st_d_fire = #w22 st_tmp run tag @s add win_22
execute if entity @a[tag=win_22] run tellraw @a ["",{"text":"Шашлык — ","color":"dark_red"},{"selector":"@a[tag=win_22,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w22","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_22] run tellraw @a ["",{"text":"Шашлык — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 23. Зелёненький ---
tag @a remove win_23
scoreboard players set #w23 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_d_exp > #w23 st_tmp run scoreboard players operation #w23 st_tmp = @s st_d_exp
execute as @a[scores={st_participated=1}] if score #w23 st_tmp matches 1.. if score @s st_d_exp = #w23 st_tmp run tag @s add win_23
execute if entity @a[tag=win_23] run tellraw @a ["",{"text":"Зелёненький — ","color":"dark_red"},{"selector":"@a[tag=win_23,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w23","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_23] run tellraw @a ["",{"text":"Зелёненький — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 24. Спидраннер на тот свет ---
tag @a remove win_24
scoreboard players set #w24 st_tmp 2147483647
execute as @a[scores={st_participated=1,st_deaths=1..}] if score @s st_speed_death < #w24 st_tmp run scoreboard players operation #w24 st_tmp = @s st_speed_death
execute as @a[scores={st_participated=1,st_deaths=1..}] if score @s st_speed_death = #w24 st_tmp run tag @s add win_24
scoreboard players operation #w24 st_tmp /= #20 st_const
execute if entity @a[tag=win_24] run tellraw @a ["",{"text":"Спидраннер на тот свет — ","color":"dark_red"},{"selector":"@a[tag=win_24,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w24","objective":"st_tmp"},"color":"yellow"},{"text":" сек.)","color":"gray"}]
execute unless entity @a[tag=win_24] run tellraw @a ["",{"text":"Спидраннер на тот свет — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 25. <10000 ---
tag @a remove win_25
scoreboard players set #w25 st_tmp 2147483647
execute as @a[scores={st_participated=1,st_playtime=1200..}] if score @s st_total_dist < #w25 st_tmp run scoreboard players operation #w25 st_tmp = @s st_total_dist
execute as @a[scores={st_participated=1,st_playtime=1200..}] if score @s st_total_dist = #w25 st_tmp run tag @s add win_25
execute if entity @a[tag=win_25] run tellraw @a ["",{"text":"<10000 — ","color":"dark_red"},{"selector":"@a[tag=win_25,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w25","objective":"st_tmp"},"color":"yellow"},{"text":" бл.)","color":"gray"}]
execute unless entity @a[tag=win_25] run tellraw @a ["",{"text":"<10000 — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 26. Мы спидранили так-то ---
tag @a remove win_26
scoreboard players set #w26 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_speed_stone > #w26 st_tmp run scoreboard players operation #w26 st_tmp = @s st_speed_stone
execute as @a[scores={st_participated=1}] if score #w26 st_tmp matches 1.. if score @s st_speed_stone = #w26 st_tmp run tag @s add win_26
execute if entity @a[tag=win_26] run tellraw @a ["",{"text":"Мы спидранили так-то — ","color":"dark_red"},{"selector":"@a[tag=win_26,limit=1]","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"#w26","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_26] run tellraw @a ["",{"text":"Мы спидранили так-то — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]

# --- 27. АФК ---
tag @a remove win_27
scoreboard players set #w27 st_tmp 0
execute as @a[scores={st_participated=1}] if score @s st_afk_coef > #w27 st_tmp run scoreboard players operation #w27 st_tmp = @s st_afk_coef
execute as @a[scores={st_participated=1}] if score #w27 st_tmp matches 1.. if score @s st_afk_coef = #w27 st_tmp run tag @s add win_27
execute if entity @a[tag=win_27] run tellraw @a ["",{"text":"АФК — ","color":"dark_red"},{"selector":"@a[tag=win_27,limit=1]","color":"white"},{"text":" (Коэф: ","color":"gray"},{"score":{"name":"#w27","objective":"st_tmp"},"color":"yellow"},{"text":")","color":"gray"}]
execute unless entity @a[tag=win_27] run tellraw @a ["",{"text":"АФК — ","color":"dark_red"},{"text":"— (нет кандидатов)","color":"dark_gray"}]
