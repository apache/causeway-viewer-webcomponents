# Migrate viewer OpenSpec history

[CAUSEWAY-4087](https://issues.apache.org/jira/browse/CAUSEWAY-4087) · [Companion change](https://github.com/apache/causeway/blob/CAUSEWAY-4087-migrate-viewer-openspec-history/openspec/changes/migrate-viewer-openspec-history/proposal.md)

## Why

Viewer maintainers need the original decisions, experiments and test evidence in a standalone checkout.
The extraction transferred live contracts and drafts while leaving the historical changes in Causeway.

## What Changes

- Bring 72 viewer-only and 19 cross-repository archive directories into the viewer with their filtered Git ancestry.
- Retire only the 72 viewer-only paths from Causeway after checking the import and retain the complete mixed records in both repositories.
- Index current destinations and original evidence, audit other candidates and keep historical manifests outside live update coverage.

## Capabilities

### New Capabilities

- `viewer-archive-history` covers local archive discovery, provenance and ownership.

### Modified Capabilities

None.
Current behaviour contracts and the viewer gitlink remain unchanged.

## Impact

The viewer owns the imported archive, commit map, local navigation and the update inventory guard.
Archived build experiments remain historical evidence.
