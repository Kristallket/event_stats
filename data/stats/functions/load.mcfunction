scoreboard objectives add stats_sys dummy
scoreboard objectives add st_const dummy
scoreboard players set #100 st_const 100
scoreboard players set #1000 st_const 1000
scoreboard players set #20 st_const 20

# Встроенные трекеры
scoreboard objectives add st_p_kills playerKillCount
scoreboard objectives add st_m_kills totalKillCount
scoreboard objectives add st_dmg_dealt minecraft.custom:minecraft.damage_dealt
scoreboard objectives add st_dmg_taken minecraft.custom:minecraft.damage_taken
scoreboard objectives add st_shield minecraft.custom:minecraft.damage_blocked_by_shield
scoreboard objectives add st_deaths deathCount
scoreboard objectives add st_walk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add st_sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add st_swim minecraft.custom:minecraft.swim_one_cm
scoreboard objectives add st_boat minecraft.custom:minecraft.boat_one_cm
scoreboard objectives add st_fly minecraft.custom:minecraft.fly_one_cm
scoreboard objectives add st_horse minecraft.custom:minecraft.horse_one_cm
scoreboard objectives add st_pig minecraft.custom:minecraft.pig_one_cm
scoreboard objectives add st_strider minecraft.custom:minecraft.strider_one_cm
scoreboard objectives add st_minecart minecraft.custom:minecraft.minecart_one_cm
scoreboard objectives add st_jump minecraft.custom:minecraft.jump
scoreboard objectives add st_crouch minecraft.custom:minecraft.crouch_one_cm
scoreboard objectives add st_playtime minecraft.custom:minecraft.play_time
scoreboard objectives add st_since_death minecraft.custom:minecraft.time_since_death
scoreboard objectives add st_table minecraft.used:minecraft.crafting_table

# Руды и камни
scoreboard objectives add st_stone minecraft.mined:minecraft.stone
scoreboard objectives add st_deepslate minecraft.mined:minecraft.deepslate
scoreboard objectives add st_o_coal minecraft.mined:minecraft.coal_ore
scoreboard objectives add st_o_dcoal minecraft.mined:minecraft.deepslate_coal_ore
scoreboard objectives add st_o_iron minecraft.mined:minecraft.iron_ore
scoreboard objectives add st_o_diron minecraft.mined:minecraft.deepslate_iron_ore
scoreboard objectives add st_o_cop minecraft.mined:minecraft.copper_ore
scoreboard objectives add st_o_dcop minecraft.mined:minecraft.deepslate_copper_ore
scoreboard objectives add st_o_gold minecraft.mined:minecraft.gold_ore
scoreboard objectives add st_o_dgold minecraft.mined:minecraft.deepslate_gold_ore
scoreboard objectives add st_o_red minecraft.mined:minecraft.redstone_ore
scoreboard objectives add st_o_dred minecraft.mined:minecraft.deepslate_redstone_ore
scoreboard objectives add st_o_lap minecraft.mined:minecraft.lapis_ore
scoreboard objectives add st_o_dlap minecraft.mined:minecraft.deepslate_lapis_ore
scoreboard objectives add st_o_dia minecraft.mined:minecraft.diamond_ore
scoreboard objectives add st_o_ddia minecraft.mined:minecraft.deepslate_diamond_ore
scoreboard objectives add st_o_em minecraft.mined:minecraft.emerald_ore
scoreboard objectives add st_o_dem minecraft.mined:minecraft.deepslate_emerald_ore
scoreboard objectives add st_o_qtz minecraft.mined:minecraft.nether_quartz_ore
scoreboard objectives add st_o_ngold minecraft.mined:minecraft.nether_gold_ore
scoreboard objectives add st_o_deb minecraft.mined:minecraft.ancient_debris

# Вычисляемые и событийные метрики (1-27)
scoreboard objectives add st_food dummy
scoreboard objectives add st_craft dummy
scoreboard objectives add st_d_fall dummy
scoreboard objectives add st_d_fire dummy
scoreboard objectives add st_d_exp dummy
scoreboard objectives add st_broken dummy
scoreboard objectives add st_proj_dmg dummy
scoreboard objectives add st_melee_dmg dummy
scoreboard objectives add st_unbreakable dummy
scoreboard objectives add st_cur_life_dmg dummy
scoreboard objectives add st_marathon dummy
scoreboard objectives add st_sailor dummy
scoreboard objectives add st_ores dummy
scoreboard objectives add st_diamonds dummy
scoreboard objectives add st_speed_death dummy
scoreboard objectives add st_total_dist dummy
scoreboard objectives add st_speed_stone dummy
scoreboard objectives add st_afk_coef dummy
scoreboard objectives add st_passive_k dummy
scoreboard objectives add st_hostile_k dummy

# Вспомогательные буферы
scoreboard objectives add st_prev_dealt dummy
scoreboard objectives add st_prev_taken dummy
scoreboard objectives add st_prev_deaths dummy
scoreboard objectives add st_prev_life dummy
scoreboard objectives add st_prev_broken dummy
scoreboard objectives add st_cur_broken dummy
scoreboard objectives add st_participated dummy
scoreboard objectives add st_tmp dummy

# Инициализация сломанных предметов (пример основных категорий, можно дополнить)
scoreboard objectives add st_b_dpick minecraft.broken:minecraft.diamond_pickaxe
scoreboard objectives add st_b_ipick minecraft.broken:minecraft.iron_pickaxe
scoreboard objectives add st_b_spick minecraft.broken:minecraft.stone_pickaxe
scoreboard objectives add st_b_npick minecraft.broken:minecraft.netherite_pickaxe
scoreboard objectives add st_b_dsword minecraft.broken:minecraft.diamond_sword
scoreboard objectives add st_b_isword minecraft.broken:minecraft.iron_sword
scoreboard objectives add st_b_daxe minecraft.broken:minecraft.diamond_axe
scoreboard objectives add st_b_iaxe minecraft.broken:minecraft.iron_axe
scoreboard objectives add st_b_bow minecraft.broken:minecraft.bow
scoreboard objectives add st_b_shield minecraft.broken:minecraft.shield
