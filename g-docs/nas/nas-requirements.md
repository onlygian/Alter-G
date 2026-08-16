# NAS requirements & expectations dossier — Alter-G M1 spine

**Purpose:** Specify what the Alter-G derived-state spine demands of any NAS-shaped substrate (M1-M2 contract layer), the architectural invariant that constrains two-place modality adoption, and the gap between Alter-G's expected adoption surface and NAS v0.20 as pinned at commit `8f56083`.

**Currency rule:** This dossier is refreshed per NAS version and never blocks the build. It informs the template-shape freeze (GRAPH-4 query headers + MODAL-1 enums adopted into templates in Wave 2) and serves as one input to the M2 joint ADR.

**Primary sources (all commitments cite by ID):**
- NAS.md (§14.2 register) at vendor pin `8f56083` — the source of truth for rule IDs, tiers, and definitions
- nas-manifest.yaml (id_namespaces block) at vendor pin `8f56083` — machine-readable set-difference source for namespace declarations
- Ledger 0019 (dormancy pass) in vendor/nas/ledger/ at `8f56083` — the authoritative count of ruled vs. dormant
- ADR-001 (M1 derived-state spine) — Alter-G's decision anchoring all downstream constraints

---

## 1. Spine demands — what Alter-G's derived-state architecture requires of any NAS substrate

Per ADR-001 and BRIEF §4.2, the Alter-G state spine embodies these semantic demands, all adopted into the NAS framework as structural invariants:

### Delta-shaped canon, deltas-only writes (SCENE-3, NAS.md §14.2)

**Demand:** A fact is never asserted in two places. Current state is derived from an ordered delta record, never hand-typed into a view. Any substrate must enforce append-only on the delta record and provide a deterministic function from deltas to view state.

**Rationale:** Alter-G round-2 playtests found that contradictions — a crew count in canon vs. dossier, beat numbering divergence across files — are only detectable if both sources derive from a single upstream fact. Deltas-only is the structural form of that constraint.

**Alter-G implementation:** `ops/NNN/canon.md` is append-only (one delta-shaped line per fact + beat ref). `world/board.md`, `world/private.md`, `world/dormant.md`, `world/cast/<name>.md` "Facts established" blocks, and `cover.md` fact-fields are derived views patched from canon + transcripts by the verifier agent at sitting close (ADR-001 "Files and writers").

### Append-only semantics with git-optional enforcement (ADR-001 "Enforcement layers")

**Demand:** Append-only must be verifiable without requiring git, but should be audited where git exists. The portable layer (always runs) performs the mechanical checks; the audit layer (when git exists) stages files and commits one per sitting close.

**Rationale:** Not every player workspace is a git repo. Frictionless honest play is the goal; adversarial-proof is not (BRIEF §4).

**Alter-G implementation:** Verifier agent Check 1 (append-only integrity) degrades gracefully: with git, a line-diff against the last commit; without git, skipped-and-noted. All other checks (ledger coverage, beat parity, schema validation, cross-file fact consistency) run in full regardless.

### KnowledgeScope model — derived views declare their query (GRAPH-4, NAS.md §7.5)

**Demand:** Every generated view record its query along four dimensions as provenance:
- **Selection** — which facts (and whose knowledge in the case of dossiers)
- **Scope** — whose record (reader vs. character vs. faction; canonical vs. per-observer)
- **Time anchor** — as of when (full career vs. through-end-of-op, etc.)
- **Audience** — for whom

**Rationale:** Alter-G S2 (round-2 finding): a dossier/canon contradiction survived two sittings because it was unclear whether both documents answered the same question. Three-way split: real conflict (fix it) / different question (nothing is wrong) / claim-hardened-into-fact (audit trail issue). Without query provenance, all three are indistinguishable.

**Alter-G implementation (M1-M2 template freeze):** Derived views (`cover.md`, `world/board.md`, `world/private.md`, `world/dormant.md`, dossiers) gain a header block recording selection/scope/time/audience before the first fact line. Handmade prose sections are never regenerated.

