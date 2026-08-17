# Roadmap

## Active Session

━━━━━━━━━━━━━━━━━━━━
HANDOFF — Alter-G | branch: main
━━━━━━━━━━━━━━━━━━━━
Done this pass:   · PUBLIC RELEASE SHIPPED. This repo is live at
                    github.com/onlygian/Alter-G, MIT, 75 files, root commit
                    eec4148. Fresh history, so SESSION-CAPTURE.md (employment
                    and health details) never existed here rather than being
                    stripped from it
                  · NAS cleared by its author: FreysoftIT/nas is public + MIT,
                    Copyright (c) 2026 Francesco Di Ruscio. All 9 seam documents
                    published with his consent; vendor/nas pinned at 8f56083
                  · G-Forge scaffolding gitignored rather than forked (.claude/,
                    G-RULES.md); CLAUDE.md points at onlygian/G-Forge instead
                  · Both gates passed: DOCS READY + MERGE READY, zero findings.
                    Doc gate caught 4 blocking errors first, incl. a false MIT
                    claim about the vendored pin
                  · Retro: g-docs/retros/2026-08-17-alter-g-public-release.md
Next up:          · THIS REPO IS NOW THE DEVELOPMENT HOME. G-Heroes is archived
                    at 88ac58c and is being moved to the graveyard
                  · Tier-3 round 3 = Wave 6, M1's last open item. Sitting 006 is
                    OPEN in the live campaign, Close block empty, no verdict yet
                  · DECIDE: .claude/ is gitignored here, so agent-memory (6
                    files of hard-won review lessons) and the observer journal
                    are a single unversioned on-disk copy. Consider un-ignoring
                    .claude/agent-memory/ so the lessons are backed up
                  · PROMOTE todo row 7 (commit-gate repo scoping). Three-for-
                    three: it blocked task 26 in August and blocked this
                    release commit from every tool. check-commit.sh resolves
                    --show-toplevel from the SESSION dir before any cd runs, so
                    a commit in a second repo never sees its own sentinel.
                    Only the ! prefix gets through. The observer has the same
                    blind spot — it journalled 1 commit for a session with four
Active context:   · Clean and level with origin/main at eec4148
                  · G-Forge works here on disk but is NOT versioned. A fresh
                    clone gets no scaffolding — run /g-init to reinstall
                  · New doc-reviewer memory: verify a third party's licence
                    against the vendored artifact AT ITS PIN, never the upstream
                    page. A case-insensitive MIT grep false-hits inside
                    committed/omitted/emitted
                  · Absolute-path sweeps need all four shapes: D:\, D:/,
                    MSYS /d/, WSL /mnt/. The MSYS form survived the first pass
                  · Scope every gate prompt: named files, baseline declared
                    off-limits, exact commands, expected output, tool-call
                    target. Unscoped ran 20 min; scoped ran 4 tool calls
━━━━━━━━━━━━━━━━━━━━

## Milestones

### M0 — The Cheeky One-Shot
**Status:** ✅ Complete — closed 2026-08-10 as a success per owner ruling. One-shot build merged to main as the v0.1.0 trunk baseline (merge-then-port, ruling D); two sittings played; round-2 findings triaged (12 unique, g-docs/playtest/); rulings A–H signed; ADR-001 accepted and verified. Remaining fix/playtest items moved to M1 by finding ID — nothing orphaned.
**Version:** v0.1.0 (shipped)
**Goal:** Highest Fable tier gets BRIEF.md + alter-g.skill and one instruction: build it.
**Scope:**
- One-shot build in isolated worktree/branch (quarantined)
- Owner plays one sitting of the result
- Findings to design-log.md — timebox: one generation pass, no repairs

**Depends on:** —
**Premortem (historical, as written at planning):** anchoring (high — quarantine + findings-only deliverable; M1 starts from BRIEF, not M0 code) · time sink (med — timebox, no repairs) · false confidence either way (low — design-log frames it as data on what discipline must enforce). *Note at close: the anchoring mitigation was superseded by owner ruling D (merge-then-port, 2026-08-09) — M1 ports the merged v0.1.0 baseline, deliberately.*

---

