# Plan: M1 — The Spine Port

> Created: 2026-08-11
> Approved: 2026-08-11 (owner), with sitting-004/005 findings folded: finding 10 (state-the-limit rule) + split-beat cadence + beat-count restatement → task 12+13+14+24 scope; finding 11 (discretion-flag check-type) → task 7 scope; finding-6-untested note → task 28 scope. Findings 9/12/13 queued (not M1): procedure sheet per institution, inherited-objects-vs-dormant-graph check, relationship-damage-as-NPC-output pattern.
> Wave 1 splits: 1a (4 tasks, dispatched) + 1b (task 1 — gate LIFTED 2026-08-11: NAS source landed as submodule `vendor/nas` pinned at `8f56083` = v0.20, superseding the v0.19 target; fallback plan retired unused). Task 1 must close before Wave 2.
> Tier 3 DoD: All Bucket-2 acceptance criteria pass in a real round-3 sitting on op 001 (S1 real commits at sitting close · S2 cross-file fact consistency · S3/T4 mechanical ledger coverage + logging · S5 beat-number parity · S6 session-log schema); round 3 completes without a new finding in any Bucket-2 class. Owner amendment: criteria translated into tangible open-file-X-verify-Y checks (task 28) before round 3 runs.
> ⚠ Risk: estimated ~89 exchanges exceeds session budget (~30 remaining) — mid-plan handoff planned; owner accepted 2026-08-11. Execution pauses at amber floor, resumes via /g-resume from this file's Progress table.
> Owner rulings folded in: S7 trigger text becomes "after sitting close" (task 18, merged M-C); "5 G-Forge rule-file fixes" pulled from M1 → backlog until enumerated.
> Merge note: M-B (tasks 12+13+14+24) is a cross-section merge on SKILL.md — one implementer pass, multiple sections; accepted to avoid 3 extra file-lock waves.

## Tasks

