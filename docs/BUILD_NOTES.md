# Build notes — 0.2.0-dev

## Added

- A first in-game habitat construction function: `/function antfarm/build`.
- The prototype builds a 17×17 glass enclosure around the command executor, with a simple entrance, nest landmark, pond, and garden patch.
- Help text now documents the build command.
- Behavior/resource pack versions are aligned at 0.2.0.

## Test procedure

1. Import the behavior pack into a disposable Creative world.
2. Activate the pack and enable cheats.
3. Stand in a large, empty, flat area. The builder uses coordinates relative to the executing player and will replace blocks in its 17×17 footprint and the space above it.
4. Run `/function antfarm/build`.
5. Run `/function antfarm/help` to confirm command registration.
6. Check the Content Log for command errors.

## Compatibility and known limitations

- Bedrock function files and `tick.json` are supported formats; the official Microsoft tick.json guide confirms that tick functions run 20 times per second and execute before the world is fully loaded. The current tick function is intentionally empty to avoid unnecessary per-tick work.
- A `load.json` file is not part of the documented Bedrock function-pack entry-point format, so it is not used.
- The build function is a command-generated prototype, not a finished authored world. It does not generate a standalone world save or `.mcworld`.
- No custom ant entities, taming, riding, custom textures, or custom models are included yet.
- Bedrock 26.70 remains the target. Actual loading and in-game command validation still require testing in that exact client build.
