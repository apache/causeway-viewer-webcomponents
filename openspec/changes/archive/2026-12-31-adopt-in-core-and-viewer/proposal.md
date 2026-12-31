## Why

A standalone viewer contributor needs the same reviewed OpenSpec workflow as a core contributor.
The viewer also needs its own verification guidance when checked out beneath core.

## What Changes

- Adopt the shared skill directories, standards, notices and lock as ordinary files using the same source commit as the core pilot.
- Add a local `AGENTS.md` for the viewer's Maven, Node, browser and OpenSpec checks.
- Exercise discovery and instruction selection in Codex and Pi from standalone and nested viewer roots.

## Capabilities

### New Capabilities

- `viewer-agent-skills` defines standalone availability and the viewer's local instructions in both checkout layouts.

### Modified Capabilities

None.

## Impact

This is the viewer companion to `adopt-in-core-and-viewer` in [apache/causeway](https://github.com/apache/causeway) under [CAUSEWAY-4088](https://issues.apache.org/jira/browse/CAUSEWAY-4088).
Keep the viewer's existing specs, archives, builds, compatibility pins and CI intact.
The pilot requires no changes to a parent checkout.