| # | Task | Scope | Done condition |
|---|------|-------|----------------|
| 1 | NAS requirements dossier | g-docs/nas/nas-requirements.md (new) | Sections present: spine demands · invariant-6 constraint · gap analysis vs NAS v0.20 (`vendor/nas` @ 8f56083; GRAPH-11 + machine-readable `id_namespaces` block — set-difference specified there, not prose) · enforce-in-engine vs import-as-advisory per rule (enforced_by pending M2 ADR; Fra's dormancy-pass numbers: ~20 of 52 rules claim "impossible by construction" in a substrate with no construction, 3 violated now — verify counts against the in-tree primary `vendor/nas/Ledger/0019-*`, which says 51 audited) |
| 2 | GRAPH-4 headers: cover + board | templates/cover.md, templates/world/board.md | Verifier-owned sections carry query-header comment (selection/scope/time-anchor/audience) naming verifier as writer |
| 3 | GRAPH-4 headers: private + dormant | templates/world/private.md, templates/world/dormant.md | Same GRAPH-4 header on verifier-patched fields |
| 4 | Dossier "Facts established" block | templates/world/cast/_dossier.md | New verifier-owned section with GRAPH-4 header, separate from hand-authored sections |
| 5 | MODAL-1 into truth.md template | templates/ops/truth.md (edit), _dossier.md (verify-only) | is/must/saw tag scheme per fact in truth.md; grep confirms no modality field on _dossier.md (invariant-6) |
| 6 | Rule-record registry | g-docs/nas/rule-registry.md (new) | Table rule_id/description/last_exercised/dormant seeded with ADR-001 nas-core rows + Bucket-1 rules, all `never`/`yes` |
| 7 | Ledger agent registry write + discretion-flag check | agents/ledger.md | tools gains Write scoped in body to rule-registry.md only; check-time step writes rule_id + artifact ref; beat-content restriction intact; finding 11: new named check-type "flag any detail this beat leaves to future discretion that a player could reasonably ask about" (first non-contradiction HOLD class, sitting 005) |
| 8+16 | Dormancy report doc + S4 dossier close step (M-A) | skills/alter-g/SKILL.md (After-action review), _dossier.md (comment) | Dormancy report = grep for last_exercised==never, no judgment step; History update mandatory at close for appearing recurring characters |
| 9 | Id-namespace declaration | g-docs/nas/id-namespace-declaration.md (new) | Every id class marked "requires defining node" vs "id-in-place"; all classes mechanically grep-extractable |
| 10 | Referential-integrity script | hooks/check-referential-integrity.sh (new) | Bash, deterministic set-difference per namespace declaration; exits non-zero listing dangling refs; bash -n passes; no agent tokens |
| 11 | Register integrity hook | hooks/check-referential-integrity.sh, hooks/hooks.json | Wired at sitting-close/Stop surface; manual run against deliberately-dangling id exits non-zero |
| 12+13+14+24 | Rulings A+E+F + truth firewall (M-B) + sitting-005 folds | skills/alter-g/SKILL.md, agents/character-voice.md | A: unconditional CLEAR/HOLD logging, never-advertise · E: single out-of-fiction register, ~3-sentence cap, canon-only recaps · F: standing frame + 3-step ladder in both files, "orchestrator-authored dialogue: never" · firewall: character-voice tools grep-verified content-read-free, dispatch pastes content never paths · finding 10: player-favour fix ships with unprompted in-fiction limit from the delivering character · split-beat cadence: dispatch ledger at draft start, split-beat as intended pattern when latency bites · beat target restated as "beats at typical input density", anti-binge close named as the real stop signal |
| 15 | T5 reserved nouns | skills/alter-g/references/glossary.md | Clock, Thread, Tracker, Signal added; SKILL.md:385-391 cross-ref still accurate |
| 17+18 | S5 beat-numbering + S7 trigger (M-C) | skills/alter-g/references/operations.md | Beat-numbering convention stated explicitly; design-log trigger text reads "after sitting close" (owner ruling 2026-08-11) |
| 19 | Verifier agent | agents/verifier.md (new) | Frontmatter complete; 5 ADR-001 checks implemented; report into Close block; git-optional enforcement (commit when repo exists, skip-and-note when not) |
| 20+22 | Verifier wiring + truth-seal doc (M-D) | skills/alter-g/SKILL.md | Delegation table row (reads/writes/never columns); close flow dispatches verifier before commit; truth-seal commit on truth.md write, message "op NNN truth sealed", pre-briefing |
| 21 | Sitting-close ritual doc | skills/alter-g/references/operations.md | Verifier-at-close → PASS/FAIL gates close → sitting-close-only commit cadence → portable-floor vs audit-layer per ADR-001 |
| 23 | Close block + duration fix | templates/sessions/_sitting.md | verifier report: line added; duration populated at close (closes S6) |
| 25 | git init playtest repo | <playtest-workspace> | .git exists, git status clean, zero play-state files touched |
| 26 | Playtest pre-commit lib/ check | playtest repo .git/hooks | git commit --allow-empty succeeds; no fail-closed on missing lib/; no tracked file modified |
| 28 | Tier-3 round-3 test plan | g-docs/qa-scope/m1-round-3-test-plan.md (new) | One entry per S1/S2/S3-T4/S5/S6, each a concrete open-file-X-verify-Y check; note: finding 6 (safeguard-terminated voice dispatch) untested not resolved — round 3 should attempt to exercise the failing case if content allows |
| 29 | Tier-3 round 3 (OWNER) | live playtest state | Owner works test plan in listen mode; zero new Bucket-2-class findings |

## Wave Schedule

### Wave 1a (4 agents — dispatched)
- Task 12+13+14+24 — Rulings A+E+F + firewall M-B + folds (agent: claude-plugin-implementer)
- Task 15 — T5 reserved nouns (agent: claude-plugin-implementer)
- Task 17+18 — S5+S7 operations.md M-C (agent: claude-plugin-implementer)
- Task 25 — git init playtest repo (agent: claude-plugin-implementer)

### Wave 1b (1 agent — gate lifted 2026-08-11, `vendor/nas` @ 8f56083 v0.20; before Wave 2)
- Task 1 — NAS requirements dossier (agent: doc-writer)

### Wave 2 (7 agents — hard cap)
- Task 2 — GRAPH-4 cover+board (agent: claude-plugin-implementer) — needs 1
- Task 3 — GRAPH-4 private+dormant (agent: claude-plugin-implementer) — needs 1
- Task 4 — Facts established block (agent: claude-plugin-implementer) — needs 1
- Task 6 — Rule registry (agent: doc-writer) — needs 1
- Task 9 — Namespace declaration (agent: doc-writer) — needs 1
- Task 19 — Verifier agent (agent: claude-plugin-implementer) — needs 1
- Task 26 — Playtest pre-commit check (agent: claude-plugin-implementer) — needs 25

### Wave 3 (6 agents)
- Task 5 — MODAL-1 truth.md (agent: claude-plugin-implementer) — needs 1, after 4
- Task 7 — Ledger registry write (agent: claude-plugin-implementer) — needs 6
- Task 10 — Integrity script (agent: claude-plugin-implementer) — needs 9
- Task 20+22 — Verifier wiring M-D (agent: claude-plugin-implementer) — needs 19
- Task 21 — Sitting-close ritual doc (agent: claude-plugin-implementer) — needs 19
- Task 23 — Close block fix (agent: claude-plugin-implementer) — needs 19

### Wave 4 (2 agents)
- Task 8+16 — Dormancy + S4 M-A (agent: claude-plugin-implementer) — needs 6, 7
- Task 11 — Hook registration (agent: claude-plugin-implementer) — needs 10

### Wave 5 (1 agent)
- Task 28 — Round-3 test plan (agent: doc-writer) — needs all of waves 1–4

### Wave 6 — human gate
- Task 29 — Tier-3 round 3 (OWNER) — needs all

## Progress

| Wave | Status | Notes |
|------|--------|-------|
| 1a | complete | 3 DONE + S7 finished inline by HQ (stale pointer: trigger text lived in SKILL.md, not operations.md); T5 SKILL.md enumeration synced by HQ |
| 1b | complete | dossier written vs v0.20 in-tree source; 51 active rules per ledger 0019 (Francesco's 52 was a miscount; 20 structural-tier); template implications flagged for Wave 2 freeze |
| 2 | complete | 7/7. Tasks 2·3·4·6·9·19 through full gate cycle 2026-08-11/12: code review ×4 passes (HOLD→HOLD→MERGE READY→MERGE READY on verifier delta), doc review ×2 (HOLD→DOCS READY), 8 blocking findings fixed (GRAPH-4 header unification across 5 surfaces, namespace recipes rewritten to structural anchors, verifier AAR gate on trackers/patterns/possessions, 3 stale registry rows, false ops/ claim, rosters). Task 26 proven owner-ordered via script (playtest root commit e5652f2; only .sample hooks; zero tracked files touched) — check-commit.sh over-breadth confirmed on both shells, scope-fix still open (todo). Tier-3 round clean 3/3 (cadence split, structural anchors + option D upgrade path recorded, BRIEF §4.1 verifier row tightened) |
| 3 | complete | 6/6 DONE 2026-08-12. MODAL-1 in truth.md (§7.8 vocab, _dossier.md grep-clean); ledger Write grant scoped to rule-registry.md + REG-1 write step + discretion-flag check 5; integrity script (full set-difference op/world, presence-only sitting/char/thread/node — declaration recipes incomplete for those 4); verifier wired in SKILL.md (delegation row, close flow, truth-seal at "Truth first"); operations.md ## Sitting close; _sitting.md Close block verifier-report line + duration-at-close (8+1 field set explicit for verifier check-4 sync) |
| 4 | complete | 2/2 DONE 2026-08-12. AAR dormancy report (pure grep last_exercised==never) + S4 mandatory History-at-close in SKILL.md + _dossier.md; integrity hook wired in hooks.json SessionEnd alongside stop.sh (script gained stdin-JSON cwd fallback for that surface; dangling-id run exits 1 with listing, clean tree 0, missing tree 0 fail-safe, bash -n + JSON validated) |
| 5 | complete | DONE 2026-08-12. Test plan at g-docs/qa-scope/m1-round-3-test-plan.md — 6 entries (S1/S2/S3-T4/S5/S6 + finding-6 exploratory), playtest-workspace paths. HQ claim-check fixes: S6 field list gained duration + verifier-report (task-23 additions the writer missed from old session files); pass condition corrected to enumerate S1, S2, S3/T4, S5, S6 (no phantom S4); doc-review rounds then rewrote S2 (Moral ledger/Blowback vs Close declarations), S3/T4 (total annotation coverage over round-3 fact-bearing beats), and round-3-sitting targeting |
| 6 | pending | human gate |
