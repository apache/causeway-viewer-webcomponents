# Separate viewer dependency updates and CI

[CAUSEWAY-4087](https://issues.apache.org/jira/browse/CAUSEWAY-4087) · [Causeway step 3](https://github.com/apache/causeway/blob/CAUSEWAY-4087-separate-dependency-update-streams/openspec/changes/separate-dependency-update-streams/proposal.md)

## Why

Viewer maintainers need their own Maven, npm and GitHub Actions update queue.
They must be able to verify dependency changes against unreleased Causeway code even when core main temporarily breaks compatibility.

## What Changes

- Map each viewer manifest and lockfile to a Dependabot update job and check security settings separately.
- Verify bot PRs against a recorded core source revision using the existing local 4.0.0-SNAPSHOT build.
- Check core main daily, after pushes to viewer main and on manual dispatch using an isolated Maven repository.
- After a successful check of a newer core commit, open or refresh one PR to advance `.github/framework-revision` and request auto-merge under repository rules.
- Check frontend changes against generated assets and record evidence from a real viewer-only update.

## Capabilities

### New Capabilities

- `viewer-dependency-updates` covers viewer-owned update discovery, PR verification and snapshot compatibility checks.

### Modified Capabilities

None.

## Impact

The viewer owns its Dependabot configuration, verification workflow, scripts and maintenance guide.
No published snapshot, framework release, application checkout or write access to Causeway is required.
