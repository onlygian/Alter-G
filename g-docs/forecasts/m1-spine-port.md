# Forecast: M1 — The Spine Port

> Created: 2026-08-11
> Plan: g-docs/plans/.pending-forecast.md (pre-approval handoff; saved as g-docs/plans/m1-spine-port.md on approval)
> Mode: regular

## Complexity
- Score: 9/10
- Breakdown: files 3 (~20 distinct), waves 2 (5 agent waves), boundaries 2 (skill ↔ agents ↔ templates ↔ hooks), new surface 2 (verifier agent + new hook + rule registry), rule edits 0

## Miss-risk: 95% — High

Heuristic, not prediction — assumes the historical pattern set is representative. Driver split: complexity contributes 27 points; the three top scenarios contribute 58.5 (capped). A 9/10-complexity plan with a populated failure corpus lands High almost regardless of mitigation state — read the scenarios, not just the number. Owner has already accepted phased execution with planned handoffs.

## Estimated token cost
83k–249k (Large). 21 agent dispatches + ~20 files + review overhead.

## Premortem scenarios

| Rank | Scenario | Likelihood | Impact | Score | Mitigation | Source |
|------|----------|------------|--------|-------|------------|--------|
| 1 | ~~Dossier gap-analysis vs NAS v0.19 written without the v0.19 source in hand — doc-drift class strikes our own dossier (only drop notes held; v0.17 zip ephemeral, expired)~~ **RETIRED 2026-08-11** — source landed as submodule vendor/nas @ 8f56083 (v0.20, drop 4); gap analysis runs against source in tree | 4 | 4 | 16 | ~~Before Wave 1: get v0.19 snapshot or repo URL from Francesco (submodule proposal pending), OR scope gap analysis to drop-3 documented deltas with explicit "vs notes, not source" marks per row~~ Mitigation path 1 landed: submodule pinned | retros 2026-08-11 (external docs drift), seam ledgers 0013/0015/0016 |
| 2 | Agent self-attestation — 21 dispatches, green reports hiding substance misses | 4 | 3 | 12 | Delta review at each wave close; claim-check done conditions against files, never against reports (established discipline) | retro 2026-08-10 (2 majors survived 10 green reports) |
| 3 | New hook wired with wrong contract class — fails open silently (Bug-A class) | 3 | 4 | 12 | Task 11 done condition already demands negative test (deliberate dangling id → non-zero exit); additionally verify alter-g hook registration surface (hooks/hooks.json) exit/deny convention explicitly | architecture-claude-plugin.md (M-audit Bug-A) |
| 4 | Playtest-repo tasks touch live play-state (campaign mid-op) — two-roots confusion class | 2 | 5 | 10 | Absolute paths + explicit forbidden-roots in tasks 25/26 prompts; done conditions demand zero tracked-file modification; verify with git status before/after | retro 2026-08-10 (two BRIEF.md false HOLD), memory absolute-paths-in-agent-prompts |
| 5 | Mid-plan handoff botched — Progress table stale or decisions lost in handoff rewrite | 3 | 3 | 9 | Commit plan file with Progress update at every wave close; decisions promoted to design-log/ADR at ruling time, never parked in handoff | retro 2026-08-11 (rulings A–D lost in handoff rewrite) |

## Recommendations

High risk — strongly consider re-scoping before approval. (Advisory only.) Practical read for this plan: the milestone is semantically indivisible and phased execution is already accepted; the risk concentrates in scenarios 1–3, all of which have cheap pre-Wave-1 mitigations. Apply mitigations 1–3 before dispatching Wave 1; execute wave-at-a-time with review gates; treat wave boundaries as /context checkpoints.

## Outcome (filled in at /g-retro time)

| Scenario | Predicted | Actually happened? | Notes |
|----------|-----------|---------------------|-------|
| 1 | yes | did not happen (git) | retired at Wave 1b — vendor/nas submodule landed @ 8f56083, fallback unused |
| 2 | yes | happened (journal) | Waves 3–5: 7 review rounds (code r1–r4, doc r1–r3) surfaced 11 blocking findings behind green agent reports, incl. REG-1 registry rooted at an engine path unreachable at play time. Claim-check-at-review discipline held and caught them; cost was 70 dispatches against 3 commits |
| 3 | yes | did not happen (git) | Wave 4 landed hooks/check-referential-integrity.sh registered on SessionEnd (hooks/hooks.json, commit 1483c1c); positive run passed exit 0 on the live tree. The deliberate-dangling-id negative test is not evidenced in the journal — contract class believed correct, unverified |
| 4 | yes | did not happen (journal) | task 26 agent touched zero playtest files, evidenced git status; absolute-path + forbidden-roots prompt held |
| 5 | yes | did not happen (git) | Handoff exercised across Wave-2→3 and Wave-5→6 boundaries; /g-resume rebuilt full context on 2026-08-14 with plan Progress, rulings, and ADR-001 intact. Decisions were promoted to design-log at ruling time (design-log:303), not parked in the handoff |
