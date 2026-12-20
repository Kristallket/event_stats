scoreboard players set @s st_participated 1

# 1. Расчёт урона (Снайпер / Берсерк)
scoreboard players operation #d_dealt st_tmp = @s st_dmg_dealt
scoreboard players operation #d_dealt st_tmp -= @s st_prev_dealt
execute if score #d_dealt st_tmp matches 1.. if entity @s[tag=st_proj_hit] run scoreboard players operation @s st_proj_dmg += #d_dealt st_tmp
tag @s remove st_proj_hit
scoreboard players operation @s st_melee_dmg = @s st_dmg_dealt
scoreboard players operation @s st_melee_dmg -= @s st_proj_dmg
scoreboard players operation @s st_prev_dealt = @s st_dmg_dealt

# 2. Несгибаемый (макс урон за 1 жизнь)
scoreboard players operation #d_taken st_tmp = @s st_dmg_taken
scoreboard players operation #d_taken st_tmp -= @s st_prev_taken
execute if score #d_taken st_tmp matches 1.. run scoreboard players operation @s st_cur_life_dmg += #d_taken st_tmp
execute if score @s st_cur_life_dmg > @s st_unbreakable run scoreboard players operation @s st_unbreakable = @s st_cur_life_dmg
scoreboard players operation @s st_prev_taken = @s st_dmg_taken

# 3. Обработка смерти (сброс Несгибаемого + запись Спидраннера на тот свет)
scoreboard players operation #d_death st_tmp = @s st_deaths
scoreboard players operation #d_death st_tmp -= @s st_prev_deaths
execute if score #d_death st_tmp matches 1.. run scoreboard players set @s st_cur_life_dmg 0
execute if score #d_death st_tmp matches 1.. unless score @s st_speed_death matches 1.. run scoreboard players operation @s st_speed_death = @s st_prev_life
execute if score #d_death st_tmp matches 1.. if score @s st_prev_life < @s st_speed_death run scoreboard players operation @s st_speed_death = @s st_prev_life
scoreboard players operation @s st_prev_deaths = @s st_deaths
scoreboard players operation @s st_prev_life = @s st_since_death
