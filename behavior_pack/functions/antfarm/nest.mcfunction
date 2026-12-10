# Underground nest extension. Run at the same center as build/ecology.
fill ~-5 ~-8 ~-5 ~5 ~-2 ~5 air
fill ~-4 ~-9 ~-4 ~4 ~-9 ~4 stone_bricks
fill ~-4 ~-8 ~-4 ~4 ~-2 ~4 air
fill ~-5 ~-9 ~-5 ~5 ~-2 ~-5 deepslate_bricks
fill ~-5 ~-9 ~5 ~5 ~-2 ~5 deepslate_bricks
fill ~-5 ~-9 ~-4 ~-5 ~-2 ~4 deepslate_bricks
fill ~5 ~-9 ~-4 ~5 ~-2 ~4 deepslate_bricks
# Storage alcove west
fill ~-9 ~-8 ~-2 ~-6 ~-5 ~2 air
fill ~-10 ~-9 ~-3 ~-6 ~-9 ~3 deepslate_bricks
fill ~-10 ~-8 ~-3 ~-10 ~-5 ~3 deepslate_bricks
fill ~-6 ~-8 ~-3 ~-6 ~-5 ~3 deepslate_bricks
setblock ~-8 ~-8 ~-1 barrel
setblock ~-8 ~-8 ~1 barrel
# Fungus nursery east
fill ~6 ~-8 ~-2 ~9 ~-5 ~2 air
fill ~6 ~-9 ~-3 ~10 ~-9 ~3 moss_block
fill ~10 ~-8 ~-3 ~10 ~-5 ~3 deepslate_bricks
setblock ~7 ~-8 ~-1 brown_mushroom
setblock ~8 ~-8 ~1 red_mushroom
# Access shaft and ladder
fill ~-1 ~-7 ~-1 ~1 ~-2 ~1 air
fill ~-1 ~-8 ~-1 ~1 ~-8 ~1 stone_bricks
setblock ~0 ~-7 ~-1 ladder ["facing_direction"=2]
setblock ~0 ~-6 ~-1 ladder ["facing_direction"=2]
setblock ~0 ~-5 ~-1 ladder ["facing_direction"=2]
setblock ~0 ~-4 ~-1 ladder ["facing_direction"=2]
setblock ~0 ~-3 ~-1 ladder ["facing_direction"=2]
setblock ~0 ~-2 ~-1 ladder ["facing_direction"=2]
setblock ~-3 ~-8 ~-3 lantern
setblock ~3 ~-8 ~-3 lantern
setblock ~-3 ~-8 ~3 lantern
setblock ~3 ~-8 ~3 lantern
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fUnderground nest added: central chamber, storage alcove, fungus nursery and access shaft."}]}
