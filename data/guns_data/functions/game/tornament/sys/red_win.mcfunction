scoreboard players add $Red Game.WinCount 1
# 勝利数が3に達していたら勝利処理流す
execute if score $Red Game.WinCount matches 3 run function guns_data:game/tornament/sys/red_game_win
execute if score $Red Game.WinCount matches 3 run return 0

title @a title [{"nbt":"Red","storage":"team:"}, " WIN!"]
tellraw @a ["__________________\n",{"nbt":"Red","storage":"team:"}, " WIN!",{"text":"\n"},{"selector":"@a[team=Red]"}]
execute as @a at @s run playsound minecraft:block.anvil.place player @s ~ ~ ~ 0.5 1.75
tag @a[tag=isTornament] add stay
schedule function guns_data:game/tornament/sys/fin 10s