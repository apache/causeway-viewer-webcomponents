# Independent review of migrate-viewer-openspec-history

I reviewed the viewer from `33ce8dd`, the parent of proposal `82e1c36`, through the merge of PR #19 at `a010c5c` on `origin/main`.
The index and worktree were clean before this report.
The source comparison uses Causeway `f1ebab1e02c`.

## Regressions introduced by this change

### P1 — Keep archived markup out of the foundation source audit

**Resolved in `5de81ea` (originally `55590ec`).**
The audit at `foundation/test/element-prefix.test.mjs:110-120` now skips the exact viewer archive directory.
The archived trees are unchanged since the original review.
The original reviewer ran the MT-3 checks in a disposable clone at `f9db72c`, both with `CAUSEWAY_ROOT` unset and with it pointing to Causeway.
All four checks passed in each configuration.
Adding obsolete markup to `openspec/changes/archive-preview/proposal.md` caused exactly the two expected failures in each configuration.
The diagnostics identified the obsolete namespace on line 1 and the obsolete member attribute on line 2.
No regressions remain open.

#### Original finding before the rebase at `75f8aaf`

Import `91a5324` brings historical markup into the viewer checkout, including `openspec/changes/archive/2026-08-15-establish-graphql-web-component-foundation/design.md:60-62`.
The unchanged traversal at `foundation/test/element-prefix.test.mjs:110-117` recursively scans that directory as live source.
The original viewer baseline did not contain these records.
Running `node --test foundation/test/element-prefix.test.mjs` failed both the compact namespace and native member ID checks.
This blocks the Maven test execution at `foundation/pom.xml:213-220` even though the dependency inventory passes.
Excluding only the viewer's openspec/changes/archive directory in an in-memory traversal experiment restored all four passes.
Apply that precise exclusion in the audit, keep active plans covered and rerun the original test without modifying archived files.

## Pre-existing defects

No findings in this scope.

## Verification and open questions

I verified the published history using the fetched viewer `origin/main` at `a010c5c`.
All 294 viewer revisions in `migration/archive-commits.txt:2-295` are ancestors of the merge and comprise the entire replay from `433096c` through `8506cbe`.
Each matches its Causeway source author name, email and timestamp, and the replay touches only listed paths.
All 91 tree IDs in `migration/archive-trees.txt:1-91` match Causeway `f1ebab1e02c`, the replay tip and the published viewer merge.
They cover 838 files and leave the existing dependency update archive intact.
All 72 viewer-only and 19 shared proposal links resolve locally.
Git connectivity checks passed and the first proposal traces back to `0f7d7d0`.

Strict change validation passed and all 17 existing specifications passed unchanged.
The coverage inventory lists 11 live POMs, eight npm pairs and two workflows.
All three Ruby coverage tests passed with 14 assertions.
All four element checks passed both with and without `CAUSEWAY_ROOT` at the merged revision.
Staged and non-archive Git whitespace checks passed.
The full diff flagged nine historical files whose original contents are verified by the tree IDs.

The previous review confirmed the standalone Maven build and MT-3 negative fixture before the rebase.
I did not rerun Maven or the negative fixture during this refresh.
No further requirement gaps or open questions remain.
