import { world, system, GameMode } from "@minecraft/server";

const ISLAND_SPAWN = { x: 0, y: 180, z: 0 };
const ISLAND_SURFACE = { x: 0, y: 179, z: 0 };
const WORLD_FLAG = "antfarm:island_v4_verified";
let generationInProgress = false;
const waitingPlayers = new Set();

function isIslandBuilt(dimension) {
  try {
    const block = dimension.getBlock(ISLAND_SURFACE);
    return block !== undefined && block !== null && block.typeId === "minecraft:grass_block";
  } catch (_) {
    return false;
  }
}

function finishPlayer(player) {
  if (!player.isValid()) return;
  player.teleport(ISLAND_SPAWN, { dimension: world.getDimension("overworld") });
  player.setSpawnPoint({ ...ISLAND_SPAWN, dimension: world.getDimension("overworld") });
  player.setGameMode(GameMode.survival);
  player.sendMessage("§a[Ant Farm] You are now on the island. Welcome!");
}

function holdPlayerSafe(player) {
  if (!player.isValid()) return;
  player.setGameMode(GameMode.spectator);
  player.teleport(ISLAND_SPAWN, { dimension: world.getDimension("overworld") });
}

function waitForIsland(player, attempts = 0) {
  system.runTimeout(() => {
    try {
      if (!player.isValid()) return;
      if (world.getDynamicProperty(WORLD_FLAG) === true && isIslandBuilt(world.getDimension("overworld"))) {
        finishPlayer(player);
        waitingPlayers.delete(player.id);
        return;
      }
      if (attempts >= 180) {
        player.sendMessage("§c[Ant Farm] Island generation has not been verified. You are still safe in spectator mode. Rejoin to retry; check the Content Log if it repeats.");
        waitingPlayers.delete(player.id);
        return;
      }
      waitForIsland(player, attempts + 1);
    } catch (error) {
      if (player.isValid()) player.sendMessage("§c[Ant Farm] Spawn error: " + String(error));
      waitingPlayers.delete(player.id);
    }
  }, 20);
}

world.afterEvents.playerSpawn.subscribe((event) => {
  if (!event.initialSpawn) return;
  const player = event.player;
  // Let the player entity and its dimension finish loading before teleporting or running commands.
  system.runTimeout(() => {
    try {
      if (!player.isValid()) return;
      const overworld = world.getDimension("overworld");
      if (world.getDynamicProperty(WORLD_FLAG) === true && isIslandBuilt(overworld)) {
        finishPlayer(player);
        return;
      }

      holdPlayerSafe(player);
      if (waitingPlayers.has(player.id)) return;
      waitingPlayers.add(player.id);

      if (generationInProgress) {
        waitForIsland(player);
        return;
      }

      generationInProgress = true;
      try {
        player.sendMessage("§e[Ant Farm] Preparing your island...");
        const result = player.runCommand("function antfarm/create");
        if (!result || result.successCount < 1) {
          throw new Error(result?.statusMessage || "The island function did not report success.");
        }
        // Do not mark the world initialized until the expected island surface exists.
        system.runTimeout(() => {
          try {
            if (!player.isValid()) return;
            if (!isIslandBuilt(overworld)) {
              throw new Error("Expected grass island block was not found at 0,179,0.");
            }
            world.setDynamicProperty(WORLD_FLAG, true);
            world.setDefaultSpawnLocation(ISLAND_SPAWN);
            for (const p of world.getAllPlayers()) {
              if (waitingPlayers.has(p.id)) {
                finishPlayer(p);
                waitingPlayers.delete(p.id);
              }
            }
          } catch (error) {
            player.sendMessage("§c[Ant Farm] Island generation failed verification: " + String(error));
            player.sendMessage("§cYou are safe in spectator mode. Rejoin after fixing the issue to retry.");
            waitingPlayers.delete(player.id);
          } finally {
            generationInProgress = false;
          }
        }, 2);
      } catch (error) {
        generationInProgress = false;
        waitingPlayers.delete(player.id);
        player.sendMessage("§c[Ant Farm] Island setup command failed: " + String(error));
        player.sendMessage("§cYou are safe in spectator mode. Rejoin to retry after checking the Content Log.");
      }
    } catch (error) {
      generationInProgress = false;
      try { player.sendMessage("§c[Ant Farm] Startup error: " + String(error)); } catch (_) {}
    }
  }, 20);
});
