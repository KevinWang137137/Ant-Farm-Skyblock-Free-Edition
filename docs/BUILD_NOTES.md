# Build notes — 0.1.1-dev

## Added in this development pass

- Behavior pack load and tick function entry points.
- A manual start function for the initial survival atmosphere.
- A help function documenting the current test commands.

## How to test the behavior pack

1. Import or copy the behavior pack into the Bedrock development behavior-pack directory.
2. Create a disposable Creative test world in the target Bedrock client.
3. Activate the behavior pack.
4. Run `/function antfarm/help`, then `/function antfarm/start`.
5. Re-enter the world and confirm the pack loads without content-log errors.

## Important limitations

- This is not yet a world save or a `.mcworld` export.
- The first nest, glass enclosure, terrain, and resource layout still need to be built in a world editor or in-game.
- No custom ant entity is included yet; it will be added only with a matching tested resource-pack entity definition and original model/texture.
- Bedrock 26.70 compatibility is a target, not a verified claim. The pack must be opened in that exact client build and checked before release.