### M1 — The Spine Port
**Status:** 🔄 In progress — Waves 1a/1b/2/3/4/5 closed (commits 1992456, 6f5d23d, ca7679a, 5c64889, 1483c1c). Remaining: Wave 6, the Tier-3 round-3 human gate (task 29, owner-run).
**Version:** v0.2.0 (minor — verifier agent + derived-state spine + rules fixes = new capability)
**Goal:** The alter-g skill runs on the ADR-001 derived-state spine, proven by a clean Tier-3 round 3 on live op 001.
**Scope (ordered):** Build phases follow ruling B in full — fix → sweep → playtest → NAS (the NAS *build* stays last, at M8). The requirements dossier leads only because it is document-work that must precede the template-shape freeze in the port — it is not the NAS build step.
- NAS requirements & expectations dossier (`g-docs/nas/nas-requirements.md`) — what the ADR-001 spine demands of any NAS-shaped substrate (delta grammar, append-only semantics, KnowledgeScope model, is/must/saw modality, derived-view materialization, file substrate + zero runtime dependency, fair-play/canon invariants the format must not break) + the invariant-6 constraint (read-modality records truth-side only) + gap analysis vs NAS v0.20 (source in tree: vendor/nas @ 8f56083). Adopt GRAPH-4 query header + MODAL-1 enums into template shapes BEFORE they freeze. Refresh comparison column per NAS version — never blocks the build. Required section per drop-3 ask: per NAS rule, enforce-in-engine vs import-as-advisory (specs `enforced_by` for the M2 joint ADR)
- REG-1 `last_exercised` on rule records (drop 3, accepted 2026-08-11) — written at ledger check time; dormancy report = field scan; makes M8's delete-NAS test a count
- Referential-integrity pass + id-namespace declaration (drop 3, accepted 2026-08-11) — deterministic, script-class, no agent tokens
- Bucket-1 rules fix wave: ruling A never-advertise + two-sided ledger · ruling E out-of-fiction channel register · ruling F standing frame + escalation ladder into SKILL.md + character-voice.md · T5 reserved nouns into glossary · S4 dossier completeness · S7 log cadence
- Port skill onto ADR-001 spine: verifier agent, derived world/cover fact-fields, template splits (sessions Close block, dossier Facts-established, board state), sitting-close ritual + commit, truth-seal commit
- Tool-layer truth.md scoping (F)
- Playtest repo readiness: git init + pre-commit lib/ check
- Tier-3 round 3 on op 001 — dirty continuity per ruling H

**Acceptance criteria (Bucket-2):** S1 real commits at sitting close · S2 cross-file fact consistency · S3/T4 mechanical ledger coverage + logging · S5 beat-number parity · S6 session-log schema
**Depends on:** — (M0 informs, never blocks)
**Premortem:** scope blow-up (high — spine + fixes + playtest in one milestone; mitigations: Bucket-2 stays acceptance criteria not build surface, fixes-first sequence, /g-plan waves it) · playtest-repo ground state (med — zero commits, suspected broken pre-commit lib/; explicit scope items before round 3) · corpus-edit drift vs BRIEF (med — BRIEF-wins rule + doc gate on every corpus edit) · requirements doc becomes spec-chasing (med — demands derive from ADR-001 + BRIEF, frozen Alter-G-side; only the comparison column updates per NAS version)

---

### M2 — Playable op core
**Status:** ⬜ Not started
**Version:** v0.3.0
**Goal:** One op playable end to end on the Analyst track; fairness machinery proven.
**Scope:**
- Truth/canon/ledger loop on op 001 (Karadeniz) fixture — fixture lives in `g-dev/fixtures/`, not player state
- Ledger agent — pre-ship check of fact-bearing beats vs canon + truth
- Operations mode minimal
- Sittings + anti-binge cadence
- Analyst track playable
- Joint ADR with Francesco — seam contract negotiated from the NAS requirements dossier, his 2026-08-10 proposal, and his inbound ADR-002 draft (`g-docs/nas/adr-002-draft-inbound-2026-08-10.md` — input, not signed; §2 adoption table superseded by his own confirmation, see `seam-note-2026-08-11-francesco-ack.md`); pin `nas_edition`; worked `rules_excluded`-with-reasons example accepted as demand 1, **delivered 2026-08-11** (three-class reason schema — see `seam-note-2026-08-11-fixes-landed.md`; document-only, no build); three-count of doc-lag class (ledgers 0013/0015/0016) is evidence for the ADR's citation discipline; drop-3 items for the ADR: `enforced_by: engine|discipline` manifest field (his §15 row 25, deliberately unapplied pending seam agreement), PILLAR-2 postcondition check (applies if we bind pillars), PILLAR-3 non-applicable (no `Final` phase in interactive — needs redefinition or omission)

**Depends on:** M1

---

