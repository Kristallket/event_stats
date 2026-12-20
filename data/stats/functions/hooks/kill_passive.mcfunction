advancement revoke @s only stats:kill_passive
execute if score #active stats_sys matches 1 unless entity @s[gamemode=creative] unless entity @s[gamemode=spectator] run scoreboard players add @s st_passive_k 1
