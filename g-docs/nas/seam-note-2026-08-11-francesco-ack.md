# Seam note — Francesco acknowledges the 3-vs-10 discrepancy — 2026-08-11

Relayed by the owner from Francesco's team note on 2026-08-11, in the same working session
that received the 2026-08-10-dated inbound drops (the session ran past midnight). Recorded
here because it arrived in chat only and changes the standing of an archived document.

## What he confirmed

- **The 3-vs-10 catch is correct, his error.** ADR-002 §2 lists ten clusters (~14 rule
  IDs: SCENE-3, GRAPH-2/9, GRAPH-4, §7.5 triage, MODAL-1, MODAL-3, VAL-1, TIME-1/2,
  MOD-1/2, GRAPH-8) under a structural-or-gate header; the proposal says three.
- **Mechanism:** ADR-002 was drafted *before* the embedding concern was raised; the
  three-structural agreement came after; the proposal was written to it; the ADR was
  never revised. Both shipped together, unmarked. His words: "not a line that crept —
  a superseded document shipped live alongside its replacement."
- **His own classification:** ledger-0013 class (doc lagging its source), third instance
  that day, first to cross the seam to a collaborator.
- **The delta-note overclaim too:** "M8's top premortem risk is retired" vs ADR-002 §5's
  "stability of addressing, never of content" — he confirms our reframe (citation rot
  dead, content still moves) and that our premortem stays.

## Standing of documents after this note

- `adr-002-draft-inbound-2026-08-10.md` — **§2 adoption table superseded** by the
  proposal's line-at-three. The rest of the draft remains useful input for M2. A revised
  draft is expected from his side; ours negotiates from the requirements dossier
  regardless.
- `seam-proposal-2026-08-10.md` — remains the authoritative statement of his position:
  three structural items, remainder advisory.
- `nas-v0.12-to-v0.17-delta.md` — TL;DR item 2 read with the content-vs-addressing
  correction above.

## Follow-up (same day, his words via owner)

"§2 vs the proposal: three. The ADR predates the decision and I never revised it — my
error, same class as the SOFTWARE.md drift in my own ledger. Marking it superseded rather
than arguing it. Your demands 1 and 2 both verified true on my side; fixes coming with the
requirements dossier, not before it."

So: ADR-002 §2 is **superseded on his side too** (marked, not argued); **demands 1 and 2
are accepted** — the worked `rules_excluded` example and the register-citation/edition
discipline arrive timed to our requirements dossier, which puts a soft external
expectation on M1's first scope item. No date pressure: his fixes wait on our dossier,
not the reverse.

## Why it matters for the contract

Demand 2 of our response (register citations, never paraphrases; live edition checks per
exchange) was validated by events before the joint ADR exists: two same-day inbound
documents disagreed and neither was marked. Carry into the M2 joint ADR as evidence the
discipline is load-bearing, not ceremony.
