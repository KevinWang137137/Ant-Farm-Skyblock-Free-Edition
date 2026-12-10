# Ant Farm Skyblock: Free Edition

🐜 A free, unofficial fan-made Minecraft Bedrock map inspired by the public concept of Lifeboat's Ant Farm Skyblock.

**Target:** Minecraft Bedrock 26.70  
**Status:** Development prototype; runtime compatibility and final world packaging are not yet verified.

## Prototype setup

Use a new Creative world with cheats enabled and activate both packs. In a large, empty flat area, stand at one fixed center for the first three commands:

1. `/function antfarm/build` — glass habitat, pond, garden and landmarks.
2. `/function antfarm/ecology` — four ecological pockets.
3. `/function antfarm/nest` — underground chamber, storage, fungus nursery and access shaft.
4. `/function antfarm/start` — calm survival rules.
5. `/function antfarm/progression` — shared scoreboard objectives.
6. `/function antfarm/quest_start` — first task and starter supplies.
7. `/function antfarm/ants` — summon worker, scout and guard ants.
8. `/function antfarm/secret` — optional hidden cache.
9. `/function antfarm/help` — command list.

Feed **sugar** to an ant to attempt taming. Interact with a tamed ant to mount it. The worker follows at a standard pace, the scout is faster, and the guard has a basic hostile-mob defense goal. These are original project roles.

**Warning:** construction functions replace blocks in their footprints and nearby underground volume. Use a disposable test world.

## Current limitations

- Custom ants now have behavior and client entity definitions plus a simple original pixel-art texture/model. Visual appearance, AI and riding still require in-client testing.
- The progression and sugar reward functions are prototypes, not a finished quest economy.
- There is no complete world save or verified `.mcworld` artifact yet.
- Bedrock 26.70 is the target, not a verified compatibility claim. Check the Content Log in the exact client build.

This independent fan project is not affiliated with Lifeboat or Mojang and contains no extracted proprietary assets from the Marketplace map.
