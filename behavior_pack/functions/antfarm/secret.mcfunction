# Optional hidden cache beneath the southeast gravel pocket. Run at habitat center.
fill ~6 ~-3 ~6 ~8 ~-2 ~8 air
fill ~6 ~-4 ~6 ~8 ~-4 ~8 chiseled_stone_bricks
setblock ~7 ~-3 ~7 chest
setblock ~7 ~-4 ~6 sea_lantern
setblock ~7 ~-4 ~8 sea_lantern
tellraw @s {"rawtext":[{"text":"§d[Secret Found] §fA sealed cache has been uncovered beneath the gravel edge."}]}
