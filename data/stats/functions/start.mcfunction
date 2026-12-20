function stats:reset
scoreboard players set #active stats_sys 1
tellraw @a ["",{"text":"[Статистика] ","color":"gold","bold":true},{"text":"Сбор статистики запущен! Учитываются режимы Выживание и Приключение.","color":"green"}]
