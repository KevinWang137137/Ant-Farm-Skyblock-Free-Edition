# Ant Farm Skyblock: Free Edition

🐜 A free, unofficial fan-made Minecraft Bedrock add-on and map prototype inspired by the public concept of Lifeboat's Ant Farm Skyblock.

**Target:** Minecraft Bedrock 26.70  
**Build:** v0.1.0-alpha.7  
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
- Use the user's supplied Ant Farm Skyblock artwork as the icon for both behavior and resource packs.
- A 192 × 192 cleared vertical area beneath the island, including the bedrock layer at Y=-64, to prevent access to ordinary terrain and underground resources below the start area.

## Important limitations

- The cleared area is a large square around the island, not a replacement for Minecraft's native world generator. Terrain can still exist beyond its boundary.
- The bedrock layer at Y=-64 is also removed inside the cleared 192 × 192 area; the area is void from Y=-64 through Y=179.
- The build workflow checks JSON, JavaScript syntax and archive integrity. It cannot replace testing in the exact Bedrock client.
- Bedrock 26.70 is the target version; compatibility must be confirmed in-game.
- Use a **new test world** for the cleanest test. Alpha.5 uses a new initialization flag. For reliable testing, create a new world rather than reusing a world initialized by an earlier alpha.
- Ant AI, taming, riding and the full quest progression remain prototype features.

This independent fan project is not affiliated with Lifeboat or Mojang and contains no extracted proprietary assets from the Marketplace map.

Alpha 7 waits for the player to finish loading, keeps them in spectator mode during setup, verifies the island surface at 0,179,0 before setting the initialized flag, and sets both the world default spawn and each joining player's spawn point to the island.


Alpha 7 fixes a startup TypeError by reading Entity.isValid as a boolean property rather than calling it as a function. This restores the automatic island initialization path; verify in a new Bedrock world.


Alpha 7 expands the island surface to 64×64 blocks, adds a continuous seven-block-high glass perimeter wall, and loads the 64×64 island footprint with a temporary ticking area before clearing the full vertical column from Y=-64 through Y=179 (including bedrock). The temporary ticking area is removed after generation.