**NAS mapping:** Adopted as GRAPH-4 structural invariant (NAS.md line 1487, register row): *"Every generated view records its query along four dimensions — selection, scope, time anchor, audience; a view that cannot show its query is hand-authored by definition and falls under GRAPH-2"*

### Is/must/saw modality — two-place canonical + read (MODAL-1, NAS.md §7.8)

**Demand:** Every statement carries a **canonical** modality — `is` (fact), `must` (law), `saw` (attestation) — and every observer record carries its own **read** modality for statements it holds. The set is frozen at three per NAS.md line 1495.

**Rationale:** Invariant 6 (information asymmetry) requires that a doubled asset's dossier holds their cover as sincere truth. The deception is the gap between canonical modality (`saw`) and the holder's read (`is`). Making that gap mechanical — rather than a discipline-only constraint — allows the ledger agent to detect "no thread, no lie" at sitting close.

**Alter-G implementation:** `truth.md` statements (deception map, cast truth) carry one modality field. Cast-truth lines carry a per-holder read modality. **Dossiers carry zero modality fields** (see Invariant-6 constraint below). Ledger agent verifies: every `saw`-read-as-`is` must have at least one reachable attesting scene.

**NAS mapping:** Adopted as MODAL-1 structural invariant (NAS.md line 1495, register row): *"Every statement carries a canonical modality — is (fact), must (law), saw (attestation) — and every observer record carries its own read modality for statements it holds. The set is frozen at three"*

### Verifier as separate reader (ADR-001 "The verifier agent", nas-core tag)

**Demand:** The agent that certifies append-only integrity and patches derived views must be a separately-dispatched reader, never the orchestrator self-certifying its own beat log.

**Rationale:** Root cause of Alter-G S3/T4: orchestrator grading its own homework. A second opinion, even trivial, catches silent errors (e.g., ledger coverage claim without proof).

**Alter-G implementation:** Verifier agent (small model, once per sitting close) runs five checks and writes a terse pass/fail into the session log. Checks 1–5 require no git.

**NAS mapping:** Described in ADR-001 as nas-core; not explicitly a rule in NAS.md but foundational to the Evidence Loop (§14).

### Fair-play and canon invariants preserved (BRIEF §3 invariants)

**Demand:** The substrate must not break the invariants that fairness depends on: truth is written before play, every deception carries a discoverable thread, facts bind the narrator, no dice ever.

**Rationale:** These are the design constitution (BRIEF §3). No system change can weaken them.

**Alter-G implementation (implicit in ledger agent):** Ledger agent verifies at every fact-bearing beat that canon entries are consistent with truth, threads are discoverable, and no lucky breaks introduced. The verifier check (cross-file fact consistency) prevents silent divergence between the two.

---

## 2. Invariant-6 constraint — read-modality records live truth-side only

This is the physical firewall that makes two-place modality safe in Alter-G.

### The constraint

From BRIEF §3 invariant 6: *"Information asymmetry is structural. Characters speak from dossiers containing only what they know; a doubled asset's dossier holds their cover as sincere truth. The component that voices a character must be physically unable to read the truth file."*

Mapped to two-place modality (seam-response-2026-08-10.md, response to question 1.3):

> Canonical modality goes on statements in `truth.md`, per-holder readings go in `truth.md`'s cast-truth section, **dossiers change nothing**. The fairness check — every `saw`-read-as-`is` must have at least one reachable attesting thread — runs at the ledger agent's existing cadence, **truth-side**. That's "no thread, no lie" made mechanical, and we want it.

### Why this matters

If read-modality records ever materialize in the dossier files themselves (which character-voice agents read), the gap between the canonical claim and what the character believes becomes readable by the component that is supposed to be firewall-isolated. The deception leaks into the exact file the character-voice cannot see.

