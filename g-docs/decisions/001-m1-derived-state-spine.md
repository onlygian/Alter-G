# ADR-001 — M1 derived-state spine (hybrid: append-only canon, derived world views, verifier-owned commits)

**Status:** Accepted — owner sign-off 2026-08-10
**Deciders:** owner (rulings), deliberation via throwaway subagent per G-RULES §C, HQ promotion
**Drafted from:** `g-docs/agent-output/adr-draft-m1-persistence-spine.md` (deliberation output, preserved verbatim)
**Amended:** 2026-08-10 — post-acceptance verification pass corrected the `truth.md` writer row: the only sanctioned post-seal truth append is the planted-noise purpose / cast-truth line at creation (BRIEF §5.2), not invariant-3 fixes — those are written to `canon.md` (BRIEF §3 inv. 3). Verifier check 1 (mechanical superset) unaffected.
**Amended:** 2026-08-10 (2) — the "Proposal-tier NAS stays entirely out of M1" assumption is widened by the owner-approved roadmap rev 3, following Francesco's accepted seam proposal (`g-docs/nas/seam-proposal-2026-08-10.md`): the borrowed-shape set grows from deltas/derived-views to also include GRAPH-4 query-provenance headers and MODAL-1 modality enums, adopted as **Alter-G-side template shapes** in M1 before the shapes freeze (read-modality records truth-side only — invariant 6). NAS itself — its rules, software, findings loop, and any dependency on it — remains entirely out of M1; the build seam stays at M8, contract at M2.
**Amended:** 2026-08-11 — S7 owner ruling changes the `design-log.md` writer-table row cadence from "after AAR" to sitting close (AAR may append synthesis). Confirmed independently by playtest process finding: gating the research layer on AAR left it unwritten across a multi-sitting op.

## Context

Round-2 playtest found the state tree has no enforcement mechanism: zero git commits ever ran (S1), a dossier/canon crew-count contradiction survived two full sittings undetected (S2), ledger-check coverage was inconsistent and unlogged so self-report can't be trusted (S3/T4), canon/transcript beat numbering diverged (S5), and session-log schema drifted (S6). The owner has ruled the NAS-invariant shape — **derived views + deltas-only writes** — into M1 ahead of proposal-tier NAS (M8). This ADR picks the concrete file/agent shape that satisfies that ruling and structurally forecloses the Bucket-2 classes, on the existing markdown substrate.

## Options considered

**(a) Event-log spine.** A single append-only journal per op/career; every other file fully regenerated from it. Cleanest single-source-of-truth story. Rejected: full regeneration on every sitting close is the highest-risk option against "regeneration must never eat a sitting" (a human is mid-scene, not mid-CI-run), and it rewrites the files whose append discipline never failed — highest port cost for no gain on the parts that worked.

**(b) Owned-files spine.** Every file keeps one owning writer, writes happen directly as today, a verifier sweeps post-sitting. Lowest port cost. Rejected as primary shape: detection-only (the contradiction still gets written, then found), and it doesn't satisfy deltas-only — dossiers and board would still be independently hand-asserted prose that can silently diverge, which is exactly how S2 happened.

**(c) Hybrid.** Canon stays literal append-only text; world/cover fact-fields become derived views patched from the sitting's delta record; a separate verifier patches, checks, and commits at sitting close. **Adopted.**

## Decision

### Files and writers

| File | Writer | When | Discipline |
|---|---|---|---|
| `ops/NNN/truth.md` (seed) | orchestrator | op creation | write-once, sealed immediately (own commit where git exists: "op NNN truth sealed") |
| `ops/NNN/truth.md` (planted-noise purpose lines, cast-truth additions) | orchestrator | at the moment the noise character is created (BRIEF §5.2 — purpose recorded at creation, never retrofitted) | append-only; never edits above its append point. Invariant-3 silent-truth fixes go to `canon.md`, never here (BRIEF §3 inv. 3) |
| `ops/NNN/canon.md` | orchestrator | per fact-bearing beat | append-only, one delta-shaped line per fact + beat ref |
| `ops/NNN/transcript.md` | orchestrator | per beat | append-only, verbatim |
| `sessions/NNN.md` | orchestrator | across the sitting; Close block at end | Close block (threads moved, tracker changes, ledger entries, blowback queued) is the **authoritative delta manifest** — no new file invented |
| `world/board.md`, `world/private.md`, `world/dormant.md` — state fields only | verifier agent | sitting close, once | patched from Close block + canon deltas, never hand-typed during play |
| `world/cast/<name>.md` — "Facts established" block (new, distinct from Who-they-are / Voiceprint / What-they-will-not-say) | verifier agent | sitting close, once | patched from canon deltas; hand-authored subsections untouched |
| `world/cast/<name>.md` — narrative subsections | orchestrator / worldbuild rose | commission or explicit narrative beats | unchanged, outside the derived layer |
| `cover.md` — trackers, moral ledger, blowback queue, patterns, possessions, cadence log | verifier agent | sitting close (trackers still AAR-gated) | patched from the Close block |
| `design-log.md` | orchestrator | at sitting close (amended 2026-08-11, S7 ruling — was "after AAR"; AAR may append synthesis) | unchanged, outside the spine |
| `dossier/*` | archivist | ending/chapter gate | unchanged; reads the spine, not part of it |

