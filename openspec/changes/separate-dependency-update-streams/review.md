# Independent prepublication review of separate-dependency-update-streams

I reviewed the viewer repository from `c081e90`, the parent of proposal `1e5a2c1`, through `a76b83f`.
The worktree and index were clean before this report.
This checkpoint covers the local implementation and its tests.

## Regressions introduced by this change

### P2 — Permit the next promotion after a retained branch is merged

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
Both Ruby tests, all four Python promotion tests and the shell verification negative tests passed.
Strict validation of the active change and Git diff whitespace checks passed.
The additional retained-branch fixture failed as described above.
The existing race test starts with an outdated viewer base and does not exercise two overlapping writes.
I did not repeat the Maven or npm rebuilds.
Hosted verification, Dependabot discovery and real viewer-only routing remain open under tasks 2.7, 3.2 and 3.3.
