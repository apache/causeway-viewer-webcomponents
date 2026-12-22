## Context

The existing pull_request workflow runs .github/verify.sh against the SHA in .github/framework-revision.
At viewer c081e90 that SHA is f1ebab1e02c, before extraction.
The viewer inherits causeway-parent 4.0.0-SNAPSHOT and has no Dependabot configuration at this revision.

## Goals / Non-Goals

Give viewer maintainers independent updates, reproducible PR checks and early warning of upstream drift.
Keep framework publication, app builds and changes to the Causeway gitlink outside this workflow.

## Decisions

### Build the snapshot directly from source

Keep the existing PR path, including its SHA check.
Check out the viewer and core separately without recursive submodules or a viewer activation marker.
Use an empty temporary Maven repository for each job.
With JDK 21 and Node 26, the existing script can be run from the viewer root as follows.

```sh
git clone https://github.com/apache/causeway.git ../framework
git -C ../framework checkout --detach "$(cat .github/framework-revision)"
bash .github/verify.sh "$(cd ../framework && pwd)" "$(mktemp -d)"
```

Use a fresh sibling path outside any parent reactor.
The script installs supplemental-model, installs core with -DskipTests, then runs viewer validate and clean verify.
Every Maven invocation uses the same job-local -Dmaven.repo.local.
The local parent and BOM therefore come from that exact source build.
Check matching framework versions and fail visibly on mismatch or an unexpected remote Causeway snapshot.
A published release would exclude unreleased APIs.

### Check current core and promote successful builds

Run compatibility daily, on pushes to viewer main and on manual dispatch from viewer main.
Resolve apache/causeway main once to a full commit SHA, check out that SHA and pass it explicitly as the expected revision in compatibility mode only.
The existing script rejects other SHAs, so extend its validation while retaining the recorded SHA as mandatory for PR mode.
Log both actual SHAs, mode and resolved framework version.
Never reuse snapshot artifacts between jobs.

First test the post-extraction framework at 758ef25c3ac or a newer identified main commit.
After each successful check, use a separate trusted job to open or update one bot-owned PR from a dedicated branch into viewer main.
Change only `.github/framework-revision` to the exact tested core SHA and link the successful run and both revisions.
Keep the build read-only and give the promotion job only the viewer permissions needed to update the branch and manage the PR.
Never run PR code with promotion credentials.

Serialize promotions and recheck the viewer base, merged baseline and any pending candidate before writing.
Ignore an already recorded or proposed SHA and any older result, including reruns after a newer success.
Use Git ancestry to establish forward progress and flag divergent history for manual review.
If viewer main has moved, require verification on the new base.
A push triggered by merging the baseline update can therefore check compatibility again without creating a duplicate PR.

Request [auto-merge](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request) only for this single-file PR after confirming the expected head and applicable required checks.
The normal PR workflow must build the proposed SHA and all required checks and reviews must pass before merge.
Verify [workflow triggering](https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow) with the ASF-approved identity because GITHUB_TOKEN may require manual approval of PR runs.
If permissions prevent opening the PR, report the tested SHA and required administrator action.
If checks need approval or auto-merge is unavailable, leave the PR pending and record the required human action.
Keep the merged baseline until the PR lands.
If main breaks, keep the baseline, report the failing pair and reproduce with the same SHA.
If the framework version changes, handle POM alignment in a separate maintainer-reviewed change.
Reverting the recorded SHA and any matching POM edits restores the prior baseline.

### Cover all viewer manifests

Start weekly Maven and GitHub Actions jobs at the repository root and check discovery of all eleven POMs.
Cover each npm manifest and matching lockfile under foundation/{pdfjs,vaadin-actions,vaadin-fields,vaadin-grid,vaadin-menubar,vaadin-reference}, vue and sample-vue-petclinic/frontend.
Check for additions and overlaps using tracked paths.
Report unresolved inherited snapshot parents in bot logs separately from CI results.
A successful Maven build alone does not establish updater coverage.

For changed npm inputs, use lockfile installs and the affected package's build and verification scripts.
Check generated assets, licences and tracked output for drift.
Require maintainers to reconcile generated changes before accepting the update.
Keep PR jobs read-only and independent of repository secrets.

## Risks / Trade-offs

Building core per job costs time but isolates snapshots sharing the same coordinates.
A broken compatibility job should remain visibly failed and separately reported.
If a job causes unwanted churn, revert the affected configuration and retain the working baseline check.
Document hosted settings that require administrator confirmation and wait for a real viewer-only update to establish routing.
