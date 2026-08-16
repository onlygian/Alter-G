## Tasks
| # | Task | Notes |
|---|------|-------|
| 1 | Execute M1 plan waves 1b–5 | g-docs/plans/m1-spine-port.md — 1b gate LIFTED 2026-08-11: vendor/nas @ 8f56083 (v0.20); dossier targets v0.20, GRAPH-11 + id_namespaces block, enforced_by numbers (drop 4) |
| 2 | Confirm drop-3 reply reached Francesco | Owner believes it was sent (2026-08-11); channel is team chat, not verifiable from session (Gmail: zero seam threads). Drop 4's arrival implies he got the submodule proposal. If unsure: re-send 3-line ack (submodule @ 8f56083 v0.20, nas_edition by SHA, 51-not-52 noted) — idempotent |
| 3 | Advisory doc warnings (next pass) | design-log:228 stale handoff pointer · g-roles.properties:22 retired spike worktree in owner context · M0 scope block historical label |
| 4 | Enumerate the 5 G-Forge rule-file fixes, then push upstream | Pulled from M1 at plan approval 2026-08-11 — list referenced 3× in corpus, never enumerated; candidate: 08-10 retro 6-defect scaffold list (unconfirmed). /g-update reverts local fixes until pushed |
| 5 | Backlog: playtest findings 9/12/13 | Procedure sheet per institution (M2 candidate) · inherited-objects-vs-dormant-graph check by name · relationship-damage-as-NPC-output pattern — queued at plan approval, not M1 |
| 6 | CI deploy key for vendor/nas | Parked — no CI in repo yet; private submodule clone in CI needs deploy key, not personal creds (drop 4 flag) |
| 7 | Scope-fix check-commit.sh to repo | Gate matches raw command shape on Bash AND PowerShell, blind to target repo (check-commit.sh:157) — blocks legitimate playtest sitting-close commits, a core M1 mechanic. Task-26 proof needed a script detour 2026-08-12. Upstream G-Forge fix — pairs with row 4 |

## Details
