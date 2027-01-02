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

Viewer CI including Dependabot PRs SHALL use a single checkout of Causeway main per run with read-only permissions and no repository secrets.

#### Scenario: No published snapshot exists

- **WHEN** verification starts with an empty Maven repository
- **THEN** it reports both Git revisions and the framework version and installs the supplemental model and core without the viewer
- **AND** it verifies the viewer using that same local repository without relying on published snapshots

#### Scenario: Wrong version

- **WHEN** the checkout version differs from the requested version
- **THEN** verification reports both versions and fails before building

### Requirement: Development branch compatibility

The viewer SHALL run the same verification on pushes, pull requests, daily and on manual dispatch.

#### Scenario: Core moves during the run

- **WHEN** core main advances after checkout
- **THEN** the build uses the logged checkout throughout and can be replayed locally at the logged pair

#### Scenario: Latest core breaks the viewer

- **WHEN** verification fails
- **THEN** the run fails visibly without changing either repository or proposing a revision update
