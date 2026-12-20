advancement revoke @s only stats:death_explosion
execute if score #active stats_sys matches 1 unless entity @s[gamemode=creative] unless entity @s[gamemode=spectator] run scoreboard players add @s st_d_exp 1
