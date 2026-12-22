# Independent review of migrate-viewer-openspec-history

I reviewed the viewer from `33ce8dd`, the parent of proposal `82e1c36`, through `f9db72c`.
The index and worktree were clean before this report.
The source comparison uses Causeway `f1ebab1e02c`.

## Regressions introduced by this change

### P1 — Keep archived markup out of the foundation source audit

**Resolved in `55590ec`.**
The audit now skips the exact viewer archive directory.
The archived trees are unchanged since the original review.
I ran the MT-3 checks in a disposable clone at `f9db72c`, both with `CAUSEWAY_ROOT` unset and with it pointing to Causeway.
All four checks passed in each configuration.
Adding obsolete markup to `openspec/changes/archive-preview/proposal.md` caused exactly the two expected failures in each configuration.
The diagnostics identified the obsolete namespace on line 1 and the obsolete member attribute on line 2.
No regressions remain open.

#### Original finding at `75f8aaf`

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

I matched all 91 recorded tree IDs against the original Causeway directories, filtered tip `0bf76f22c7b` and viewer HEAD.
The filtered tip contains 838 files.
All 294 mapped commits matched original author names, emails and timestamps and no touched path fell outside the import list.
The merge retains both original parent histories.
Connectivity checks passed and the earliest proposal follows back to planning work.
Local index links resolved, including 72 viewer-only and 19 shared entries.
The change leaves the 17 live specifications unchanged.

Strict change and specification validations passed.
The coverage inventory lists 11 live POMs, eight npm pairs and two workflows.
All three Ruby coverage tests passed with 14 assertions.
Staged and non-archive Git whitespace checks passed.
The full diff flagged nine historical files whose original contents are verified by the tree IDs.
I confirmed the coordinator’s repeat standalone Maven build reported `BUILD SUCCESS` in `repeat.log`.
I did not rerun Maven or inspect any external service.
Post-publication ancestry verification is pending.
No further requirement gaps identified.