**The test:** Any future evolution of the NAS framework that proposes moving `read_modality` (or any equivalent per-observer belief record) from graph-side/truth-side into observer-held files is a no-cross line for Alter-G integration. It fundamentally breaks invariant 6.

### Current NAS design (v0.20)

Per NAS.md §3 and §7.5 (line 715): per-observer `read_modality` lives in the **node's** scopes list (§7.8 "graph-side", truth-side in Alter-G terms), never in any observer's own file. **This design already agrees with our constraint.** No collision at v0.20.

The constraint is further encoded as **GRAPH-10** (NAS.md line 1493, structural invariant): *"A materialized projection inherits the union of the scopes it selected from, and may be written only where every reader of that location already holds at least that scope. A view spanning several observer scopes is never materialized inside one of them."* Alter-G's invariant 6 (character-voice firewall) contributed this rule directly — it was found by Alter-G during seam negotiation and missing from the register; NAS v0.20 names Alter-G as the rule's origin (NAS.md:731: "This was found by **Alter-G** (ledger 0016), whose invariant 6 makes the firewall architectural").

---

## 3. Gap analysis — Alter-G adoption surface vs. NAS v0.20 (pin `8f56083`)

This section compares what Alter-G intends to adopt vs. what exists in NAS at v0.20.

### 3.1 Template-shape implications — GRAPH-4 query headers and MODAL-1 enums

**Adopted into templates in Wave 2 before the shape freezes.**

| Shape | NAS source | Alter-G adoption | Implementation |
|---|---|---|---|
| GRAPH-4 query header | NAS.md §7.5, register line 1487 | Derived views (`cover.md`, `board.md`, `private.md`, `dormant.md`, dossiers) declare selection/scope/time/audience before facts | One header block per view; handmade prose sections untouched |
| MODAL-1 canonical modality | NAS.md §7.8, register line 1495 | Statements in `truth.md` carry one enum: `is` \| `must` \| `saw` | One field per statement in deception map and cast truth |
| MODAL-1 read modality | NAS.md §7.5 (line 715) and §7.8, register line 1495 | Cast-truth lines carry per-holder read modality; dossiers carry zero modality fields | Per-holder enum on truth-side cast-truth lines; ledger agent verifies threads |

**No blockers at v0.20.** All three are already structural invariants in NAS and already part of the adopted spine.

### 3.2 Id namespace declarations (GRAPH-11, REG-1, nas-manifest.yaml)

NAS v0.20 introduces GRAPH-11 (NAS.md line 1494) and the machine-readable `id_namespaces` block in nas-manifest.yaml to address ledger 0019's finding: 49 of 64 ids sat unresolved because "dangling reference" and "id-in-place" were indistinguishable.

**GRAPH-11 rule (register):** Every id namespace declares `requires_node`, by one test: does any fold **read** state from its members. A referenced id in a `requires_node: true` namespace with no defining artifact is a **dangling reference**; in `requires_node: false` it is a label and resolves to itself. **Undeclared namespace = error, not default.**

**REG-1 rule (register, v0.19):** Each rule records `last_exercised` — the id of the most recent artifact that actually triggered it. A rule with no exercising artifact is **dormant**, and dormancy is reported separately from passing. Coverage is a property of the register, not of any one check.

**Alter-G relevance:** Both M1-adopted. Alter-G intends to declare its own namespaces (in `g-docs/nas/id-namespace-declaration.md`, M1 task 9) and enforce referential integrity via a deterministic set-difference check (M1 task 10: `hooks/check-referential-integrity.sh`). The pro-league corpus (NAS project) declares 9 namespaces in nas-manifest.yaml (lines 126–204):
- `world` (true), `faction` (true), `char` (true), `fact` (true), `val` (true), `setup` (true), `theme` (true) — all require nodes
- `loc` (false), `rv` (false) — labels only, no node required

REG-1 adoption: the ledger agent populates `last_exercised` on rule records at ledger-check time; dormancy report is a field scan with no cost beyond honesty.

