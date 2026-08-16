# Round-2 State/Persistence Audit — Alter-G Playtest

> Publication note: absolute local paths in this document, including inside the quoted
> shell output below, were replaced with `<playtest-workspace>` and `<repo>` before this
> repository was made public. Nothing else in the evidence was altered.

**Scope:** persistence and record integrity only (STATE half of the lost 17-finding list). A separate audit covers played behaviour / voice-firewall discipline; not duplicated here.

**Workspace under audit:** `<playtest-workspace>\alter-g\`
**Engine under test:** `<repo>\.worktrees\m0-one-shot\skills\alter-g\` (SKILL.md + references)
**Authority:** `<repo>\BRIEF.md` §3 (invariants), §4.2 (data model)

## Summary counts

| | Critical | Major | Minor/cosmetic | Total |
|---|---|---|---|---|
| CONFIRMED | 1 | 2 | 2 | 5 |
| SUSPECTED | 0 | 0 | 2 | 2 |
| **Total** | **1** | **2** | **4** | **7** |

**RECOVERED findings (persistence-related, already written in design-log.md / HANDOFF-playtest-0.0.md):** none. Both documents are thorough on narrative-mechanic findings (fix-in-favour, safeguard-terminated dispatch, price lists, sincere-carrier deception) but are **silent on persistence/record-integrity** — neither the missing git history nor the dossier/canon crew-count contradiction (S2 below) is mentioned anywhere in either document, despite the latter being caught and fixed in-session. All findings below are re-derived.

---

## RECOVERED findings

None in scope. See note above.

---

## RE-DERIVED findings

### S1 — Zero git commits: "append-only canon" and "truth fixed pre-play" are unenforced and unverifiable

**Severity:** Critical
**Status:** CONFIRMED

**Evidence:**
```
$ git -C <playtest-workspace> log --oneline
fatal: your current branch 'master' does not have any commits yet

