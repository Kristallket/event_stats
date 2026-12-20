execute as @a[scores={st_participated=1}] run function stats:update_slow

tellraw @a ["",{"text":"=== ИТОГИ ТУРНИРА: ТОПЫ ===","color":"gold","bold":true}]
function stats:find_best
tellraw @a ["",{"text":"=== ИТОГИ ТУРНИРА: АНТИТОПЫ ===","color":"dark_red","bold":true}]
function stats:find_worst
function stats:give_books
