execute if score #active stats_sys matches 1 as @a[gamemode=!creative,gamemode=!spectator] run function stats:update_fast
execute if score #active stats_sys matches 1 run scoreboard players add #stats_timer stats_sys 1
execute if score #active stats_sys matches 1 if score #stats_timer stats_sys matches 20.. as @a[gamemode=!creative,gamemode=!spectator] run function stats:update_slow
execute if score #active stats_sys matches 1 if score #stats_timer stats_sys matches 20.. run scoreboard players set #stats_timer stats_sys 0
