# Large 64x64 floating island platform. Surface level is Y=179.
# Full grass platform, with layered dirt and stone underside.
fill ~-32 ~-1 ~-32 ~31 ~-1 ~31 grass_block
fill ~-32 ~-2 ~-32 ~31 ~-4 ~31 dirt
fill ~-28 ~-5 ~-28 ~27 ~-7 ~27 dirt
fill ~-20 ~-8 ~-20 ~19 ~-10 ~19 stone
fill ~-12 ~-11 ~-12 ~11 ~-14 ~11 stone
# Continuous glass perimeter wall: all four sides, seven blocks high.
fill ~-32 ~ ~-32 ~31 ~6 ~-32 glass
fill ~-32 ~ ~31 ~31 ~6 ~31 glass
fill ~-32 ~ ~-31 ~-32 ~6 ~30 glass
fill ~31 ~ ~-31 ~31 ~6 ~30 glass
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
# Rocky outcrops.
fill ~8 ~-1 ~7 ~10 ~-1 ~9 andesite
fill ~-10 ~-1 ~-9 ~-8 ~-1 ~-7 mossy_cobblestone
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fYour expanded 64x64 glass-enclosed island is ready."}]}
title @s title §aANT FARM ISLAND
title @s subtitle §fA much larger world begins here