### The verifier agent (new)

A small-model, separately-dispatched agent — deliberately **not** the orchestrator self-certifying its own beat log (the direct fix for S3/T4's root: the engine grading its own homework). Runs once at sitting close:

1. **Append-only integrity** — new `canon.md`/`transcript.md`/`truth.md` are mechanical supersets of the last committed state (line-diff, not judgment). Fails closed if any line above the append point changed. *Requires a prior commit — degrades gracefully without git (see Enforcement layers).*
2. **Ledger coverage** — every fact-bearing beat marker carries a ledger-check annotation; a mechanical presence scan, not a self-report claim. (S3/T4)
3. **Beat-numbering parity** — canon and transcript carry the same beat-number set; facts-only beats get an explicit stub entry, documented convention. (S5)
4. **Session-log schema** — Close block required fields populated, no template placeholders. (S6)
5. **Cross-file fact consistency** — patches derived fields from canon, re-checks the patched result against canon before closing; mismatch fixed openly per invariant 5, never silently. (S2)
6. Writes its terse pass/fail report into the Close block (no new file), then closes the sitting via the enforcement layer below.

### Enforcement layers — git is the audit trail, never a dependency (owner amendment, 2026-08-10)

Not every player's workspace will be a git repo. Two layers:

- **Portable layer (always runs):** the verifier itself. Checks 2–5 need no git. This is the enforcement floor every player gets.
- **Audit layer (when git exists):** at workspace creation the engine attempts a silent `git init`; where a repo exists the verifier stages the sitting's files and issues **one real commit per sitting close** (plus one at op creation sealing `truth.md`). Check 1's line-diff runs against the last commit.
- **Without git:** check 1 degrades to skipped-and-noted in the Close block; everything else runs in full. Absence of git is never an error and never blocks play.

### Commit cadence

Sitting-close only (owner-confirmed), plus the truth-seal commit at op creation. Per-beat rejected: friction against a 20–45 minute human sitting for no enforcement gain — nothing outside a single-player sitting touches these files between beats. S1's failure was that enforcement never ran at all; cadence was not the problem.

### What this does not close

Hooks are bash-only (architecture rule), so no hook can *force* the verifier+commit to run. Mitigation is procedural — verifier-PASS-then-close is the sitting's own done condition — plus a passive backstop: next SessionStart surfaces a loud warning if the prior session log has no matching close record (commit, where git exists). Owner confirmed this residual is acceptable under BRIEF §4's stance: the engine makes honest play frictionless, not adversarial-proof — same posture as "a player who opens truth.md has chosen to stop playing."

## Consequences

- **Port cost:** moderate. Canon/transcript/truth append behaviour ~no-op port. New surface: the verifier agent + template split of dossiers (and board) into derived-fact vs hand-authored subsections (owner confirmed in M1 scope).
- **Ergonomics:** bounded once-per-sitting patch of a few fact fields; no full-file regeneration; cannot eat a sitting.
- **Bucket-2 mapping:** S1 → close ritual is the sitting's done condition, verifier-enforced (git-backed where present). S2 → fact fields patched from canon, one value cannot drift in two places. S3/T4 → mechanical, separately-dispatched checks replace self-report. S5 → parity check + documented convention. S6 → schema check.
- **New failure surface:** the patch step must never touch hand-authored prose — held by the explicit template split; a real discipline, not a free lunch.
- **Verifier vs ledger stay separate** (owner-confirmed): ledger = per-beat content/fairness against canon+truth; verifier = per-sitting structural/record integrity. Different cadences, different failure classes.

## nas-core / alter-g-bespoke

| Element | Tag |
|---|---|
| Delta-log → derived-view pattern (state as ordered facts, views computed) | nas-core |
| Verifier-as-separate-reader consistency check | nas-core |
| Append-only-via-commit-boundary enforcement (git-optional layering) | nas-core |
| Beat/record numbering & schema-completeness checks | nas-core |
| `truth.md` structure (deception map, cast truth, fortune, failure states) | alter-g-bespoke |
| Ledger-check semantics (fact-bearing beat detection, thread-per-lie fairness) | alter-g-bespoke |
| `cover.md` trackers / moral ledger / blowback semantics | alter-g-bespoke |
| character-voice dossier firewall (invariant 6) | alter-g-bespoke |
| board/dormant thread-node narrative shapes | alter-g-bespoke (M8 candidate for NAS graph modeling) |

## Assumptions that held

- Markdown files stay the substrate; no DB, no JSON-only store.
- Proposal-tier NAS stays entirely out of M1 — only the deltas/derived-views shape is borrowed. *(Widened by amendment (2) above: borrowed-shape set now also includes GRAPH-4 query headers and MODAL-1 enums as Alter-G-side template shapes; NAS itself still entirely out of M1.)*
- Sitting is the ergonomic anchor for both derivation and close cadence.
- Canon/transcript append behaviour was never the broken part — only cross-file reconciliation and enforcement.

## Owner confirmations (2026-08-10)

1. Commit granularity: sitting-close only. ✔
2. Verifier separate from ledger. ✔
3. Residual enforcement gap acceptable (frictionless > adversarial-proof). ✔
4. Template edits in M1 scope. ✔
5. **Amendment:** git optional — audit trail when present, never a dependency; portable verifier is the enforcement floor. ✔
