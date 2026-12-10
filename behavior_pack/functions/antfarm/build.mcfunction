# Prototype habitat builder.
# Stand on the location where the center of the habitat should be.
# This builds a 17x17 glass enclosure with a simple nest, pond, and garden.
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 grass_block
fill ~-8 ~-4 ~-8 ~8 ~-2 ~8 dirt
fill ~-8 ~ ~-8 ~8 ~4 ~-8 glass
fill ~-8 ~ ~8 ~8 ~4 ~8 glass
fill ~-8 ~ ~-7 ~-8 ~4 ~7 glass
fill ~8 ~ ~-7 ~8 ~4 ~7 glass
fill ~-1 ~ ~8 ~1 ~2 ~8 air
fill ~-1 ~-1 ~-7 ~1 ~-1 ~7 dirt_path
fill ~-6 ~-1 ~-6 ~-3 ~-1 ~-3 moss_block
setblock ~-5 ~ ~-5 oak_sapling
setblock ~-4 ~ ~-5 dandelion
setblock ~-5 ~ ~-4 poppy
fill ~3 ~-1 ~-5 ~6 ~-1 ~-2 stone_bricks
fill ~4 ~ ~-4 ~5 ~ ~-3 water
fill ~1 ~-1 ~2 ~4 ~-1 ~5 coarse_dirt
fill ~2 ~ ~3 ~3 ~1 ~4 dirt
setblock ~2 ~2 ~3 oak_log
setblock ~3 ~2 ~3 oak_log
setblock ~2 ~2 ~4 oak_log
setblock ~3 ~2 ~4 oak_log
setblock ~-2 ~ ~2 lantern
setblock ~-2 ~ ~3 barrel
setblock ~-2 ~ ~4 crafting_table
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fHabitat prototype built around your position. The glass gate is on the positive Z side."}]}
title @s title §aTHE NEST
title @s subtitle §fA small beginning
