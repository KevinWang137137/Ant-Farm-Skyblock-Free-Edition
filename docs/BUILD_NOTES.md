# Build and test notes

## Current repository state

- Target client: Minecraft Bedrock 26.70 (not yet verified in-game).
- Behavior and resource pack manifests are present.
- Habitat builder: /function antfarm/build.
- Ecology pockets: /function antfarm/ecology.
- Underground nest: /function antfarm/nest.
- Setup and progression: /function antfarm/start, /function antfarm/progression, /function antfarm/quest_start.
- Optional cache: /function antfarm/secret.

## Recommended test order

1. Create a disposable Creative world in Bedrock 26.70.
2. Enable cheats and activate both packs.
3. Run build, ecology and nest from one fixed center point.
4. Check for unknown block identifiers or command syntax errors in chat and Content Log.
5. Run setup/progression functions and confirm scoreboard objectives initialize.
6. Inspect the nest access shaft, chamber, storage alcove and nursery.
7. Save, exit, reopen and confirm the build persists.

## Known limitations

- The project is not a complete world save and has no verified .mcworld artifact yet.
- The three original ant entities, custom models/textures, sugar taming, riding, and role-specific AI remain to be implemented.
- reward_sugar is a prototype reward hook and can be called repeatedly; it is not an inventory-validated exchange.
- Block IDs and block-state syntax must be checked in the target client.
- No claim of Bedrock 26.70 runtime testing is made by repository-only checks.
