# Prototype reward hook; this does not validate an inventory exchange.
scoreboard players add @s af_sugar 1
give @s sugar 1
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fSugar token recorded. Sugar is the planned bonding resource for ant companions."}]}