**Adoption required in M1.** Implementation: namespace declaration (task 9) → deterministic set-difference check via bash hook (task 10) → wired at sitting close (task 11). No model in the loop; no decision per id — all decisions made at task-9 declaration time per GRAPH-11 rules (NAS.md:725, seam-note-2026-08-11-drop-3-decisions.md:58-61). REG-1 is a mechanical bookkeeping step with no integration cost (seam-note-2026-08-11-drop-3-decisions.md:19-22).

### 3.3 The three violated structural rules (from ledger 0019)

Ledger 0019 (dormancy pass, 2026-08-11) audited all 51 active rules against the pro-league corpus and found three violations — all `structural` tier (impossible-by-construction).

**These are findings *against the pro-league project*, not against NAS itself.** They demonstrate that the structural tier is undertested because nothing has exercise authority on hand-maintained markdown.

| Rule | Violation in pro-league | Alter-G risk |
|---|---|---|
| **GRAPH-8** | `faction_the_league` carries `level: institution` with comment claiming derivation from `member_of` depth; the node has no `member_of` of its own. | Low. Alter-G has no faction nodes (M1 scope). M8+ may add them; GRAPH-8 is already written. |
| **GRAPH-2** | `members: [char_marek, char_kes, …]` on faction is hand-maintained inverse index of `member_of` on character nodes; contains a literal `...`. | Low. Same as above — no faction state in M1. |
| **OBS-1** | OBS-1's artifact exists and is called `canonised_in` — exactly one fact node carries it. The violation was not missing; it was written down in the correct field and never read. A tier that says "structural" (impossible by construction) is precisely the tier nobody checks. | **Medium.** This is a structural guarantee that Alter-G expects: every canonical fact must carry an observation record (`canonised_in` field, binding operation + timestamp per NAS.md §2). Our ledger agent must emit these at every fact-bearing beat. Ledger 0019 found OBS-1 violated during this pass (auditing the pro-league corpus), confirming the rule itself is sound. The tier problem is real: structural rules sit unexercised because nothing has sufficient authority on hand-maintained markdown. |

**Adoption strategy:** OBS-1 is already part of Alter-G's ledger-check contract (ADR-001 "The verifier agent" — Check 2). The ledger agent will populate `canonised_in` on every canon entry. The test itself (mechanical superset check per Principle I) is a M2/M8 verification task, not M1 in-engine.

### 3.4 Dormancy: the "impossible by construction" tier problem

From ledger 0019 line 84 (§"Violated (3)"): *"20 of 51 rules — 39% of the register — carry that tier. There is no construction. The corpus is hand-maintained markdown. Every structural rule is currently enforced by author discipline, frequently expressed as a comment asserting compliance…"*

**Verified count:** Ledger 0019 states **51 rules audited** (line 2); the register in NAS.md has one retired (WORLD-1) plus 51 active = 52 total. **Francesco's message said "20 of 52" rules claim "impossible by construction."** The primary source (ledger 0019, the direct count) says 51 active. The discrepancy is a miscount: working notes carried 52, ledger 0018 "corrected" it to 50 (also wrong), and the true count is 51 active + 1 retired (ledger 0019 lines 17–26).

**Resolution:** Carry the verified primary count **51 active rules, 20 of which (39%) assert "impossible by construction."** Document the 52-count as a working-notes miscount, independently corrected by the primary source.

**Three rules violated now (confirmed):** GRAPH-8, GRAPH-2, OBS-1. All are structural tier. None are Alter-G M1 showstoppers (see section 3.3 above).

**Six rules dormant with live subject (dangerous class):** GRAPH-1, GRAPH-5, READER-2, FACET-2, VAL-3, WORLD-3. All have something to check in pro-league but were dormant as of pass start; READER-2 was exercised during the dormancy pass and passes. (SCENE-2, outside the dangerous six, was also run and passes.) Alter-G note: most of the six require game-loop machinery (scenes, agents, moves) not present in M1 spec phase.

### 3.5 Exclusions and the scope-manifest mechanism

