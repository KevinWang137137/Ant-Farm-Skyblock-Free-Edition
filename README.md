# Ant Farm Skyblock: Free Edition

🐜 A free, unofficial fan-made Minecraft Bedrock map inspired by the public concept of Lifeboat's Ant Farm Skyblock.

**Target:** Minecraft Bedrock 26.70  
**Status:** Development prototype. It contains command-built habitat systems and an initial progression loop; it is not yet a verified release or a finished .mcworld.

## Current build sequence

Use a **new Creative test world** with cheats enabled and both packs activated. Stand in a large, empty, flat area and keep the same center position for the first three commands:

1. /function antfarm/build — 17×17 glass habitat, entrance, pond, garden and landmarks.
2. /function antfarm/ecology — damp moss, leaf litter, dry sand and gravel-edge pockets.
3. /function antfarm/nest — underground central chamber, storage alcove, fungus nursery and access shaft.
4. /function antfarm/start — calm survival rules and title.
5. /function antfarm/progression — initializes shared scoreboard objectives.
6. /function antfarm/quest_start — grants the first basic supply and starts the first task.
7. /function antfarm/secret — reveals an optional cache below the southeast gravel pocket.
8. /function antfarm/help — lists available functions.

**Warning:** build functions replace blocks in their footprints and nearby underground volume. Use a disposable test world and do not run them inside an existing base.

## Gameplay design

- Tiny-scale survival inside a glass-bounded habitat.
- Four distinct ecological pockets with different terrain and plant palettes.
- An underground nest with a central chamber, storage, nursery and access shaft.
- Early survival supplies and a simple shared progression scoreboard.
- An optional hidden cache.
- Planned original ant companions: worker (gathering), scout (exploration), and guard (defense).
- Planned sugar-based bonding and ant riding.

The ant companion system, custom models/textures, automatic resource loops, final world spawn configuration and .mcworld packaging are not yet complete. The sugar-token function is a prototype reward hook, not an implemented taming mechanic.

## Project structure

- behavior_pack/ — functions and future entity/recipe/loot definitions.
- resource_pack/ — original models, textures, sounds and localization.
- docs/ — design, build and test notes.
- world/ — planned world source and export preparation.

## Compatibility and originality

Bedrock 26.70 is the target, not a verified compatibility claim. Load the packs in that exact client build and inspect the Content Log before calling a build tested.

This independent fan project is not affiliated with, endorsed by, or sponsored by Lifeboat or Mojang. It does not include ripped files, code, textures, models, sounds or other proprietary assets from the original Marketplace map.
