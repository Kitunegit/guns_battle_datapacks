title @a title [{"nbt":"Blue","storage":"team:"}, " Victory!"]
title @a subtitle ["Match Win!!"]
tellraw @a ["__________________\n",{"nbt":"Blue","storage":"team:"}, " WIN!",{"text":"\n"},{"selector":"@a[team=Blue]"}]
execute as @a at @s run playsound minecraft:item.totem.use player @s ~ ~ ~ 0.5 0.7
schedule function guns_data:game/fin 10s