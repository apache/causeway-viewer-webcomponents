# viewer-dependency-updates Specification

## Purpose

Keep viewer dependency updates in the viewer repository and verify them against locally built Causeway snapshots while tracking compatibility with core main.

## Requirements

### Requirement: Viewer update coverage

The viewer SHALL own scheduled Maven, npm and GitHub Actions updates and account for each tracked manifest and lockfile.

#### Scenario: Manifest coverage changes

- **WHEN** the coverage check encounters a missing or overlapping job or an unpaired npm lockfile
- **THEN** it identifies the affected path and fails

#### Scenario: Hosted update verification

- **WHEN** the viewer receives a viewer-only Dependabot PR
- **THEN** maintainers record its target branch, changed declaration and CI outcome separately from alert and security PR settings

#### Scenario: Frontend inputs change

- **WHEN** a dependency PR changes an npm manifest or lockfile
- **THEN** CI installs from the lockfile, verifies the affected package and reports stale generated assets or licence files before acceptance

### Requirement: Reproducible snapshot verification

Viewer PRs including Dependabot PRs SHALL build compatible core sources at the recorded SHA and verify the viewer against those locally installed artifacts with read-only permissions and no repository secrets.

#### Scenario: No published snapshot exists

- **WHEN** verification starts with an empty Maven repository and matching 4.0.0-SNAPSHOT sources
- **THEN** CI installs the supplemental model and core without the viewer and verifies the standalone viewer using the same local repository
- **AND** it reports both Git revisions and the framework version without requiring a published Causeway snapshot

#### Scenario: Wrong source or version

- **WHEN** the core checkout differs from the expected SHA or its version differs from the requested framework version
- **THEN** verification fails with the expected and actual values before accepting any replacement artifact

### Requirement: Development branch compatibility

The viewer SHALL separately verify current Causeway main daily, on pushes to viewer main and on manual request.

#### Scenario: Core moves during the run

- **WHEN** compatibility verification resolves main
- **THEN** it builds that single resolved SHA in an isolated repository and reports both revisions even if main subsequently moves

#### Scenario: Latest core breaks the viewer

- **WHEN** the compatibility build fails
- **THEN** the failure remains visible independently of PR verification and neither repository's recorded revision changes automatically

### Requirement: Automatic promotion of compatible core revisions

The viewer SHALL maintain at most one automated baseline PR and request auto-merge only for a verified forward update under repository rules.

#### Scenario: New compatible revision

- **WHEN** current viewer main successfully verifies a newer core main SHA
- **THEN** automation opens or refreshes one PR changing only `.github/framework-revision` to the tested SHA and links the run
- **AND** the proposed baseline is verified in PR CI and takes effect only after all required checks and reviews permit merge

#### Scenario: Repeated or stale result

- **WHEN** a successful run repeats an existing candidate, arrives behind a newer result or tested an obsolete viewer base
- **THEN** it cannot duplicate the PR, regress a revision or promote an unverified pair

#### Scenario: Automation lacks permission

- **WHEN** repository policy blocks PR creation, verification or auto-merge
- **THEN** the job identifies the required intervention and preserves the merged baseline without bypassing repository controls