$ git -C <playtest-workspace> status --short
?? HANDOFF-playtest-0.0.md
?? alter-g/
```
A `.git` directory exists (initialized 2026-08-08 00:51, per `.git/HEAD` and `.git/config` mtimes) but **has never received a single commit**. Every file in the workspace — `cover.md`, all of `ops/001/`, all of `world/`, all four `sessions/*.md` — is untracked.

**Rule broken:** G-Heroes `CLAUDE.md` stack table: "Persistence \| Git + append-only canon files." BRIEF.md §3 invariant 5: "Facts bind the narrator. Canon is append-only." BRIEF.md §4: "state... lives as readable files in the workspace... G-Forge logic applies to state" — the design's only enforcement mechanism for append-only-ness and truth-file immutability is version control, and it was never used.

**Consequence, not hypothetical:** I attempted to verify whether `ops/001/truth.md` — sealed and "fixed pre-play" per SKILL.md:417 — had been edited after play began. Its sections read `Packet contents — fixed in play, sitting 002, beat 4 (BINDING)` and `The stamp — fixed in play, sitting 002, beat 6 (BINDING)` (truth.md:59, 76), which on first read looks like the sealed file was live-edited mid-sitting. The **only** evidence I could use to check this was OS-level file mtimes, since there is no commit history:

```
truth.md        mtime → Sun Aug 9 02:22:40 2026   (before sitting 002 opened at 09:15)
sessions/002.md mtime → Sun Aug 9 10:06:10 2026   (sitting 002's close)
```
`truth.md` was last saved **before** sitting 002 began and was never re-saved afterward — consistent with the "fixed in play, beat 4/6" labels being cross-reference annotations (which beat *revealed* the pre-written content) rather than evidence of retroactive editing. In this instance the file's integrity holds up. **But this is incidental, not guaranteed**: mtimes are not tamper-evident, are destroyed by any copy/backup/checkout, and are not part of the engine's design. The only reason this could be checked at all was that the filesystem happened not to have been touched since. Had `git commit` been run after each file write (which the architecture assumes), this would have been a five-second, unambiguous check instead of a forensic one.

**Fix direction:** commit after every sitting close (minimum), or after every beat (better) — this is what "Persistence: Git" in the architecture table is supposed to mean, and currently doesn't.

---

### S2 — Cross-file contradiction (dossier vs. canon) persisted undetected across two full sittings

**Severity:** Major
**Status:** CONFIRMED

**Evidence:**
```
transcript.md:872 — *Ledger check run before ship: CLEAR. Crew composition
  reconciled — canon said "five" twice, the dossier said four-hand; fixed at
  five with named hands, in the player's favour, binding.*

world/cast/bex-torres.md:9 — **Crew composition** (reconciled and fixed
  binding, sitting 004 — canon established five hands twice; this is that five):
```
`world/board.md` ("the yard between jobs," line 46: "Crew idle thirteen days, **still five hands.**") and `ops/001/canon.md` both said five throughout sittings 001–002, while `world/cast/bex-torres.md` (authored at commission) said the crew was four-handed. This divergence existed from commission through the end of sitting 002 — at least one full operations sitting — before it was caught, and it was caught only because a ledger check happened to run on the beat where the roster came up again.

**Rule broken:** BRIEF §3 invariant 5 ("contradictions are bugs... correct openly") — which *did* fire correctly once triggered — but the fact that a real contradiction sat live in the state tree for two sittings shows there is **no post-sitting consistency check** sweeping dossiers against canon; catching it was contingent on the ledger being invoked on exactly the right beat (see S3).

**Fix direction:** a lightweight cross-file check (dossier facts vs. canon) at sitting close, not only a ledger check gated to individual fact-bearing beats.

---

### S3 — Ledger-check application is inconsistent across sittings, and the record can't show which

**Severity:** Major
**Status:** CONFIRMED

**Evidence:** `ops/001/canon.md`, sitting 002 (lines 90–175) carries exactly **one** annotated ledger check across nine beats:
```
canon.md:133 — *(Ledger check run before ship: CLEAR — no leak, thread left open.)*
```
Beats 4, 6, 7, and 8 of the same sitting are all fact-bearing — the write-off/movement dates (beat 4), the itemised nine-thousand expense line and stamp mechanics (beat 6), the seal rule and the VCPD disavowal trigger (beat 7), the broken-case payment terms (beat 8) — and none carry a ledger annotation. `transcript.md`'s ledger-check grep confirms the same: one hit for the whole of sitting 002 (line 656), then a run of six for sitting 004 (lines 872, 936, 965, 996, 1017 + one more), where nearly every beat is annotated.

**Rule broken:** SKILL.md:230–234 — "If the beat is fact-bearing... run the ledger check before shipping it" — states a per-beat rule, not a per-sitting one. `design-log.md`'s own sitting-002 entry describes this as intentional ("ledger ran once on the highest-risk beat... exactly the check that matters"), which reads as a positive framing of what is, on the beat-level rule as written, under-application.

**Consequence:** S2's four/five contradiction sat in a stretch of exactly this kind (sittings 001–002, low ledger coverage) and was only caught once sitting 004 raised ledger coverage back up. The inconsistency in *logging* also means the record itself can't be trusted to show whether an unlogged beat had no check, or had one that simply wasn't annotated — self-report reliability is compromised either way.

**Fix direction:** log a ledger-check line (even a terse CLEAR) on every fact-bearing beat, not only ones that found something, or beats judged "highest-risk" — the SKILL.md rule doesn't grant that discretion.

---

### S4 — Dossier "History with the protagonist" upkeep is inconsistent

**Severity:** Minor
**Status:** CONFIRMED

**Evidence:** `world/cast/imogen-reyes-okada.md:26` — `## History with the protagonist` — the section header exists with **no content beneath it**, at end of file. Imogen carried the entire sitting-002 briefing (nine beats, ~40 minutes in-fiction) plus two further message exchanges in sitting 004, more direct interaction than any character except Grigor and Deacon. By contrast:
- `world/cast/grigor-vasiliev.md:26–28` — populated, two paragraphs.
- `world/cast/deacon.md:38–45` — populated, several paragraphs, updated same sitting he first appeared.

Ada, Moth, and Dez Marlowe also have empty History sections, but none of them have been met in scene yet, so that's expected. Imogen's emptiness is the outlier.

**Rule broken:** no single explicit rule mandates this field, but BRIEF §5.2's voiceprint discipline ("Character continuity is a data problem, not a talent problem") implies dossiers are meant to stay current with play; the visible pattern (Grigor and Deacon updated, Imogen not) shows this maintenance step is applied by discretion rather than by rule, which is exactly the kind of gap that produced S2 in a different file.

**Fix direction:** make "update History with the protagonist" an explicit close-of-sitting step for every recurring/protagonist-tier character who appeared, not an ad hoc one.

---

### S5 — canon.md / transcript.md beat-numbering discontinuity in sitting 004

**Severity:** Minor
**Status:** CONFIRMED

**Evidence:**
```
canon.md:178 — ## Sitting 004 — the tram deck, 09:56. Same morning.
canon.md:183 — **Beat 2** — Ren asks (out of fiction) what the Ferrymen actually are...
```
No "Beat 1" heading appears anywhere in sitting 004's canon.md section — it starts at Beat 2. `transcript.md:859`, however, does record a Beat 1 for the same sitting: `**NARRATOR — BEAT 1, the tram deck, 09:53:**`. The two files, which are both supposed to be beat-indexed records of the same sitting, don't share a numbering scheme.

**Rule broken:** no explicit numbering rule exists in BRIEF/SKILL, but this is exactly the "ordering/numbering discontinuity" class the audit brief asked to check for, and it will make later cross-referencing between canon.md and transcript.md error-prone as the career grows.

**Fix direction:** either give canon.md's Beat 1 an entry (even a one-line stub, "recap, no new facts") or document explicitly that canon.md only numbers beats that establish new facts.

---

### S6 — Session-log header schema drifts across the four logs; "duration" field is never resolved

**Severity:** Minor
**Status:** SUSPECTED

**Evidence:**
```
sessions/001.md:5 — **duration:** in progress      (never updated, despite a Close section following)
sessions/002.md:5 — **duration:** in progress      (same)
sessions/004.md:1–7 — no "duration" field at all
```
Sessions 001 and 002 both close with a "Close" section describing what happened, but the header's `duration: in progress` field is never resolved to an actual value. Session 004 drops the field entirely rather than fixing it.

**Rule broken:** none explicit — BRIEF §4.2 only specifies `sessions/NNN.md` as "per-sitting log," not a schema. Marked SUSPECTED because this may be an intentional simplification (session 004's author may have decided the field wasn't worth tracking) rather than an oversight, and the severity is genuinely marginal either way.

**Fix direction:** either drop the `duration` field consistently or populate it at close; the inconsistency itself is what a future audit trips over.

---

### S7 — design-log.md is appended at sitting-close, not at AAR as the written rule specifies

**Severity:** Minor
**Status:** SUSPECTED

**Evidence:** `references/operations.md:271–274` — "After every AAR, append five lines to `alter-g/design-log.md`." Op 001 has not resolved (`sessions/002.md:43`: "op 001 live and unresolved... No warning beat pending, no chapter break pending"; `sessions/004.md` likewise closes with the op still open) — meaning **no AAR has occurred yet in this career**. Yet `design-log.md` already carries two full entries, "Sitting 001" and "Sitting 002," each written immediately after the corresponding sitting closed.

**Rule broken:** the literal trigger condition in the reference file ("after every AAR") vs. observed practice ("after every sitting"). Marked SUSPECTED rather than CONFIRMED-as-a-bug because writing findings down promptly, before context is lost, is plausibly the more useful behaviour — but it is a documented deviation from the written trigger, and the owner should decide whether to fix the rule text (trigger = sitting close) or the practice (trigger = AAR only).

**Fix direction:** update `references/operations.md`'s design-log trigger language to match actual (and arguably better) practice, or hold entries until AAR if the AAR-gating is intentional.

---

## What I could not check

- **Full transcript.md fidelity.** The 1,247-line transcript was spot-checked for ledger-check annotations and the crew-count contradiction only, per the audit's own scope boundary (a separate agent covers played-behaviour fidelity). A line-by-line canon-vs-transcript diff was not performed.
- **Tamper detection beyond mtimes.** No shadow-copy/VSS or backup history was consulted; OS mtimes were the only available signal given the absence of git history (see S1) and are not proof against a determined edit.
- **Hook installation/activity in the playtest workspace itself.** `sessions/003.md` shows the Stop hook auto-repair fired correctly ("Alter-G stop hook — no session log was found for this sitting"), confirming at least one hook was active and worked as designed — but I did not locate or inspect a `.claude/hooks` or settings tree inside `<playtest-workspace>\` to confirm which hooks were wired up versus assumed.
- **`world/setting.md`'s and `world/dormant.md`'s append discipline in full.** Both files mix static "fixed truth" with live "state" fields by design (per their own header comments), and I did not attempt to prove every state-field update was justified — only spot-checked for contradictions against canon.md, none found beyond S2.
