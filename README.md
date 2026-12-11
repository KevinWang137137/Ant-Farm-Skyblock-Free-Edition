# Ant Farm Skyblock: Free Edition

🐜 A free, unofficial fan-made Minecraft Bedrock add-on and map prototype inspired by the public concept of Lifeboat's Ant Farm Skyblock.

**Target:** Minecraft Bedrock 26.70  
**Build:** v0.1.0-alpha.4 (pending reference icon asset)  
**Status:** Safer automatic island start with a cleared void area; requires in-client testing.

## Quick start

1. Import the .mcaddon file into Minecraft Bedrock.
2. Create a **new world**.
3. Activate both the Ant Farm behavior pack and resource pack.
4. Enable cheats for this alpha build.
5. Enter the world. The add-on temporarily places the first player in spectator mode, clears the terrain beneath the island, builds the island, and then switches the player to survival on the grass platform. No setup command is required.

The initialization runs once per world. The island spawn is saved at the center of the platform.

## Current prototype content

- Floating natural island with a tapered dirt-and-stone underside.
- Grassland, path, small pond, mossy area, tree and starter work area.
- Underground nest with central chamber, storage alcove, fungus nursery and access shaft.
- Worker, scout and guard ant entity prototypes.
- Starter task and progression prototype.
- Pack icons will use the requested artwork from the upper-left corner of the user's supplied reference image.
- A 192 × 192 cleared vertical area beneath the island, including the bedrock layer at Y=-64, to prevent access to ordinary terrain and underground resources below the start area.

## Important limitations

- The cleared area is a large square around the island, not a replacement for Minecraft's native world generator. Terrain can still exist beyond its boundary.
- The bedrock layer at Y=-64 is also removed inside the cleared 192 × 192 area; the area is void down to the bottom build limit.
- The build workflow checks JSON, JavaScript syntax and archive integrity. It cannot replace testing in the exact Bedrock client.
- Bedrock 26.70 is the target version; compatibility must be confirmed in-game.
- Use a **new test world** for the cleanest test. Alpha.3 uses a new initialization flag, so worlds previously initialized by alpha.2 will also attempt the new setup on the next first-spawn event.
- Ant AI, taming, riding and the full quest progression remain prototype features.

This independent fan project is not affiliated with Lifeboat or Mojang and contains no extracted proprietary assets from the Marketplace map.