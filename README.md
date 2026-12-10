# Ant Farm Skyblock: Free Edition

🐜 A free, unofficial fan-made Minecraft Bedrock map inspired by the public concept of Lifeboat's Ant Farm Skyblock.

**Target:** Minecraft Bedrock 26.70  
**Status:** Early development — command-built habitat and ecology prototype; not yet a finished world or downloadable `.mcworld`.

## Current prototype

In a disposable Creative test world with the behavior pack active and cheats enabled:

1. Stand in a large, empty, flat area.
2. Run `/function antfarm/build` to construct a 17×17 glass enclosure around your position.
3. Without moving from the center, run `/function antfarm/ecology` to add four small ecology pockets: damp moss, leaf litter, dry sand, and a gravel edge.
4. Run `/function antfarm/help` to view the available commands.
5. Run `/function antfarm/start` to apply the intended calm starting rules.

**Warning:** these build functions replace blocks in their footprints and the space above them. Test away from existing builds.

## Project goals

- Build a miniature ant-farm survival world with a clear sense of scale.
- Create several distinct ecological areas to explore.
- Add three original ant variants with different gameplay roles.
- Develop a sugar-based taming loop and ant riding.
- Build resource progression, secrets, and optional multiplayer support.
- Package the finished map as an importable `.mcworld`.

This is an independent fan project. It is not affiliated with, endorsed by, or sponsored by Lifeboat or Mojang. It will not include ripped files, code, textures, or other proprietary assets from the original Marketplace map.

## Repository layout

- `behavior_pack/` — gameplay logic and data.
- `resource_pack/` — original textures, models, sounds, and language files.
- `docs/` — design decisions, implementation notes, and test records.
- `world/` — world-building source and export preparation.

## Development milestones

1. **Foundation:** repository structure, pack manifests, and design specification.
2. **World prototype:** spawn area, glass farm boundary, scale landmarks, and first survival loop.
3. **Ecology:** distinct regions, resources, and exploration routes.
4. **Ant gameplay:** three ant types, taming, riding, and abilities.
5. **Progression:** crafting, secrets, rewards, and multiplayer testing.
6. **Release:** compatibility checks and a tested `.mcworld` package.

See [the project plan](docs/PROJECT_PLAN.md) for the initial design and acceptance criteria.

## Compatibility

Bedrock 26.70 is the target, not a verified compatibility claim. The pack must be loaded in that exact client build and checked with the Content Log before any release is described as tested.
