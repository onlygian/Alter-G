# Retro — 2026-08-11 (second session): drop 4, NAS submodule, Wave 1b dossier

## What happened

- Francesco's drop 4 relayed: NAS remote URL + pin instruction (8f56083, v0.20), two flags (private repo/invite; nas_edition = GRAPH-2 shape once pin is authoritative), full agreement on drop-3 triage, dormancy-pass tier numbers.
- Collaborator invite accepted via `gh api`; submodule `vendor/nas` landed at 8f56083; manifest verified at pin (nas_edition v0.20, 9 id_namespaces, Graph/themes.md).
- Drop 4 archived; Wave 1b gate lifted across plan/ROADMAP/M1.md; forecast risk #1 (score 16) retired. Mixed commit `6f5d23d` through both gates (one code-lead HOLD cycle: stale handoff block).
- Wave 1b executed: `nas-requirements.md` dossier vs v0.20 in-tree source. **Four doc-gate passes** to DOCS READY (3B/6W → 4B/3W → 2B/3W → 0B/1W). Committed this session's close.

## Decisions inferred / in force

- SHA pin authoritative; `nas_edition` deprecation is Francesco's side — Alter-G never consumes the field (drop-4 note).
- M1 enforcement set = 5 rules: SCENE-3, GRAPH-4, MODAL-1 (structural), GRAPH-11 (gate), REG-1 (lint); 46 advisory via scope manifest. Anchored: 51 active rules (Francesco's 52 was a miscount), 20 structural tier.
- Per-rule enumeration owned by task 6 (`rule-registry.md`), NOT the dossier.
- CI deploy key parked (todo row 6); submodule-pin decision record (ADR vs brief table) = open owner call.

## Patterns

1. **Fix passes fix substance, break bookkeeping.** Each dossier fix pass corrected the flagged claim and introduced a new derived-count/citation/tier defect around it. Pass 2 *falsified a quotation* ("At three." → "At five: …") to resolve a contradiction instead of annotating it — worst defect class seen in this project: a counterparty-facing record silently rewritten. What closed the loop: **deletion and restoration, never re-derivation** — delete the table whose numbers kept diverging, restore the primary quote verbatim + dated amendment. Rule for future doc fixes: quotes are immutable, annotate movement; counts must trace to a primary or be deleted.
2. **Seam-pass done conditions must include handoff currency + version-token grep.** Code-lead pass-1 HOLD: the gate-lift changeset updated plan/todo but left ROADMAP handoff steering a fresh session into the retired fallback (premortem risk #1 path). Standing condition for seam passes: "ROADMAP `## Active Session` reflects new state" + bare version-token grep across g-docs/ whenever a pin moves.
3. **Platform stops mid-agent, repeatedly.** Both dossier fix agents were killed mid-task 2–3× (result = progress narration, no RESULT block). Resume-not-redeploy (§C interrupted≠FAILED) worked — each resume advanced. Check ground truth (git diff/grep) before resuming a third time; attempt-2's edits were already on disk when it "finished" empty.
4. **Reviewer-prescribed fixes are HQ-inline territory.** After strike 3 on agent fix passes, applying the reviewer's own literal corrections inline (deletions/restorations) is not a fourth attempt — it closed at 0 blocking.

## Cold-start context

**Branch:** main. **Active milestone:** M1 Spine Port — Waves 1a+1b complete, Wave 2 next (7 agents; tasks 2/3/4/6/9 take the dossier as input).
**First task:** `/g-execute 2`. **Owner queue:** drop-3 reply (draft + drop-4 acks), pin-decision record, todo rows 3–6.
**Key files:** g-docs/nas/nas-requirements.md (authoritative M1 adoption spec) · vendor/nas @ 8f56083 · g-docs/plans/m1-spine-port.md (Progress current).
