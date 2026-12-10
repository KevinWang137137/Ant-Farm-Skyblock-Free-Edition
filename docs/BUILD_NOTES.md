# Build and test notes

## One-command prototype setup
- Create a new Creative world with cheats enabled and activate both packs.
- Stand at the intended habitat center in a large, empty flat area.
- Run `/function antfarm/create`.
- The setup function builds the habitat, ecology pockets and underground nest, applies calm survival settings, initializes objectives and starts the first task.

## Individual systems
- Habitat: `/function antfarm/build`
- Ecology: `/function antfarm/ecology`
- Underground nest: `/function antfarm/nest`
- Setup/progression: `/function antfarm/start`, `/function antfarm/progression`, `/function antfarm/quest_start`
- Ants: `/function antfarm/ants`
- Secret: `/function antfarm/secret`

## Required in-client validation
1. Load both packs in a disposable Bedrock 26.70 world with cheats enabled.
2. Run the one-command setup, or run build, ecology and nest at one fixed center point.
3. Check Content Log for entity JSON, geometry, texture and component errors.
4. Summon each ant with `/summon antfarm:worker_ant`, `/summon antfarm:scout_ant`, and `/summon antfarm:guard_ant`.
5. Feed sugar and verify tame state; interact and verify riding; test follow and guard targeting.
6. Verify scoreboard and functions, then save/reopen the world.

## Known limitations
- No complete world save or verified `.mcworld` exists yet.
- The model uses one shared pixel texture and a simple blocky geometry; polish and animation are still needed.
- Entity component compatibility and rider control must be confirmed in the target client.
- Sugar reward is a prototype hook, not an inventory-validated trade.
- Do not call this build tested until the above checks pass.
