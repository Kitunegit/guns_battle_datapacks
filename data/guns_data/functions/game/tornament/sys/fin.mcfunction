
# ラウンドを1進める
scoreboard players add $Round Game.Round 1
# ラウンドが1~2の場合はエコラウンドを流す
execute if score $Round Game.Round matches 1..2 run function guns_data:game/tornament/eco_start
# ラウンドが3~5の場合はフルラウンドを流す
execute if score $Round Game.Round matches 3.. run function guns_data:game/tornament/full_start