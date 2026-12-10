# One-command prototype setup. Stand at the desired habitat center in a disposable test world.
function antfarm/build
function antfarm/ecology
function antfarm/nest
function antfarm/start
function antfarm/progression
function antfarm/quest_start
setworldspawn ~ ~ ~
spawnpoint @s ~ ~ ~
tellraw @s {"rawtext":[{"text":"§a[Ant Farm] §fThe first habitat is ready. Use /function antfarm/ants when you want to meet the three ant roles."}]}
