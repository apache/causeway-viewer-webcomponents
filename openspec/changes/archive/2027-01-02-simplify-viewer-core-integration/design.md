## Context

The separate-dependency-update-streams change insulated viewer PRs from core changes by promoting a tested revision.
Shared releases make early visibility of incompatibilities more useful.

## Goals and non-goals

Verify every viewer build against core main and remove baseline promotion.
Keep the separate Dependabot queues and reviewed core gitlink.

## Decisions

Check out core main once and report the resulting HEAD alongside the viewer SHA.
Reuse the isolated build for all triggers and allow local replay with a detached checkout.

## Risks and migration

A breaking core change may block unrelated viewer PRs.
Use the logged pair to reproduce failures and coordinate fixes in the combined reactor.
Retire outstanding promotion PRs when deploying the viewer workflow.
Old viewer commits remain usable at existing core pins.
