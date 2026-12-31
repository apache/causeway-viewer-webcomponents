# Apache Causeway Web Components viewer

Work from this viewer repository root, including when checked out inside Causeway.
Use these verification instructions for viewer changes and leave the parent gitlink alone.
Write Markdown prose with one sentence per source line.
Follow the [branch and commit standard](.agents/standards/commit-messages.md).

## OpenSpec

OpenSpec is optional.
Follow the [workflow standard](.agents/standards/openspec-workflow.md) and the local skills in `.agents/skills/`.
Start with `$openspec` for routing or `$openspec-oneshot` to run through archive.
Keep one active change per worktree.
By default have a second agent independently run `openspec-review` after implementation and before archive.
Commit its report separately and only push on request.
Keep current specs and archived changes in version control.

## Verification by scope

Run applicable checks and report failures, skips and unverified behaviour.
Check `git diff --check` and `git diff --cached --check`.

- For docs and agent instructions alone, check formatting, links, examples and skill references without building Java.
- For OpenSpec run `openspec validate "<name>" --type change --strict` before archive and validate affected main specs after sync.
- For builds follow the [viewer README](README.adoc) and [verification workflow](.github/workflows/verify.yml).
  Check `mvn --version`, `node --version` and `npm --version` against JDK 21, Maven 3.9.13, Node 26 and npm 11.
  Set `CAUSEWAY` to a separate core checkout at [.github/framework-revision](.github/framework-revision) with its optional viewer disabled.
  Install the supplemental model and core snapshot into the same temporary Maven repository as the viewer using the README steps.
  With that repository in `repo`, run `mvn -Dmaven.repo.local="$repo" -pl foundation -am verify`, replacing foundation with affected modules and consumers.
  For reactor changes reproduce CI with `bash .github/verify.sh "$CAUSEWAY" "$(mktemp -d)"`.
- For foundation browser-package tests run `(cd foundation && node --test --test-concurrency=1)`.
- For Petclinic acceptance use the README test selections with `playwright` for HTMX, `playwright-vue` for Vue or `run-sample-vue-petclinic-secured` for secured Vue.
  Check Chromium availability and confirm the selected suites ran.

## Updating shared skills

The [lock](.agents/upstream.lock) records the reviewed [shared skills](https://github.com/apache/causeway-agent-skills) revision.
Propose shared changes upstream and keep project instructions here.
From this repository root, set `tool` to the reviewed checkout's absolute `scripts/sync.sh` path and `revision` to its full commit ID.
Preview with `"$tool" --revision "$revision"`, review the diff, then run `"$tool" --revision "$revision" --apply` and repeat the preview.
Use the default layout without `--harness` and commit the managed files and lock together.
