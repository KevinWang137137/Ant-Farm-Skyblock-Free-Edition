# Natural floating island. The player is positioned at the island's spawn center.
# Broad grassy crown with tapered dirt and stone underside.
fill ~-10 ~-1 ~-10 ~10 ~-1 ~10 grass_block
fill ~-13 ~-1 ~-6 ~13 ~-1 ~6 grass_block
fill ~-6 ~-1 ~-13 ~6 ~-1 ~13 grass_block
fill ~-10 ~-2 ~-10 ~10 ~-4 ~10 dirt
fill ~-13 ~-2 ~-6 ~13 ~-4 ~6 dirt
fill ~-6 ~-2 ~-13 ~6 ~-4 ~13 dirt
fill ~-8 ~-5 ~-8 ~8 ~-7 ~8 dirt
fill ~-10 ~-5 ~-4 ~10 ~-7 ~4 dirt
fill ~-4 ~-5 ~-10 ~4 ~-7 ~10 dirt
fill ~-5 ~-8 ~-5 ~5 ~-11 ~5 stone
fill ~-2 ~-12 ~-2 ~2 ~-15 ~2 stone
# Natural surface paths and a small pond.
fill ~-1 ~-1 ~-10 ~1 ~-1 ~8 dirt_path
fill ~4 ~-1 ~-5 ~7 ~-1 ~-2 water
fill ~3 ~-1 ~-6 ~8 ~-1 ~-6 sand
fill ~3 ~-1 ~-1 ~8 ~-1 ~-1 sand
# Leaf litter, moss and a small tree.
fill ~-8 ~-1 ~-7 ~-4 ~-1 ~-3 moss_block
setblock ~-9 ~ ~7 oak_log
setblock ~-9 ~1 ~7 oak_log
setblock ~-9 ~2 ~7 oak_log
fill ~-11 ~2 ~5 ~-7 ~4 ~9 oak_leaves
setblock ~-6 ~ ~-6 dandelion
setblock ~-5 ~ ~-6 poppy
setblock ~-6 ~ ~-5 fern
setblock ~-4 ~ ~-4 brown_mushroom
# Starter camp and work area.
setblock ~2 ~ ~5 crafting_table
setblock ~3 ~ ~5 barrel
setblock ~2 ~ ~6 lantern
setblock ~-2 ~ ~5 campfire
# Rocky outcrops on the island rim.
fill ~8 ~-1 ~7 ~10 ~-1 ~9 andesite
fill ~-10 ~-1 ~-9 ~-8 ~-1 ~-7 mossy_cobblestone
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fYour floating island is ready. Explore the surface and the underground nest."}]}
title @s title §aANT FARM ISLAND
title @s subtitle §fYour tiny world begins here