import { world, system } from "@minecraft/server";

const ISLAND_SPAWN = { x: 0, y: 180, z: 0 };
const WORLD_FLAG = "antfarm:island_v2_initialized";
let generationInProgress = false;

world.afterEvents.playerSpawn.subscribe((event) => {
  if (!event.initialSpawn) return;

  const player = event.player;
  system.runTimeout(() => {
    try {
      if (world.getDynamicProperty(WORLD_FLAG) === true) {
        player.teleport(ISLAND_SPAWN);
        return;
      }

      if (generationInProgress) {
        system.runTimeout(() => {
          try {
            player.teleport(ISLAND_SPAWN);
          } catch (error) {
            player.sendMessage("§c[Ant Farm] Could not move you to the island. Please rejoin the world.");
          }
        }, 40);
        return;
      }

      generationInProgress = true;
      player.teleport(ISLAND_SPAWN);

      try {
        player.runCommand("function antfarm/create");
        world.setDynamicProperty(WORLD_FLAG, true);
        player.sendMessage("§a[Ant Farm] First-time island setup complete!");
      } catch (error) {
        generationInProgress = false;
        player.sendMessage("§c[Ant Farm] Island setup failed. Check the Content Log and report the error.");
        return;
      }

      generationInProgress = false;
    } catch (error) {
      generationInProgress = false;
      try {
        player.sendMessage("§c[Ant Farm] Startup error: " + String(error));
      } catch (_) {
        // The player may have left while initialization was running.
      }
    }
  }, 20);
});