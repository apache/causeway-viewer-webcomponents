## 1. Establish viewer update coverage

- [x] 1.1 Inventory all POMs, Actions references and npm manifest and lockfile pairs, identifying versions owned by core.
- [x] 1.2 Configure weekly viewer Maven, npm and Actions updates and test coverage against missing, duplicated and newly added paths.
- [x] 1.3 Check default branch, targeted branches, alerts and security PR settings and record any required ASF administrator action.

## 2. Verify snapshot builds

- [x] 2.1 Retain the recorded SHA check on PRs and report both revisions, build mode and matching framework versions.
- [x] 2.2 Add daily, viewer main push and manual compatibility verification that resolves core main once and isolates each run's Maven repository.
- [x] 2.3 Test wrong SHA, mismatched version and upstream breakage without modifying either pin or weakening PR verification.
- [x] 2.4 Verify the baseline and a post-extraction core SHA from empty caches, confirming local snapshot provenance and documenting reproduction and baseline advancement.
- [x] 2.5 Implement a trusted promotion job that refreshes one single-file PR for the tested SHA and requests auto-merge with required checks and reviews.
- [x] 2.6 Test repeated, concurrent, stale and failed runs, including a post-merge push and a newer successful candidate replacing a pending one.
- [ ] 2.7 Verify hosted PR triggering and required checks with the approved identity and document manual recovery for restricted permissions or failed checks.

## 3. Exercise dependency PRs

- [x] 3.1 Exercise read-only CI without secrets and check changed frontend packages, lockfiles, generated outputs and licences including a stale asset failure.
- [ ] 3.2 Inspect hosted jobs for discovery failures including unresolved Maven parents and correct gaps.
- [ ] 3.3 Record a real viewer-only update PR and verification outcome and share its evidence with the Causeway routing check.
