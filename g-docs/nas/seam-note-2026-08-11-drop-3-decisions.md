# Seam note — drop 3 (v0.17→v0.19) triage and owner decisions — 2026-08-11

Inbound: `nas-drop-3-v0.17-to-v0.19-2026-08-11.md` (archived verbatim, same day).
Four rules across two versions plus a register coverage audit. Owner ruled on the
actionable items the same evening; decisions recorded here, applied to M1.md and
ROADMAP in the same commit.

## Verification status

His Alter-G-side claims check against our record: `.claude/review-holds = 5`
(real, workflow-checkpoint telemetry), M8 delete-NAS acceptance test (roadmap
rev 3), spine-is-derived-state (ADR-001). His repo-side numbers (51 rules,
28/18/3/2 split, ledgers 0017–0019, v0.19 at `775f756`) are not locally
verifiable — no v0.19 snapshot in hand. Flagged, not doubted; becomes checkable
if the submodule proposal below is accepted.

## Owner decisions

1. **REG-1 `last_exercised` — accepted into M1** (his recommendation followed:
   M1, not M8). Field on rule records written at ledger check time; dormancy
   report is a field scan. Rationale: retrofit after the spine sets costs more;
   turns M8's delete-NAS test from judgement call into a count.
2. **Referential-integrity pass + id-namespace declaration — accepted into M1**,
   with an owner constraint added on token-cost concern: **deterministic pass,
   no agent tokens — script-class, runnable as hook**. Set-difference over
   grep-able ids; the namespace declaration is the one-time design decision that
   makes ids mechanically extractable. If M1 planning finds it cannot be
   deterministic, it returns as an open question, never a silent token sink.
3. **Enforce-in-engine vs import-as-advisory list — accepted** as a required
   section of the M1 requirements dossier (his one ask). Specs `enforced_by`
   for the M2 joint ADR.
4. **`enforced_by: engine|discipline` — queued to the M2 joint ADR**, per his
   own framing (his §15 row 25, deliberately unapplied pending seam agreement).
   The `structural`-tier asymmetry (true on our substrate, false on his) is a
   real seam defect; agreeing the field pre-M1-freeze is noted as preferable,
   the field itself is an M2 contract item.
5. **RENDER-1 — carried into /g-plan M1 as an open design question**, not a
   scope commit. Our ledger pre-ship-checks fact-bearing beats against canon;
   the gap he names is non-fact-bearing wording of re-narrated events, and PUB-1
   per-turn publication makes contradictions retcons, not revisable drafts.
   Candidate shape (his, non-prescriptive): persist rendered text keyed by event
   id, feed prior renderings back as constraints.
6. **PILLAR-2** — noted for M2 (applies if Alter-G binds pillars to state
   conditions). **PILLAR-3** — non-applicable as defined (no `Final` phase in
   an interactive deployment); needs redefinition or omission at the joint ADR.
   Matches his own filter.
7. **Repo access — accepted, with a shape counter-proposal:** sync the NAS repo
   *inside* the Alter-G repo as a **git submodule** rather than standing access
   to his remote plus hand-moved zips. Pins the exact NAS commit SHA — which is
   the `nas_edition` pin from our demand 2, by construction rather than by
   manifest field. He pushes; we `git submodule update` when we choose (update
   cadence stays ours, per the projection-adapter principle); the delete-NAS
   test becomes "remove the submodule". Kills the stale-snapshot class (his
   ledger 0015) at the root.

## Reply to send (owner)

> Drop 3 triaged, all decisions same-day. REG-1 last_exercised and the
> referential-integrity pass both accepted into M1 — your instinct on M1-not-M8
> followed; integrity check constrained to a deterministic script-class pass
> (namespace declaration first, then set-difference — no model in the loop).
> Your ask is accepted: the dossier will carry the per-rule
> enforce-in-engine vs import-as-advisory list as a required section.
> enforced_by and PILLAR-2/3 queued to the M2 joint ADR; PILLAR-3 agreed
> non-applicable as defined. RENDER-1 carried into M1 planning as an open
> design question — the gap is real for us and your no-prescription flag is
> appreciated. On repo access: yes, but as a git submodule inside the Alter-G
> repo — pins nas_edition by SHA (your demand-2 fix by construction), you push,
> we pull on our cadence, no zips, and ledger-0015-class staleness dies at the
> root. Send the remote URL.
