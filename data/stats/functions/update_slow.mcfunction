# 4. Марафонец (в блоках = см / 100)
scoreboard players operation @s st_marathon = @s st_walk
scoreboard players operation @s st_marathon += @s st_sprint
scoreboard players operation @s st_marathon /= #100 st_const

# 5. Капитан дальнего плавания (в блоках)
scoreboard players operation @s st_sailor = @s st_swim
scoreboard players operation @s st_sailor += @s st_boat
scoreboard players operation @s st_sailor /= #100 st_const

# 6. Общая дистанция (<10000, в блоках)
scoreboard players operation @s st_total_dist = @s st_walk
scoreboard players operation @s st_total_dist += @s st_sprint
scoreboard players operation @s st_total_dist += @s st_swim
scoreboard players operation @s st_total_dist += @s st_boat
scoreboard players operation @s st_total_dist += @s st_fly
scoreboard players operation @s st_total_dist += @s st_horse
scoreboard players operation @s st_total_dist += @s st_pig
scoreboard players operation @s st_total_dist += @s st_strider
scoreboard players operation @s st_total_dist += @s st_minecart
scoreboard players operation @s st_total_dist /= #100 st_const

# 7. Алмазы и Все руды
scoreboard players operation @s st_diamonds = @s st_o_dia
scoreboard players operation @s st_diamonds += @s st_o_ddia

scoreboard players operation @s st_ores = @s st_diamonds
scoreboard players operation @s st_ores += @s st_o_coal
scoreboard players operation @s st_ores += @s st_o_dcoal
scoreboard players operation @s st_ores += @s st_o_iron
scoreboard players operation @s st_ores += @s st_o_diron
scoreboard players operation @s st_ores += @s st_o_cop
scoreboard players operation @s st_ores += @s st_o_dcop
scoreboard players operation @s st_ores += @s st_o_gold
scoreboard players operation @s st_ores += @s st_o_dgold
scoreboard players operation @s st_ores += @s st_o_red
scoreboard players operation @s st_ores += @s st_o_dred
scoreboard players operation @s st_ores += @s st_o_lap
scoreboard players operation @s st_ores += @s st_o_dlap
scoreboard players operation @s st_ores += @s st_o_em
scoreboard players operation @s st_ores += @s st_o_dem
scoreboard players operation @s st_ores += @s st_o_qtz
scoreboard players operation @s st_ores += @s st_o_ngold
scoreboard players operation @s st_ores += @s st_o_deb

# 8. Мы спидранили так-то
scoreboard players operation @s st_speed_stone = @s st_stone
scoreboard players operation @s st_speed_stone += @s st_deepslate

# 9. Сломанные предметы
scoreboard players set @s st_cur_broken 0
scoreboard players operation @s st_cur_broken += @s st_b_dpick
scoreboard players operation @s st_cur_broken += @s st_b_ipick
scoreboard players operation @s st_cur_broken += @s st_b_spick
scoreboard players operation @s st_cur_broken += @s st_b_npick
scoreboard players operation @s st_cur_broken += @s st_b_dsword
scoreboard players operation @s st_cur_broken += @s st_b_isword
scoreboard players operation @s st_cur_broken += @s st_b_daxe
scoreboard players operation @s st_cur_broken += @s st_b_iaxe
scoreboard players operation @s st_cur_broken += @s st_b_bow
scoreboard players operation @s st_cur_broken += @s st_b_shield
scoreboard players operation @s st_broken = @s st_cur_broken

# 10. Коэффициент АФК
scoreboard players operation #act st_tmp = @s st_total_dist
scoreboard players operation #act st_tmp += @s st_jump
scoreboard players operation #act st_tmp += @s st_speed_stone
scoreboard players operation #act st_tmp += @s st_ores
scoreboard players add #act st_tmp 1
scoreboard players operation @s st_afk_coef = @s st_playtime
scoreboard players operation @s st_afk_coef *= #100 st_const
scoreboard players operation @s st_afk_coef /= #act st_tmp

# 11. Враждебные мобы
scoreboard players operation @s st_hostile_k = @s st_m_kills
scoreboard players operation @s st_hostile_k -= @s st_passive_k
scoreboard players operation @s st_hostile_k -= @s st_p_kills
