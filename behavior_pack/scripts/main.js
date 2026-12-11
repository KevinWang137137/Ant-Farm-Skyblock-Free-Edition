import { world, system } from "@minecraft/server";

const ISLAND_SPAWN = { x: 0, y: 180, z: 0 };
const WORLD_FLAG = "antfarm:island_v3_initialized";
let generationInProgress = false;

function waitForIsland(player, attempts = 0) {
  system.runTimeout(() => {
    try {
      if (world.getDynamicProperty(WORLD_FLAG) === true) {
        player.teleport(ISLAND_SPAWN);
        player.runCommand("gamemode survival @s");
        player.sendMessage("§a[Ant Farm] Welcome to your island!");
        return;
      }
      if (attempts >= 120) {
        player.sendMessage("§c[Ant Farm] Island setup is taking too long. You are safe in spectator mode; please rejoin or check the Content Log.");
        return;
      }
      waitForIsland(player, attempts + 1);
    } catch (error) {
      // The player may have left while the island was being generated.
    }
  }, 20);
}

world.afterEvents.playerSpawn.subscribe((event) => {
  if (!event.initialSpawn) return;
  const player = event.player;
  system.runTimeout(() => {
    try {
      if (world.getDynamicProperty(WORLD_FLAG) === true) {
        player.teleport(ISLAND_SPAWN);
        return;
      }
      // Spectator mode prevents falling while the void is cleared and the island is built.
      player.runCommand("gamemode spectator @s");
      player.teleport(ISLAND_SPAWN);
      if (generationInProgress) {
        waitForIsland(player);
        return;
      }
      generationInProgress = true;
      try {
        player.runCommand("function antfarm/create");
        world.setDynamicProperty(WORLD_FLAG, true);
        player.teleport(ISLAND_SPAWN);
        player.runCommand("gamemode survival @s");
        player.sendMessage("§a[Ant Farm] Your island is ready. Have fun!");
      } catch (error) {
        player.sendMessage("§c[Ant Farm] Island setup failed. You are safe in spectator mode. Check the Content Log.");
      } finally {
        generationInProgress = false;
      }
    } catch (error) {
      generationInProgress = false;
      try {
        player.sendMessage("§c[Ant Farm] Startup error: " + String(error));
      } catch (_) {
        // The player may have left during startup.
      }
    }
  }, 1);
});