NAS v0.20 includes `rules_excluded` in nas-manifest.yaml (lines 56–91) as a gate mechanism. Pro-league manifest declares two exclusions (both `not_yet_applicable`): PUB-1 (publication boundary, no release yet) and CONTRACT-2 (roadmap item claim, no roadmap authored yet).

**Alter-G adoption:** M2 ADR will populate `rules_excluded` with reasoned entries. M1 enforces two register rules beyond the template-shape adoptions: GRAPH-11 (gate — referential-integrity check) and REG-1 (lint — `last_exercised` tracking); all others are advisory through the scope manifest.

---

## 4. Enforce-in-engine vs. import-as-advisory — what goes to M1 vs. M2

### Five items adopted into M1 spine

These are now part of the Alter-G architecture and are enforced/checked at the defined cadence:

| Item | NAS rule | Enforce | Cadence | Ownership |
|---|---|---|---|---|
| Deltas-only canon | SCENE-3 (structural) | Verifier check 1 at sitting close | Per sitting | Verifier agent (M1) |
| Query provenance (GRAPH-4) | GRAPH-4 (structural) | Template format, ledger spot-check | Per view generation | Verifier agent patches; ledger spot-checks scope dimension (M1-M2) |
| Two-place modality | MODAL-1 (structural) | Enum on statements (truth-side); ledger verify threads | Per fact-bearing beat | Ledger agent (M1); template format (M1-M2) |
| Id namespace declaration & integrity check | GRAPH-11 (gate invariant) | Manifest declaration (task 9) + deterministic set-difference script (task 10) | At sitting close | Namespace manifest + `hooks/check-referential-integrity.sh` (M1); integration tested (task 11, M1) |
| Rule dormancy tracking | REG-1 (lint invariant) | Ledger agent writes `last_exercised` at check time; dormancy report scans for never-triggered rules | Per sitting close | Ledger agent (M1) — no token cost, mechanical bookkeeping step |

All five are in-engine for Alter-G. Three (SCENE-3, GRAPH-4, MODAL-1) are already commitments in ADR-001 and BRIEF §3; GRAPH-11 and REG-1 (id namespace declaration & integrity check, rule dormancy tracking) are adopted per seam-note-2026-08-11-drop-3-decisions.md as deterministic-script class M1 implementations. NAS provides the rule names and formal definitions; Alter-G implements the enforcement.

### Everything else is advisory through the scope manifest (M2)

The remaining 46 rules in NAS.md §14.2 become advisory findings:
- **Scope manifest declares which rules apply** (rules_excluded, with reasons)
- **Ledger agent or external tool (M8+) surfaces findings**
- **Alter-G decides per-finding whether to act, defer, or decline**

**M1 enforcement set and advisory boundary** (per-rule enumeration owned by task 6, `rule-registry.md`):

**M1 enforced (5):** SCENE-3 (structural) · GRAPH-4 (structural, via template shapes) · MODAL-1 (structural) · GRAPH-11 (gate — referential-integrity check) · REG-1 (lint — `last_exercised` dormancy tracking).

**GRAPH-10 (structural):** advisory *as a NAS register rule* only because its guarantee is enforced on our side by the invariant-6 firewall — it remains the no-cross line of §2.

**All other rules (46): advisory** via the scope manifest. Per-rule enumeration is owned by task 6 (`rule-registry.md`), not this dossier. Anchored counts (register at pin + ledger 0019:84): 51 active rules; structural tier = 20, of which 3 are M1-enforced and 17 advisory (GRAPH-10 among them); M1 set = 5 enforced / 46 advisory. Tier subtotals for the advisory remainder are deferred to task 6 with the enumeration.

Per seam-response §2 "Where's the line" (sent 2026-08-10): *"At three. Everything else advisory, through the scope manifest, and we'll populate `rules_excluded` honestly with reasons."* **Amended 2026-08-11** (drop-3 decisions, seam-note-2026-08-11-drop-3-decisions.md §1–2): GRAPH-11 namespace integrity (§2) and REG-1 dormancy tracking (§1) accepted into M1, bringing the enforced set to five. The advisory-via-scope-manifest position is unchanged.

