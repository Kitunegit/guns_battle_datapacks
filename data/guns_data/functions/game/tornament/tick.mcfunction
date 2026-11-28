execute if score $Phase Game.Phase matches 10 run scoreboard players remove $Time Game.Phase 1
execute if score $Phase Game.Phase matches 10.. store result bossbar timer value run scoreboard players get $Time Game.Phase
execute if score $Phase Game.Phase matches 11 run scoreboard players remove $Time Game.Phase 1


execute as @a[tag=isTornament] if score @s death matches 1.. run function guns_data:game/system/death
scoreboard players set $Blue remaining 0
scoreboard players set $Red remaining 0
execute as @a[tag=isTornament,tag=Game.Blue,tag=!death,tag=stay] run scoreboard players add $Blue remaining 1
execute as @a[tag=isTornament,tag=Game.Red,tag=!death,tag=stay] run scoreboard players add $Red remaining 1
execute if entity @a[tag=stay] run scoreboard players set $Red remaining 30
execute if entity @a[tag=stay] run scoreboard players set $Blue remaining 30
execute if score $Blue remaining matches 0 run function guns_data:game/tornament/sys/red_win
execute if score $Red remaining matches 0 run function guns_data:game/tornament/sys/blue_win