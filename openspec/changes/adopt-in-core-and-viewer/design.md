## Context

The viewer at `c3acf39` has its own OpenSpec history and [build instructions](../../../README.adoc).
It lacks the shared skill tree and project-level agent guidance.
The parent framework checkout can supply a second copy of the same skill names.

## Goals / Non-Goals

Make standalone clones self-contained and make the viewer the source of verification guidance when a session starts inside its checkout.
Preserve the [migrated history](../archive/2026-12-24-migrate-viewer-openspec-history/design.md), CI and framework compatibility selection.
Do not require a shared checkout after adoption or change core's viewer pin.

## Decisions

### Install the pilot revision

Use the same [merged source](https://github.com/apache/causeway-agent-skills/commit/55d9a3a451f65ca50c9bae48f88ee7e0e3ee1c59) as the core companion.
From the viewer root set `tool` to the reviewed shared checkout's `scripts/sync.sh`.

```sh
revision=55d9a3a451f65ca50c9bae48f88ee7e0e3ee1c59
"$tool" --revision "$revision"
"$tool" --revision "$revision" --apply
"$tool" --revision "$revision"
```

Expect 18 new files including the notices and lock.
Use no harness flag or compatibility links.
Verify a repeat produces no changes, all managed file hashes and modes match, and the lock is byte-identical to core's candidate.

### Keep local instructions independent

Point `AGENTS.md` at the copied workflow and commit standards and describe optional OpenSpec use and independent review.
Refer to the viewer README and verification workflow for JDK 21, Node 26, npm 11, the compatible framework snapshot, supplemental model bootstrap and the standalone reactor.
Separate documentation checks, targeted Java and Node tests, and optional browser profiles.
Avoid relying on a parent checkout, developer-specific directories or core's reactor commands.

### Test both checkout layouts

Use fresh standalone and nested clones with a separate user configuration for each harness and no globally installed Causeway skills.
For the nested case initialise the submodule in a disposable core pilot clone, then select this viewer candidate inside it.
Keep the parent's gitlink unchanged.
In both layouts start Codex and Pi at the viewer root and record versions, discovered skill names and paths, and resolved local instructions.
Use a disposable documentation change containing a broken link for exploration and independent review.
Confirm the agent identifies the defect and applies viewer verification guidance without writing to the parent.
Keep test artifacts out of the real checkout.

## Risks / Trade-offs

Parent discovery can mask missing viewer files or expose duplicate commands.
Verify the actual harness output and report any unavailable live checks separately.
Rollback restores the prior viewer tree independently of core.
