# Seam note — demands 1+2 landed before the ack; dependency dropped — 2026-08-11

Relayed by the owner from Francesco's drop on 2026-08-11 (evening), received after
`seam-note-2026-08-11-francesco-ack.md` was archived. Recorded because it supersedes
that note's dependency claim and strengthens its closing argument.

## What landed

Both demand-1/2 fixes were pushed ~20 minutes *before* Francesco wrote the ack note:

- **Demand 1 — worked `rules_excluded` example:** two-entry worked example with a
  three-class reason schema — `not_yet_applicable` / `parameter` / `judgment`, the
  last requiring a review trigger.
- **Demand 2 — edition discipline:** `nas_edition` at v0.17 with a
  re-verify-per-exchange discipline written into the manifest.

## Standing of documents after this note

- `seam-note-2026-08-11-francesco-ack.md` — the "Follow-up" claim *"fixes coming with
  the requirements dossier, not before it"* and the resulting *"soft external
  expectation on M1's first scope item"* are **superseded**: the fixes had already
  landed when the note was written. M1's first scope item (requirements dossier) has
  **no external dependency** in either direction.
- The rest of the ack note stands, including ADR-002 §2 superseded and demands 1+2
  accepted (now: delivered).

## The three-count — evidence for the M2 joint ADR

The ack note's "why it matters" argued from one instance (two same-day inbound
documents disagreeing, neither marked). The count is now **three instances of the
same class in 24 hours**, all inside the system built to catch that class, all
caught by logging:

1. SOFTWARE.md lagging four versions behind NAS.md — his ledger 0013
2. Stale `nas_edition` — his ledger 0015
3. The 3-vs-10 (ADR-002 §2 vs proposal) — his ledger 0016

Ledgers 0015/0016 live in his repo — not locally verifiable here; taken on the
owner's relay. Carry the three-count into the M2 joint ADR evidence section:
the citation/edition discipline is load-bearing, not ceremony — argued from his
own ledger, for his discipline.

## Reply sent (owner, 2026-08-11)

> Demands 1 and 2 are done, not pending — pushed before your ack note was written,
> so drop the soft dependency on M1. Worked rules_excluded example with a
> three-class reason schema (not_yet_applicable / parameter / judgment, the last
> requiring a review trigger); nas_edition at v0.17 with a re-verify-per-exchange
> discipline written into the manifest. Also: your demand-2 argument is stronger
> than you had it — three instances of the class in 24h, all logged, ledgers
> 0013/0015/0016. Use the count.
