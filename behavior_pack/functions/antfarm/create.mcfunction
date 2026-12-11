# Automatic one-time world setup. Called by the first-spawn script.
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