## MODIFIED Requirements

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

## REMOVED Requirements

### Requirement: Automatic promotion of compatible core revisions

**Reason** Shared releases require continuous verification against main.
**Migration** Use the logged core SHA for replay and retire pending promotion PRs.
