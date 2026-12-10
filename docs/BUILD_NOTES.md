# Build notes — 0.3.0-dev

## Added

- `/function antfarm/build`: creates the 17×17 glass habitat shell and initial landmarks.
- `/function antfarm/ecology`: adds four distinct miniature ecology pockets: damp moss, leaf litter, dry sand, and gravel edge.
- Help and README now document the recommended build order.
- Behavior/resource pack versions remain aligned at 0.2.0 pending the next manifest bump after runtime validation.

## Test procedure

1. Import the behavior pack into a disposable Creative world.
2. Activate the pack and enable cheats.
3. Stand in a large, empty, flat area.
4. Run `/function antfarm/build`.
5. Without moving, run `/function antfarm/ecology`.
6. Run `/function antfarm/help` and check the Content Log for command errors.

## Compatibility and known limitations

- This is a command-generated construction prototype, not a finished authored world or a `.mcworld` export.
- The ecology pockets use vanilla Bedrock block identifiers; actual execution still needs validation in the target 26.70 client.
- No custom ant entities, taming, riding, custom textures, or custom models are included yet.
- Bedrock 26.70 remains the target, not a verified compatibility claim.
