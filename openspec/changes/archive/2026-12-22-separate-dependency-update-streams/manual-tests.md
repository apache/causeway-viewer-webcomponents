# Viewer maintenance checks

Use disposable clones, JDK 21, Maven 3.9.13, Node 26, npm 11, Git, Ruby with REXML and Minitest, Python 3 and GitHub CLI.
Run commands in the viewer root.
Discard temporary clones and caches afterwards.
Do not publish test fixtures.

## MT-1 — Manifest and frontend coverage

[Viewer update coverage](specs/viewer-dependency-updates/spec.md#requirement-viewer-update-coverage)

**Given** a clean clone and a base commit saved as BASE.

**When** running `ruby .github/coverage.rb` and `ruby .github/test-coverage.rb`, then committing a whitespace change to foundation/pdfjs/package.json and running `bash .github/frontend.sh "$BASE"`.

**Then** eleven POMs, eight npm pairs and the workflows are listed and PDF.js regenerates cleanly.
Commit a stale line to foundation/pdfjs/generated/licenses/THIRD-PARTY.json and repeat the frontend command.
Expect failure identifying the licence diff.

Result:

## MT-2 — Snapshot provenance

[Reproducible snapshot verification](specs/viewer-dependency-updates/spec.md#requirement-reproducible-snapshot-verification)

**Given** a fresh core checkout at the recorded revision in the absolute path CAUSEWAY.

**When** running `bash .github/test-verify.sh` and `bash .github/verify.sh "$CAUSEWAY" "$(mktemp -d)"`.

**Then** the negative cases reject a wrong SHA, PR override, wrong version and failed upstream install.
The ordinary run reports both revisions and 4.0.0-SNAPSHOT and verifies the viewer against locally installed artifacts.

Result:

## MT-3 — Compatibility and promotion

[Development branch compatibility](specs/viewer-dependency-updates/spec.md#requirement-development-branch-compatibility) and [promotion](specs/viewer-dependency-updates/spec.md#requirement-automatic-promotion-of-compatible-core-revisions)

**Given** core checked out at 758ef25c3acf199d830c74dec8942e113705f61c.

**When** running `bash .github/verify.sh "$CAUSEWAY" "$(mktemp -d)" "$(git -C "$CAUSEWAY" rev-parse HEAD)"` and `python3 -B .github/test-promote.py`.

**Then** the compatibility build verifies the exact pair.
The simulated promotion uses one PR, ignores superseded results and preserves the merged baseline until verification permits merge.

Result:

## MT-4 — Hosted controls and update routing

[Viewer update coverage](specs/viewer-dependency-updates/spec.md#requirement-viewer-update-coverage) and [promotion](specs/viewer-dependency-updates/spec.md#requirement-automatic-promotion-of-compatible-core-revisions)

**Given** the workflows and Dependabot configuration on viewer main.

**When** inspecting the scheduled update logs, a real bot PR and the Check Causeway main run following a push.

**Then** all manifests are considered, the viewer-only PR verifies in this repository and any baseline PR changes just the revision.
Confirm the linked build, required verification on the proposed SHA, permissions fallback, absence of duplicate PRs on repeat and unchanged framework gitlink.
Record alerts, automated security fixes and any needed administrator action separately.
Hosted results remain *unverified* until rollout.

Result:

## MT-5 — Browser tooling and retained branches

[Viewer update coverage](specs/viewer-dependency-updates/spec.md#requirement-viewer-update-coverage) and [promotion](specs/viewer-dependency-updates/spec.md#requirement-automatic-promotion-of-compatible-core-revisions)

**Given** clean disposable clones and an available Chromium download.

**When** repeating MT-1 with foundation/vaadin-grid and vue separately and running `python3 -B .github/test-promote.py`.

**Then** Grid installs matching Chromium and its browser audit runs.
Vue verifies its package and rebuilds the sample even with no sample Vitest tests.
The promotion fixtures accept a new proposal after a retained merge and reject a conflicting push.
Check Vaadin Actions and Menubar independently for the audit failure recorded in [evidence](evidence.md).

Result:
