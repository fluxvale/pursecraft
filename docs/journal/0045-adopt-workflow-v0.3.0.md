# 0045 — Adopt shared workflow v0.3.0

## Links

- Issue: [#45](https://github.com/fluxvale/pursecraft/issues/45)
- Pull request: [#46](https://github.com/fluxvale/pursecraft/pull/46)

## Problem

`AGENTS.md` pinned the shared workflow at v0.2.0, and this repository
carried its own advisory copy of the pr-check workflow. v0.3.0 makes
pr-check merge-blocking organization-wide: one organization ruleset
requires the shared workflow stored in fluxvale/.github, pinned to a
full commit SHA, on the active repositories' default branches
(decision 0003). Standards now live in one place; repositories keep
only repo-specific rules.

## Findings

- Between the pins, fluxvale/.github added decision 0003, the shared
  `.github/workflows/pr-check.yml` as the single copy (job name
  `pr-check`, the stable check context), ruleset-dispatch semantics in
  the shared knowledge notes, and `Part of #N` as an accepted issue
  reference for slice pull requests of an umbrella issue.
- The organization ruleset is already active, so deleting the local
  workflow copy removes a duplicate advisory check, not the gate: the
  ruleset dispatches the shared workflow regardless.
- `ci.yml` never referenced the local pr-check workflow (issue #43 kept
  it out of the wait-for-ci needs on purpose), so deleting it cannot
  break CI wiring.

## Decisions

- Pin v0.3.0 by full commit SHA in `AGENTS.md`; never by tag or branch.
- Delete `.github/workflows/pr-check.yml`; the organization ruleset
  dispatches the shared workflow instead. pr-check is required and
  merge-blocking, with no exception that lets it fail.
- Local restatements of the shared pr-check standard are replaced with
  links to the shared doc at the pinned SHA; accepted issue references
  now include `Part of #N`.

## Follow-ups

- Verify the ruleset-dispatched `pr-check` run on the adoption pull
  request and record the printed `workflow_sha` in its evidence.
