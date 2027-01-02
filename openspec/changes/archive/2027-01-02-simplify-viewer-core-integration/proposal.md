## Why

Causeway and its viewer ship together but manage dependency updates separately.
Maintaining a second revision in the viewer creates recurring integration work.

## What Changes

Verify every viewer build against core main and remove baseline promotion.

## Capabilities

### Modified Capabilities

- viewer-dependency-updates – Consolidate read-only verification and remove promotion.

## Impact

Check out core main once and report the resulting HEAD alongside the viewer SHA.
Reuse the isolated build for all triggers and allow local replay with a detached checkout.
