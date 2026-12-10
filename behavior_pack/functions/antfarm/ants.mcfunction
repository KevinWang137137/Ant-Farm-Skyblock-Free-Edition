# Summon one of each original ant companion near the player.
summon antfarm:worker_ant ~2 ~ ~
summon antfarm:scout_ant ~ ~ ~2
summon antfarm:guard_ant ~-2 ~ ~
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fThree ant roles summoned. Feed sugar to tame them; interact to ride."}]}
