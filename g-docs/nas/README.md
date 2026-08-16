# NAS seam documents

NAS (Narrative Architecture System) is a separate project by Francesco Di Ruscio, at [FreysoftIT/nas](https://github.com/FreysoftIT/nas), MIT licensed upstream. Alter-G does not run it. Alter-G borrowed the shape of five of its rules into the M1 state spine, and this directory is the Alter-G-side record of how that was negotiated.

NAS is pre-alpha and says so in its own README upstream: no software, an unstable spec, no stability guarantee. Note that the vendored pin `8f56083` predates both that warning and the upstream LICENSE file, so neither is in `vendor/nas`; both are properties of the upstream repository. The documents here are dated and were written against specific versions. Read them as a record of a discussion, not as current NAS documentation.

## Alter-G-side specifications

Written by the Alter-G author. These are load-bearing: the engine cites them.

- `nas-requirements.md`: what the Alter-G state spine demands of any NAS-shaped substrate, plus the gap analysis against NAS v0.20. Authoritative for the M1 adoption surface. Cited by `agents/verifier.md`, `templates/ops/truth.md`, `templates/world/cast/_dossier.md`.
- `rule-registry.md`: the canonical enumeration of adopted rules and their exercise history. Cited by `agents/ledger.md`, seeded into campaign workspaces from `templates/world/rule-registry.md`.
- `id-namespace-declaration.md`: which id classes require a defining node versus ids-in-place. Cited by `hooks/check-referential-integrity.sh`.

## The seam exchange

Published with the NAS author's consent. Documents marked inbound are his writing, reproduced verbatim; the rest are the Alter-G side.

Inbound, his:

- `seam-proposal-2026-08-10.md`: the proposal that NAS run beside Alter-G as an advisory service rather than underneath it.
- `nas-v0.12-to-v0.17-delta.md`: what changed between the version Alter-G assessed and the version that existed by then.
- `adr-002-draft-inbound-2026-08-10.md`: his draft of the joint governance ADR. Never signed. Its §2 adoption table was superseded by his own later confirmation.
- `nas-drop-3-v0.17-to-v0.19-2026-08-11.md`: four new rules, plus a coverage audit of his own register that argues against his own system.
- `nas-drop-4-v0.20-remote-2026-08-11.md`: the remote handover and pin instruction, with two flags he raised against Alter-G's approach.

Alter-G side, mine:

- `seam-response-2026-08-10.md`: accepts three structural items, draws the line at three, and demands a worked exclusion example.
- `seam-note-2026-08-11-drop-3-decisions.md`: triage of drop 3 and the owner rulings that followed.
- `seam-note-2026-08-11-francesco-ack.md` and `seam-note-2026-08-11-fixes-landed.md`: his acknowledgement of a discrepancy Alter-G caught, and the fixes that landed before the acknowledgement was written.

## Why publish a negotiation

Because the interesting part is not the conclusion, it is what each side got wrong on the way. His ADR-002 draft claimed ten rule clusters against a proposal that had drawn the line at three, and he confirmed it superseded rather than defending it. His register audit found 20 of his own rules claiming "impossible by construction" in a substrate that has no construction, three of them violated at the time of writing. Alter-G's side carried a `nas_edition` field that duplicated a value the submodule pin already derived, and dropped it.

A decision record that only holds the decisions is a worse record.
