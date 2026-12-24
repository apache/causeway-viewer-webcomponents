# viewer-archive-history Specification

## Purpose

Give viewer maintainers offline access to historical proposals and evidence while keeping dependency checks focused on live projects.

## Requirements

### Requirement: Local viewer evidence

The viewer SHALL provide local archive evidence with original tree contents, source attribution and a traceable Git history.

#### Scenario: Inspect the imported history

- **WHEN** a contributor follows the local index
- **THEN** all selected archives are present and mixed snapshots are identified
- **AND** recorded tree IDs and commit mappings permit verification against Causeway

#### Scenario: Inventory live manifests

- **WHEN** CI checks viewer manifests
- **THEN** archived experiments do not count as active dependencies
- **AND** missing coverage for live manifests still fails
