# Viewer archive checks

Use a full clone with Git, Ruby, REXML, Minitest and OpenSpec.
Run from the viewer root.

## MT-1 — Offline archive access

[Local viewer evidence](specs/viewer-archive-history/spec.md#requirement-local-viewer-evidence)

**Given** a fresh clone of the history branch.

**When** following the [local index](../../../../migration/archive-history.md), running its verification block and inspecting the earliest proposal.

```bash
git log --follow -- openspec/changes/archive/2026-08-15-establish-graphql-web-component-foundation/proposal.md
git fsck --connectivity-only --no-dangling
```

**Then** the tree checks pass for all 91 archives, 19 are labelled shared and the proposal history reaches the original planning work.
The commit map contains 294 surviving pairs with matching authors and dates.
Repeat after publication to detect a squash that drops ancestry.
Verification after the merge of PR #19 confirmed that all 294 mapped commits are ancestors of `a010c5c`.

Result:

## MT-2 — Historical fixtures

[Local viewer evidence](specs/viewer-archive-history/spec.md#requirement-local-viewer-evidence)

**Given** the archived harnesses with two POMs and three npm pairs.

**When** running `ruby .github/coverage.rb`, `ruby .github/test-coverage.rb` and `openspec validate --specs --strict`.

**Then** coverage lists eleven live POMs, eight npm pairs and two workflows.
Missing and duplicate live jobs, new packages and unpaired manifests still fail their negative cases.
No archived project enters the live inventory.
Discard temporary clones afterwards.

Result:

## MT-3 — Live element audit

[Local viewer evidence](specs/viewer-archive-history/spec.md#requirement-local-viewer-evidence)

**Given** a disposable viewer clone with Node 26 and the original historical proposals.

**When** running `node --test foundation/test/element-prefix.test.mjs` with and without CAUSEWAY_ROOT, then adding a test document to openspec/changes/archive-preview and repeating.

```bash
mkdir -p openspec/changes/archive-preview
printf '<%s-object>\n<cw-property %s="test">\n' causeway member > openspec/changes/archive-preview/proposal.md
node --test foundation/test/element-prefix.test.mjs
```

**Then** all four tests pass before creating the fixture.
Both obsolete tag and member API tests report the new fixture afterwards.
Discard the clone and run the normal standalone verification on a clean checkout.

Result:
