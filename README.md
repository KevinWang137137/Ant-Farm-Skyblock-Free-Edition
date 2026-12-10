# Ant Farm Skyblock: Free Edition

🐜 A free, unofficial fan-made Minecraft Bedrock add-on and map prototype inspired by the public concept of Lifeboat's Ant Farm Skyblock.

**Target:** Minecraft Bedrock 26.70  
**Status:** Development prototype; runtime compatibility and a complete downloadable world are not yet verified.

## Quick setup

1. Create a **new Creative world** with cheats enabled.
2. Activate both the Ant Farm behavior pack and resource pack.
3. Stand in a large, empty flat area where the habitat should be centered.
4. Run `/function antfarm/create` to build the habitat, ecology pockets and underground nest, initialize progression, and start the first task.
5. Run `/function antfarm/ants` to summon the worker, scout and guard ants.

For manual building, run `/function antfarm/build`, `/function antfarm/ecology`, and `/function antfarm/nest` in that order from the same center position.

## Prototype systems

- Glass habitat with a garden, pond, path and landmarks.
- Four miniature ecology pockets: damp moss, leaf litter, dry sand and gravel edge.
- Underground nest with a central chamber, storage alcove, fungus nursery and access shaft.
- Three original ant roles: worker, scout and guard.
- Starter task, shared progression objectives and optional hidden cache.

Feed **sugar** to an ant to attempt taming. Interact with a tamed ant to attempt riding. Ant AI, taming and riding still require in-client verification.

## Important warnings and limitations

- **Use a disposable test world.** Construction functions replace blocks within their footprints and nearby underground volume.
- There is no complete world save or verified `.mcworld` artifact yet; this repository currently packages the behavior and resource packs as an add-on.
- Bedrock 26.70 is the target, not a verified compatibility claim. Check the Content Log in the exact client build.
- The progression and sugar reward functions are prototypes, not a finished quest economy.

This independent fan project is not affiliated with Lifeboat or Mojang and contains no extracted proprietary assets from the Marketplace map.