### M3 — Cast & voice
**Status:** ⬜ Not started
**Version:** v0.4.0
**Goal:** Characters are distinct people the orchestrator can't accidentally spoil.
**Scope:**
- character-voice agent — dossier-only, structurally unable to read truth
- Cast tiers + voiceprints, planted noise, promotion path

**Depends on:** M2

---

### M4 — Worldbuild
**Status:** ⬜ Not started
**Version:** v0.5.0
**Goal:** Commission flow builds a world that holds.
**Scope:**
- Worldbuild rose — setting/cast/situation/plausibility (sequential OK)
- Commission interview + just-start path (generated-then-binding)
- Three openings of three different kinds; unchosen become board threads

**Depends on:** M3

---

### M5 — Living world
**Status:** ⬜ Not started
**Version:** v0.6.0
**Goal:** The world moves without the player.
**Scope:**
- World mode minimal
- World clock v1 — real-time compression, "what moved" digest
- Standing board + private board + choice architecture
- Dormant graph v1 — hand-authored nodes at worldbuild

**Depends on:** M4

---

### M6 — Endings, dossier, AAR
**Status:** ⬜ Not started
**Version:** v0.7.0
**Goal:** Careers break, continue, and can be written up.
**Scope:**
- Chapters/endings/warning beats — warning covenant enforced
- Tracker thresholds — move at AAR only
- Archivist + career dossier generation (protagonist gate)
- Training overlay — one switch, AAR-only difference

**Depends on:** M2, M3

---

### M7 — Validation & fallback
**Status:** ⬜ Not started
**Version:** v0.8.0
**Goal:** Prototype-done per BRIEF §6, honestly logged.
**Scope:**
- Two full careers played by the owner
- Chat fallback degraded mode (ship, don't gold-plate)
- design-log.md verdict on where it strained; then we talk

**Depends on:** M1–M6
**Gate:** cannot declare prototype-done until every BRIEF §6 definition item exists in a played career.

---

### M8 — NAS Seam
**Status:** ⬜ Not started
**Version:** v0.9.0
**Goal:** NAS runs beside Alter-G as an advisory service (language-server model, per Francesco's 2026-08-10 proposal): it reads a projection of Alter-G state and returns findings; Alter-G decides — including nothing. Acceptance criterion is the delete-NAS test: the engine runs identically without it.
**Scope:**
- Projection adapter (Alter-G-owned — our file shapes, our update cadence): maps state tree to NAS objects, updates only when we choose
- Scope manifest: three structural items accepted (SCENE-3 deltas-only — already ADR-001; GRAPH-4 view-query headers; MODAL-1 two-place modality with the invariant-6 constraint), remainder advisory with `rules_excluded` reasons
- Findings intake loop at the ledger agent's existing cadence — advisory, ignorable
- Sittings emit NAS-harvestable deltas — Alter-G as NAS's first external evidence source
- Joint engine test: one world, both tools

**Depends on:** M2 (op core proven) — may start any time after M2 at owner's discretion. Seam contract (joint ADR) signed in M2.
**Override:** BRIEF two-careers guard waived by owner, 2026-08-09
**Premortem:** NAS content moving (med, was high — v0.17 froze *addressing* (permanent §/rule IDs, citations can't rot) but content still revises by ledger evidence, per his own ADR-002 draft §5 and his 2026-08-11 confirmation; pin `nas_edition`, adopt only at import boundaries, never chase mid-milestone; his repo shows live edition drift, so re-verify edition per exchange) · fold before own core proven (retired — advisory-beside shape removes the fold; delete-NAS test enforces) · two-owner drift (med → low — written requirements dossier + rule-register citations, never paraphrases)

## Backlog
- Story packs — addon layer with export fair-play gate (BRIEF §9.1, post-prototype; depends on M2 ledger machinery)
- Localisation — one-time corpus translation, English canonical (BRIEF §9.2, post-prototype)
- Other tracks beyond stubs
- Narrated echo-back during beat generation (intake 2026-08-08)
- Narrator voice from writer refs — public knowledge only, never author's text, disclosed at interview; owner's ethics framing (intake 2026-08-08)
- Guided-mode setting (intake 2026-08-08)
- Media generation
- MCP content integrations
- Multiplayer
- UI beyond terminal/Cowork
- recovered/build-step-1 branch salvage review

## Version plan
v0.1.0 (M0 ✅ shipped) → v0.2.0 (M1) → v0.3.0 (M2) → v0.4.0 (M3) → v0.5.0 (M4) → v0.6.0 (M5) → v0.7.0 (M6) → v0.8.0 (M7, prototype-done) → v0.9.0 (M8, NAS seam)
