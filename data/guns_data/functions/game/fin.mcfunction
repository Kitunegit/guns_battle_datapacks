tellraw @a {"text":"[System] ゲームを終了します。"}
effect clear @a
gamemode adventure @a
scoreboard players set @a credit 0
worldborder set 3000000
tag @a remove spec
tag @a remove isGame
tag @a remove death
tag @a remove isArea
tag @a remove Game.Red
tag @a remove Game.Blue
scoreboard players set $Red Game.WinCount 0
scoreboard players set $Blue Game.WinCount 0
scoreboard players set $Phase Game.Phase 0
scoreboard players set $Round Game.Round 0
team leave @a
clear @a
execute as @a run spreadplayers -2.5 -16.5 1 4 under -60 true @s