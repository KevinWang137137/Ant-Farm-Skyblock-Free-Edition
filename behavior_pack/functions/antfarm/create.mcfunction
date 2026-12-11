# Generate the island using the same command flow as the known-working alpha.6.
# Clear the footprint first, then build the platform and its contents.
function antfarm/clear_void
function antfarm/build
function antfarm/ecology
function antfarm/nest
function antfarm/start
function antfarm/progression
function antfarm/quest_start
function antfarm/ants
setworldspawn 0 180 0
spawnpoint @s 0 180 0
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fWelcome! Your expanded island, glass perimeter, nest, tasks and ants are ready."}]}
