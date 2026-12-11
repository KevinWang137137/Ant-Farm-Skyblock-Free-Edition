# Load the island footprint while clearing so fill commands can reach every chunk.
tickingarea add circle 0 180 0 4 antfarm_island true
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
tickingarea remove antfarm_island
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fWelcome! Your expanded island, glass perimeter, nest, tasks and ants are ready."}]}
