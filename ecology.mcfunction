# Add four small ecological pockets inside the existing glass habitat.
# Run after /function antfarm/build. Stand at the same center point.
# Damp moss pocket — northwest corner.
fill ~-7 ~-1 ~-7 ~-3 ~-1 ~-3 moss_block
fill ~-7 ~ ~-7 ~-3 ~ ~-3 air
setblock ~-6 ~ ~-6 azalea
setblock ~-5 ~ ~-6 flowering_azalea
setblock ~-6 ~ ~-5 brown_mushroom
setblock ~-4 ~ ~-4 red_mushroom
# Leaf-litter pocket — southwest corner.
fill ~-7 ~-1 ~2 ~-3 ~-1 ~7 podzol
setblock ~-6 ~ ~3 oak_leaves
setblock ~-5 ~ ~3 oak_leaves
setblock ~-6 ~ ~4 oak_log
setblock ~-4 ~ ~5 brown_mushroom
setblock ~-5 ~ ~6 sweet_berry_bush
# Sandy dry pocket — northeast corner.
fill ~3 ~-1 ~-7 ~7 ~-1 ~-3 sand
setblock ~4 ~ ~-6 dead_bush
setblock ~6 ~ ~-5 cactus
setblock ~5 ~ ~-4 dead_bush
# Pebble / gravel pocket — southeast edge.
fill ~5 ~-1 ~2 ~7 ~-1 ~7 gravel
setblock ~6 ~ ~3 fern
setblock ~6 ~ ~5 short_grass
# Small connecting stepping-stone trail.
setblock ~-2 ~-1 ~-2 cobblestone
setblock ~-2 ~-1 ~-3 mossy_cobblestone
setblock ~-2 ~-1 ~-4 cobblestone
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fFour miniature ecology pockets have been added: damp moss, leaf litter, dry sand, and gravel edge."}]}
