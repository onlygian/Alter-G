# Rule Registry

**Scope note:** This file is the engine-side canonical enumeration — the authoritative
source for rule_id, description, and sourcing. The runtime copy lives in each campaign
workspace at `world/rule-registry.md`, seeded from `templates/world/rule-registry.md` at
world-creation (`skills/alter-g/SKILL.md`, State section). The `last_exercised` column on
the workspace copy is written by the ledger agent (REG-1, `agents/ledger.md`); the
`dormant` column is a derived field refreshed by the AAR dormancy-report step
(`skills/alter-g/SKILL.md`, After-action review). This engine-side file is not written to
during play.

**Purpose:** Track adoption status, exercise history, and dormancy of NAS rules integrated into Alter-G, plus Alter-G-specific findings tracked as rule entries.

**Format:** Table of rule_id / description / last_exercised / dormant, seeded from:
- ADR-001 nas-core: two of the five NAS rules (GRAPH-4, MODAL-1) adopted into M1 enforcement by name in `g-docs/decisions/001-m1-derived-state-spine.md` (lines 7, 92); all five (SCENE-3, GRAPH-4, MODAL-1, GRAPH-11, REG-1) are formalized in `g-docs/nas/nas-requirements.md` §4
- Bucket-1: six Alter-G-specific findings from round-2 playtest audits requiring fixes

---

## Registry

| rule_id | description | last_exercised | dormant |
|---------|-------------|-----------------|---------|
| **SCENE-3** (NAS) | Scenes emit deltas; no authored state snapshots exist — structural invariant | never | yes |
| **GRAPH-4** (NAS) | Every generated view records its query along four dimensions (selection, scope, time anchor, audience); a view that cannot show its query is hand-authored by definition and falls under GRAPH-2 — structural invariant | never | yes |
| **MODAL-1** (NAS) | Every statement carries a canonical modality — is (fact), must (law), saw (attestation) — and every observer record carries its own read modality for statements it holds. The set is frozen at three — structural invariant | never | yes |
| **GRAPH-11** (NAS) | Every id namespace declares `requires_node`, by one test: does any fold read state from its members. A referenced id in a `true` namespace with no defining artifact is a dangling reference; in a `false` namespace it is a label and resolves to itself. Undeclared namespace = error, not default — gate invariant | never | yes |
| **REG-1** (NAS) | Each rule records `last_exercised`. A rule no artifact has ever triggered is dormant, reported separately from passing — silence is not compliance, and coverage is a property of the register — lint invariant | never | yes |
| **A1** (Alter-G, Bucket-1) | NPC never-advertise discipline: NPCs never volunteer existence of channels/resources/systems unprompted; may only confirm when asked directly. Applies to noise-tier institutional NPCs (clerks, gate staff, etc.). Blocks coaching in fiction (BRIEF §3 inv. 7). From round-2 finding T1 | never | yes |
| **E1** (Alter-G, Bucket-1) | Out-of-fiction content labeling: editorial asides must be typographically distinct from player-facing narration; no ambiguity between internal state narration and scene text sent to the player. Prose discipline continuous with no mechanical interface seam. From round-2 finding T3 | never | yes |
| **F1** (Alter-G, Bucket-1) | Character-voice fallback protocol (ruling F, Wave 1a): a dispatch terminated by a safeguard escalates in exactly three steps — (1) redispatch fresh with the fiction-frame line attached, (2) rearticulate the same beat from a different angle to a fresh agent, (3) diegetic cut with a remediation narrative that still resolves the player's approach and lands its consequences, delivers every owed fact in the aftermath, and records the elided beat in canon. Orchestrator-authored dialogue is never on the table, on any path. Adopted mechanism: `skills/alter-g/SKILL.md` § "Agent delegation" (orchestrator side) and `agents/character-voice.md` § "The fiction frame" (voice-agent side). From round-2 finding T2 | never | yes |
| **T5-RESERVED** (Alter-G, Bucket-1) | Reserved-noun leakage audit: `skills/alter-g/references/glossary.md` § "Reserved machinery vocabulary" enumerates Ledger, Canon, Beat, Book, Dossier, Truth, Transcript, Clock, Thread, Tracker, Signal — Clock/Thread/Tracker/Signal landed under task 15 (closed). Ongoing discipline: re-audit narration for these words when used in engine-state sense. From round-2 finding T5 | never | yes |
| **S4-DOSSIER** (Alter-G, Bucket-1) | Dossier "History with protagonist" upkeep: make "update History section" an explicit close-of-sitting step for every recurring/protagonist-tier character who appeared, not ad hoc. Discipline-driven consistency prevents dossier drift (cf. S2 cross-file contradiction). From round-2 finding S4 | never | yes |
| **S7-LOG-CADENCE** (Alter-G, Bucket-1) | design-log.md cadence resolved: findings are written at sitting close (AAR may still append synthesis) — owner ruling 2026-08-11, recorded in `g-docs/decisions/001-m1-derived-state-spine.md` (the "Amended: 2026-08-11" entry, ADR-001 amendment) and enforced in practice at `skills/alter-g/SKILL.md` § "Design log — the research layer". From round-2 finding S7 | never | yes |

---

## Notes

- **NAS rules (SCENE-3, GRAPH-4, MODAL-1, GRAPH-11, REG-1):** Adopted into M1 enforcement per ADR-001 amendments and nas-requirements.md §4. All are drawn from NAS.md §14.2 register at vendor pin `8f56083` (v0.20). Descriptions are from the authoritative NAS register.
- **Alter-G rules (A1, E1, F1, T5-RESERVED, S4-DOSSIER, S7-LOG-CADENCE):** Bucket-1 findings from round-2 playtest audits (state audit S1–S7, transcript audit T1–T6). Only the six requiring architectural or discipline fixes are listed here; others (S1, S2, S3, S5, S6, T4, T6) are in progress or require separate handling per their audit entries.
- **Dormancy tracking:** All rules initially dormant (never exercised in M1 or M2 scope). The `last_exercised` field will be populated by the ledger agent at check time per REG-1 (mechanical bookkeeping, no decision required).
- **Bucket-2 acceptance criteria:** Rules S1, S2, S3, S5, S6 (state audit) and T4, T6 (transcript audit) define the verifier pass/fail checks for round-3 sit-down on op 001 (M1 done condition). They are not listed as separate rules here because their fixes are infrastructure (verifier agent design, ledger checks) rather than Alter-G discipline rules.