This keeps Alter-G's independence. If NAS moves and Alter-G is not ready, we don't move — the whole point of the beside-not-underneath design (seam-proposal §1).

---

## 5. Provenance and open questions

### Provenance trail for key claims

| Claim | Primary source | Secondary source |
|---|---|---|
| Five items adopted in M1 (deltas-only, query headers, two-place modality, namespace integrity, dormancy tracking) | ADR-001 "Decision", seam-note-2026-08-11-drop-3-decisions.md §1–2 | NAS.md SCENE-3, GRAPH-4, MODAL-1, GRAPH-11, REG-1 register rows |
| Invariant-6 constraint (read-modality truth-side only) | seam-response §1.3 | BRIEF §3 inv. 6 |
| 51 rules audited, 20 claim "impossible by construction", 3 violated | Ledger 0019 lines 1–99 | drop-4 note (Francesco's message, secondhand) |
| GRAPH-4 four dimensions (selection/scope/time/audience) | NAS.md §7.5 line 707 (register citation) | seam-response §1.2 |
| GRAPH-11 namespace declarations | nas-manifest.yaml lines 126–204 | NAS.md line 1494 (register row) |

### Discrepancy noted and carried

**Claim:** Francesco's message (relayed in drop-4 note): *"20 of 52 rules claim 'impossible by construction'"*  
**Primary source:** Ledger 0019 header and ledger 0019 line 84: *"20 of 51 rules — 39% of the register — carry that tier"*  
**Resolution:** Carry verified count: **51 active rules, 20 of which assert structural tier ("impossible by construction").** Documented in drop-4 note as noted-and-accepted per carry-over rule.

### Open questions resolved in seam exchange

1. **Does MODAL-1 collide with Alter-G invariant 6?** No — NAS design already agrees (read-modality graph-side, not in observer files). Adopted without modification (seam-response §1.3).
2. **Where's the line on adoption?** Originally three — deltas-only, query headers, two-place modality (seam-response §2, 2026-08-10: "At three."). Amended to five on 2026-08-11 with the drop-3 acceptances of GRAPH-11 (namespace integrity, gate) and REG-1 (dormancy tracking, lint); everything else advisory via scope manifest.
3. **Timing?** M1 dossier (this document), M2 joint ADR, M8 build (seam-response §3).
4. **Who writes the adapter?** Alter-G side — owns file shapes, cadence, and whether to move (seam-response §4).

---

## 6. Summary for the template-shape freeze (Wave 2)

Before template shapes freeze in Wave 2, confirm:

1. **Query header block** (GRAPH-4) — four dimensions (selection/scope/time/audience) on every generated view. Format TBD (inline YAML vs. markdown table).
2. **Modality enum** (MODAL-1) — one field on `truth.md` statements (deception map and cast truth), values `is` | `must` | `saw`. Cast-truth lines also carry per-holder read modality.
3. **Dossier fields** — remain unchanged; zero modality fields (invariant-6 constraint).
4. **Referential-integrity hook** (GRAPH-11) — `hooks/check-referential-integrity.sh` wired at sitting close; validates namespace declarations deterministically.
5. **Dormancy tracking** (REG-1) — ledger agent populates `last_exercised` on rule records at check time; no visible change to user flow.

**Engine surface changes:** Items 1–3 are format/metadata. Items 4–5 add new engine surface (M1 hook; M1 ledger agent tracking step) and a mechanical bookkeeping layer (dormancy report). The verifier agent and ledger agent own enforcement; scope is narrow (deterministic set-difference, mechanical field population).

---

*Dossier closed and ready for M2 ADR negotiation. Any future NAS version changes will trigger a refresh of section 3 (gap analysis) and section 5 (provenance). Currency is per version, not per session.*
