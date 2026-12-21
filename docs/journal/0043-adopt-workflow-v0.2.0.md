# 0043 — Adopt shared workflow v0.2.0

## Links

- Issue: [#43](https://github.com/fluxvale/pursecraft/issues/43)
- Pull request: [#44](https://github.com/fluxvale/pursecraft/pull/44)

## Problem

`AGENTS.md` pinned the shared workflow at v0.1.0. v0.2.0 publishes the
profile requirements: where the workflow left a practice optional, agents
skipped it, so the issue journal, knowledge notes, reviewer procedure,
self-merge policy, post-merge verification and pr-check became Required
for the application profile.

## Findings

- Between the pins, `fluxvale/.github` added the required-practices and
  merge-authority tables to `docs/workflow.md`, a rule in `docs/review.md`
  that pre-existing failures are recorded as gaps but never waive
  required checks, decision 0002 and `docs/templates/`.
- pr-check dry-run: the shared checker at the v0.2.0 commit
  (`5ad4660b13f25fd2126b0311014275a8e6bbecdd`), run locally over event
  JSON for the last 10 merged PRs (#24, #25, #28, #30, #31, #33, #36,
  #38, #40, #42), passed all 10 — every title matched Conventional Commit
  and every body referenced an issue.
- The ADRs already satisfy the decision-record practice; release history
  was the gap, so `CHANGELOG.md` was added from the shared template.

## Decisions

- Pin v0.2.0 by full commit SHA in `AGENTS.md`; never by tag or branch.
- pr-check stays advisory: not added to `ci.yml`'s wait-for-ci needs and
  not made required — merge-blocking promotion is a separate maintainer
  decision.
- Self-merge: none by default; protected paths enumerated in `AGENTS.md`.

## Follow-ups

- A maintainer decides whether pr-check becomes merge-blocking.
- Knowledge notes start empty; add the first per subsystem when one lands
  an invariant or sharp edge worth remembering.
