advancement revoke @s only stats:projectile_hit
execute if score #active stats_sys matches 1 unless entity @s[gamemode=creative] unless entity @s[gamemode=spectator] run tag @s add st_proj_hit
