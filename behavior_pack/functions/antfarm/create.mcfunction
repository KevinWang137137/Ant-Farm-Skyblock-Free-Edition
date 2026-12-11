# Automatic one-time world setup. The script holds the player in spectator mode.
# Clear the Overworld below the island, then build the island at y=180.
function antfarm/clear_void
function antfarm/build
function antfarm/ecology
function antfarm/nest
function antfarm/start
function antfarm/progression
function antfarm/quest_start
function antfarm/ants
setworldspawn ~ ~ ~
spawnpoint @s ~ ~ ~
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fWelcome home! Your island, nest, starter task and ants are ready."}]}