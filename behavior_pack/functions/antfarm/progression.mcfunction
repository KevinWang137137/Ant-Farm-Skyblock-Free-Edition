scoreboard objectives add af_sugar dummy
scoreboard objectives add af_discovery dummy
scoreboard objectives add af_ants dummy
scoreboard objectives add af_stage dummy
scoreboard players set @a af_sugar 0
scoreboard players set @a af_discovery 0
scoreboard players set @a af_ants 0
scoreboard players set @a af_stage 0
scoreboard objectives setdisplay sidebar af_stage
tellraw @a {"rawtext":[{"text":"§6[Ant Farm] §fProgression initialized. Gather resources, explore the habitats, and return discoveries to the nest."}]}
