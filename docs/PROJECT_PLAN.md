# Ant Farm Skyblock: Free Edition — Project Plan

## 1. Product definition

Create an original, free Minecraft Bedrock survival map built around the fantasy of being tiny inside a giant ant farm. The project takes inspiration from publicly described ideas in Lifeboat's Marketplace map, but all map geometry, scripts, textures, models, names, and implementation will be independently created.

## 2. Design pillars

1. **Scale is the main attraction.** Ordinary household or garden-scale objects should feel enormous from the player's perspective.
2. **Survival remains understandable.** Early tasks should be direct: gather, craft, explore, and unlock.
3. **Ants are gameplay partners.** Ants should have useful differences, not merely different appearances.
4. **Exploration has purpose.** Each ecological area should introduce resources, discoveries, or a new route.
5. **Progress should be visible.** Players should gradually expand their safe routes and options.

## 3. Initial world layout proposal

This is a design proposal, not a representation of the original Marketplace map.

- **Nest / starting chamber:** safe introduction area, basic storage, first resource loop.
- **Grassland enclosure:** first open area, basic food and building materials.
- **Damp soil passage:** darker underground route with fungi/soil-themed resources.
- **Garden edge:** plant-focused area with vertical obstacles and larger-than-life vegetation.
- **Water boundary:** a navigation hazard and a strong visual edge to the miniature world.
- **Hidden pockets:** optional discoveries that reward curiosity.

The first playable prototype should contain only the nest, one connected outdoor area, and a short underground route. Additional regions come after the core loop works.

## 4. Ant system proposal

Three original roles are planned:

- **Worker ant:** reliable general-purpose companion; intended for carrying or gathering support.
- **Scout ant:** exploration-oriented; intended to help locate points of interest.
- **Guard ant:** defensive companion; intended to help protect the player.

These are proposed roles. Exact stats, behaviors, taming rules, and riding implementation are not yet specified or implemented.

## 5. Core gameplay loop

1. Start in the nest with a small, deliberately limited set of resources.
2. Gather nearby materials and establish a safe route.
3. Find sugar as a planned taming resource.
4. Befriend an ant and use its role to reach or collect something new.
5. Explore a new ecological pocket.
6. Bring discoveries back to improve access, equipment, and survival options.
7. Find optional secrets as a parallel reward track.

## 6. First prototype acceptance criteria

The first playable milestone is not complete until:

- The world opens in the target Bedrock version without pack errors.
- The player spawns inside the intended starting chamber.
- The chamber has a readable exit and a visible miniature-world boundary.
- At least one nearby resource loop can be completed without commands.
- The player can leave, explore, and return safely.
- The world can be saved, closed, and reopened without losing progress.

Ant entities and riding are deliberately outside this first milestone.

## 7. Technical structure

- `behavior_pack/`: entity definitions, functions, loot, recipes, and gameplay logic.
- `resource_pack/`: original textures, models, animations, sounds, and localization.
- `world/`: world source files and export notes.
- `docs/`: design, compatibility notes, test cases, and changelog.

Pack manifests are initial scaffolding. Their declared minimum engine version and any future Script API dependencies must be checked against the exact target game build before a playable release.

## 8. Compatibility and testing policy

- Target stated by the project owner: Bedrock 26.70.
- Test in the actual target client before calling a build compatible.
- Keep behavior and resource pack UUIDs stable across updates.
- Increase pack version numbers when publishing updates.
- Record known issues rather than hiding them.
- Do not label an untested archive as a playable release.

## 9. Originality and asset policy

Do not copy or extract the original Marketplace world's world file, proprietary code, textures, models, sounds, or other protected assets. Use original assets and independently authored implementations. Public descriptions may inform the high-level inspiration, but not be treated as a complete technical specification.
