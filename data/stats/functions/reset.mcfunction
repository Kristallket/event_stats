scoreboard players set #active stats_sys 0



# Сброс всех задач
scoreboard players reset * st_p_kills
scoreboard players reset * st_m_kills
scoreboard players reset * st_dmg_dealt
scoreboard players reset * st_dmg_taken
scoreboard players reset * st_shield
scoreboard players reset * st_deaths
scoreboard players reset * st_walk
scoreboard players reset * st_sprint
scoreboard players reset * st_swim
scoreboard players reset * st_boat
scoreboard players reset * st_fly
scoreboard players reset * st_horse
scoreboard players reset * st_pig
scoreboard players reset * st_strider
scoreboard players reset * st_minecart
scoreboard players reset * st_jump
scoreboard players reset * st_crouch
scoreboard players reset * st_playtime
scoreboard players reset * st_since_death
scoreboard players reset * st_table
scoreboard players reset * st_stone
scoreboard players reset * st_deepslate
scoreboard players reset * st_o_coal
scoreboard players reset * st_o_dcoal
scoreboard players reset * st_o_iron
scoreboard players reset * st_o_diron
scoreboard players reset * st_o_cop
scoreboard players reset * st_o_dcop
scoreboard players reset * st_o_gold
scoreboard players reset * st_o_dgold
scoreboard players reset * st_o_red
scoreboard players reset * st_o_dred
scoreboard players reset * st_o_lap
scoreboard players reset * st_o_dlap
scoreboard players reset * st_o_dia
scoreboard players reset * st_o_ddia
scoreboard players reset * st_o_em
scoreboard players reset * st_o_dem
scoreboard players reset * st_o_qtz
scoreboard players reset * st_o_ngold
scoreboard players reset * st_o_deb

scoreboard players reset * st_food
scoreboard players reset * st_craft
scoreboard players reset * st_d_fall
scoreboard players reset * st_d_fire
scoreboard players reset * st_d_exp
scoreboard players reset * st_broken
scoreboard players reset * st_proj_dmg
scoreboard players reset * st_melee_dmg
scoreboard players reset * st_unbreakable
scoreboard players reset * st_cur_life_dmg
scoreboard players reset * st_marathon
scoreboard players reset * st_sailor
scoreboard players reset * st_ores
scoreboard players reset * st_diamonds
scoreboard players reset * st_speed_death
scoreboard players reset * st_total_dist
scoreboard players reset * st_speed_stone
scoreboard players reset * st_afk_coef
scoreboard players reset * st_passive_k
scoreboard players reset * st_hostile_k

scoreboard players reset * st_prev_dealt
scoreboard players reset * st_prev_taken
scoreboard players reset * st_prev_deaths
scoreboard players reset * st_prev_life
scoreboard players reset * st_prev_broken
scoreboard players reset * st_cur_broken
scoreboard players reset * st_participated

# Сброс сломанных предметов
scoreboard players reset * st_b_dpick
scoreboard players reset * st_b_ipick
scoreboard players reset * st_b_spick
scoreboard players reset * st_b_npick
scoreboard players reset * st_b_dsword
scoreboard players reset * st_b_isword
scoreboard players reset * st_b_daxe
scoreboard players reset * st_b_iaxe
scoreboard players reset * st_b_bow
scoreboard players reset * st_b_shield


advancement revoke @a only stats:consume
advancement revoke @a only stats:craft
advancement revoke @a only stats:death_explosion
advancement revoke @a only stats:death_fall
advancement revoke @a only stats:death_fire
advancement revoke @a only stats:kill_passive
advancement revoke @a only stats:projectile_hit

clear @a minecraft:written_book{stats_book:1b}
# Добавьте в конец reset.mcfunction перед tellraw:
tag @a remove win_01
tag @a remove win_02
tag @a remove win_03
tag @a remove win_04
tag @a remove win_05
tag @a remove win_06
tag @a remove win_07
tag @a remove win_08
tag @a remove win_09
tag @a remove win_10
tag @a remove win_11
tag @a remove win_12
tag @a remove win_13
tag @a remove win_14
tag @a remove win_15
tag @a remove win_16
tag @a remove win_17
tag @a remove win_18
tag @a remove win_19
tag @a remove win_20
tag @a remove win_21
tag @a remove win_22
tag @a remove win_23
tag @a remove win_24
tag @a remove win_25
tag @a remove win_26
tag @a remove win_27

tellraw @a ["",{"text":"[Статистика] ","color":"gold","bold":true},{"text":"Вся статистика сброшена, книги удалены, сбор остановлен.","color":"red"}]
