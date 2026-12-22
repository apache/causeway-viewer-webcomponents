# Independent final review of separate-dependency-update-streams

I reviewed the viewer repository from `c081e90`, the parent of proposal `1e5a2c1`, through `1b930cf`.
The worktree and index were clean before this report.
This checkpoint includes hosted evidence and retains the prepublication findings.

## Regressions introduced by this change

### P2 — Permit the next promotion after a retained branch is merged

**Resolved in `cee082f`.**
When there is no open PR, the script now recognises a remote tip already merged into the tested viewer base.
An outstanding branch still requires content checks and a non-forced push.
The retained-branch test now successfully creates a second single-file PR after a merge commit.
A separate competing-writer test verifies that a conflicting push stops promotion before PR creation.

Original finding at `a76b83f` follows.

The new promotion code at `.github/promote.py:85-96` assumes an existing automation branch always contains a pending revision change.
When auto-merge is unavailable, `README.adoc:66` permits a manual merge.
An ordinary merge commit makes the retained automation tip an ancestor of main.
On the next successful newer core revision, the three-dot diff at line 89 is empty and promotion stops with `Unexpected baseline branch contents`.
The previous baseline had no automated promotion.
I reproduced the failure with the local Git fixture by merging the first proposal with `--no-ff`, retaining its branch and proposing a newer core revision.
When no PR is open and the remote tip is a verified ancestor of main, treat the branch as already consumed and advance it from the tested base.
Keep the owner and single-file checks for outstanding proposals.
Extend `.github/test-promote.py` to assert a second proposal succeeds after this merge and that its only change is the revision.

## Pre-existing defects

No findings in this scope.

## Verification and open questions

I read the proposal, design, tasks, specification delta, manual tests and hosted evidence.
I compared the original standalone workflow with both new workflow paths.
PR verification and compatibility use read-only permissions and separate checkouts.
Only the main promotion job receives write permissions and it depends on compatibility success.
The coverage inventory listed 11 POMs, eight npm pairs and two workflows.
Both Ruby tests, all six Python promotion tests and the shell verification negative tests passed.
Strict validation of the active change and Git diff whitespace checks passed.
I checked the frontend changes in `3d5bb68` against MT-5 and the updated evidence and ran Bash syntax validation.
The script installs the package-local Playwright Chromium shell when available.
Only the Vue sample permits an empty Vitest suite and still runs its production build.
The sample has no tracked Vitest cases.
The recorded Vaadin Actions and Menubar audit failures remain a dependency remediation item.
Their audit gates remain enabled.
No unresolved regression or additional local requirement gap found.
I did not repeat the Maven or npm rebuilds.

### Hosted verification

Only review, evidence and task records changed after `895c8e2`.
I checked the GitHub PR files, authors, base branches, head SHAs and Actions conclusions against [the evidence](evidence.md).
Both Maven discovery runs, the Actions update run and the npm run listing all eight directories succeeded.
The detailed updater log analysis is recorded in the evidence.
Dependabot [PR #5](https://github.com/apache/causeway-viewer-webcomponents/pull/5) targeted viewer main and changed setup-node in both workflows.
Both verification runs on `e9292a0` succeeded.

The compatibility run on `238f032` succeeded and GitHub Actions opened [PR #17](https://github.com/apache/causeway-viewer-webcomponents/pull/17) changing only .github/framework-revision.
Its [verification run](https://github.com/apache/causeway-viewer-webcomponents/actions/runs/51022316293) on `692e00f` reported `action_required`.
That demonstrates the restricted approval path.
A maintainer must approve the workflow and confirm verification succeeds before merging.
The baseline PR check has yet to pass and unattended merging remains unverified.
Alert and security PR settings still need administrator confirmation.
No unresolved regressions or unmet requirements found for this archive.
