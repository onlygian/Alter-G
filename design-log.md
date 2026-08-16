# Design Log

<!-- The project's own iteration record (BRIEF §1) — findings, strain, ideas stated
     as mechanics. Append-only in spirit: entries are dated and never rewritten. -->

## 2026-08-07 — M0 one-shot build

**Quarantined spike output.** This branch (`m0-one-shot`) is a single-pass build of the
full plugin skeleton from BRIEF.md plus the alter-g skill sources. Nothing here has been
played; treat every file as a hypothesis until the truth/canon/ledger loop has run against
a real fixture (BRIEF §6 build step 2). Do not merge without review against the BRIEF
invariants.

**Built in this pass:**

- Plugin manifest — `.claude-plugin/plugin.json` (`alter-g` 0.0.1-spike, MIT).
- State templates, one per BRIEF §4.2 file — `templates/`: `cover.md` (identity, trackers,
  drive+flaw, moral ledger, blowback queue, patterns, assets, cadence log),
  `world/setting.md`, `world/board.md`, `world/private.md`, `world/dormant.md`,
  `world/cast/_dossier.md` (with voiceprint block), `ops/truth.md` (sealed; deception map
  with thread column, cast truth, clocks, fortune, failure states), `ops/canon.md`
  (append-only, corrections-only amendment path), `ops/transcript.md` (verbatim),
  `sessions/_sitting.md` (what-moved committed before beat one), `design-log.md`
  (five-line AAR entry shape).
- `README.md` — genre-neutral framing per BRIEF §1, install, commission and just-start
  paths, chat-fallback degraded mode, fiction guardrails summary.
- This seed entry.
- Orchestrator skill, agents, and hooks — built in parallel layers of the same spike; see
  their own entries or the branch diff.

**Reconciliation notes (BRIEF wins over skill sources, per BRIEF header):**

- Templates keep the espionage vocabulary of the reference files (tracks, tracker names,
  MICE) but are annotated as reference-pack material, since BRIEF §1/§9.1 makes the engine
  genre-neutral and espionage pack one.
- BRIEF §4.2 allows sealed truth emission in chat fallback; SKILL.md says "never emit the
  truth file of an unresolved op". Resolved in BRIEF's favour: sealed spoiler-block
  emission is the documented fallback (README), preferring carry-forward where possible.

**Next:** replay op 001's shape as the fixture for the truth/canon/ledger loop, then two
full careers played by the owner; findings land here.

## M0 audit verdicts — 7 Aug 2026 (post-build, same pass)

Two adversarial audits ran over the one-shot output. No repairs made — M0 timebox.

**Invariant audit — 1 BLOCKING:**
- Invariant 6 is not structural. `agents/character-voice.md` grants unrestricted `Read`; no PreToolUse hook or permission deny blocks `ops/*/truth.md`. "Physically unable" is currently prompt discipline — exactly what SKILL.md itself calls insufficient. The disciplined build (M1–M3) must enforce this at the tool layer (path-scoped deny or truth files outside the agent's reachable root).

**Invariant audit — warnings:** chat-fallback "rebuild consistently" path is weaker than BRIEF §4.2's sealed-emission; world-clock write-scope is also instruction-only; SessionStart prints cover.md wholesale incl. blowback disguise column (defeats "disguised" per §5.6); glossary export-control entries are the closest approach to invariant 13 — watch that file; Officer-proficiency "no options listed" contradicts beat definition (inherited from brief — needs an owner decision); espionage enumerations hardcoded in cover template (sanctioned pre-packs, but noted).

**Structural audit — 0 blocking:** plugin.json valid, hooks registered + bash -n clean, all 8 agents complete frontmatter, read-only contracts match grants, every SKILL.md state path has a template, all cross-references resolve. Warnings: stale `alter-g.skill` zip at root is a drift hazard; SKILL.md/world-clock claim the SessionStart hook may pre-run world-clock, but a bash hook cannot invoke a subagent — dead branch.

**Meta-finding:** the reconciled 956-line SKILL.md referenced in the 6 Aug session capture was not on main — the archive holds 356 lines. That version likely died with the deleted marketplace branch. This build re-derived the reconciliation from BRIEF + the 356-line source; the 11 conflict resolutions logged above are therefore fresh judgments, not a replay.

## M0 fix pass — 7 Aug 2026 (owner lifted the no-repairs timebox)

All audit findings addressed:
- **Invariant 6 (was BLOCKING):** character-voice rebuilt as a sealed text-only component — `disallowedTools` denies Read/Grep/Glob/Bash/PowerShell/Edit/Write/NotebookEdit/WebFetch/WebSearch/Agent/Skill (Claude Code forbids a literal zero-tool agent). Dossier content is pasted inline by the orchestrator; the agent cannot open a path. "Physically unable" is now architecture. SKILL.md delegation table + dispatch rules + dossier template updated to inline-content dispatch.
- Chat fallback: "rebuild consistently" path removed — sealed spoiler-block emission only, per BRIEF §4.2 (re-authoring a live mystery is improvisation).
- SessionStart hook: BLOWBACK QUEUE section withheld from the emitted context block (disguise column defeated §5.6's "disguised"); cover on disk unchanged. Filter smoke-tested.
- Glossary: diversion/freight-forwarder/EUC entries rewritten definitional — the export-evasion method chain broken.
- Officer proficiency: "no options listed" reconciled per brief-wins — beats keep their options (choice architecture per §5.1/§5.5); Trainee framing is what disappears. FLAGGED for owner review: this resolves a contradiction inside the brief itself.
- Dead premise: SKILL.md, world.md, world-clock.md now agree the hook only measures; the orchestrator dispatches world-clock. world-clock tools tightened (Glob dropped). Its world/-only write scope remains prompt discipline — invariant 6 names only the voicing component; tool-layer path scoping is a disciplined-build (M2+) item.
- Stale alter-g.skill zip removed from the spike branch (drift hazard; source of record stays on main).

## M0 fix pass 2 — 7 Aug 2026 (re-verification residuals)

Re-verify confirmed all six fixes; four residuals from that pass closed:
- character-voice: switched from pure denylist to allowlist `tools: Glob` (zero-tool agents are illegal; Glob returns names, never content) — closes the open-denylist gap (ToolSearch/SendMessage/future MCP tools now excluded structurally) and restores the required `tools:` frontmatter key. Denylist retained as belt. SKILL.md table + dossier template wording adjusted to "no content-reading tool".
- session-start.sh: CR stripped in the awk filter (CRLF fallback covers no longer over-withhold PATTERNS/ASSETS); truncation notice now measures the filtered stream, not raw file size. bash -n clean; CRLF case smoke-tested.

## M0 code-lead fix pass — 8 Aug 2026 (BLOCKING + minors closed)

Code-lead review (`code-lead-2026-08-08.md`) issued HOLD on one Major (shared root cause with
Minor 1) plus six further minors. All closed in this pass:

- **Major + Minor 1 — hook lifecycle + false-positive repair (root cause: wrong event, wrong
  signal).** `hooks/hooks.json:15` rebound `Stop` → `SessionEnd` — `Stop` fires once per
  assistant turn, so the repair was misfiring mid-sitting; `SessionEnd` fires once per session,
  matching the hook's own stated job. Independently, `hooks/stop.sh`'s "newest state" scan
  re-gated from *any* `alter-g/**.md` mtime to only `ops/*/transcript.md` and `ops/*/canon.md` —
  positive evidence that play happened, not evidence that a career was merely commissioned.
  cover.md, world/*, and a freshly written truth.md with no transcript/canon growth no longer
  trigger a stub. This closes both the mid-sitting misfire (Major, now moot under SessionEnd) and
  the commission-without-play false positive (Minor 1) with one change. All existing contracts
  preserved: exit 0 on every path, no jq/Claude-runtime dependency, `10#$base` octal guard,
  refuse-to-overwrite on numbering collision, CRLF-safe. `bash -n hooks/stop.sh` clean.
  Empirically re-verified in an isolated scratch workspace (repo untouched), three cases:
  (a) mid-sitting turn, canon/transcript freshly grown, existing recent log → **zero stubs**;
  (b) genuinely unlogged sitting, transcript/canon grown, previous log 3 days stale → **exactly
  one stub** (`002.md`, correctly dated and worded); (c) commission-without-play — cover.md,
  world/*, and ops/001/truth.md written, no transcript/canon growth, no log → **zero stubs**.
  BRIEF §4.1's hook row updated `Stop:` → `SessionEnd:` (behaviour description unchanged) so the
  brief and the hook manifest agree — owner-approved wording fix, §3 invariants untouched.
- **Minor 2 — `agents/character-voice.md:6`:** removed the `disallowedTools` line (not a real
  agent-frontmatter key; the prior fix pass's own note flagged it as "belt", not a second
  enforcement layer). `tools: Glob` on line 5 is unchanged and remains the sole, sufficient
  invariant-6 enforcement.
- **Minor 3 (README) + Minor 4 (version) — marketplace + version drift:** added
  `.claude-plugin/marketplace.json` (name `alter-g`, one plugin entry, version `0.1.0`); bumped
  `.claude-plugin/plugin.json` version `0.0.1-spike` → `0.1.0` (G-RULES §D `MAJOR.MINOR.PATCH`
  format; the two files now agree). `README.md`'s install section now reads
  `/plugin marketplace add <path-to-repo>` then `/plugin install alter-g@alter-g`, with the
  existing directory-based dev path kept below it; the `## Status` version label updated to
  `0.1.0` to match. Both JSON files re-validated (`python -m json.tool`-equivalent load) and
  version equality asserted programmatically — match confirmed.
- **Minor 5 — `agents/archivist.md:20-21`:** reworded away from "the one component allowed to
  read truth files" (false exclusivity — `ledger` and `worldbuild-plausibility` also read truth
  legitimately) to "reads sealed truth files against play history when assembling the dossier".
- **Minor 6 — `SESSION-CAPTURE.md:14`** (that file held personal material and is not published in this repository)**:** SESSION-CAPTURE is a frozen historical record, so the
  stale `alter-g.skill` reference was not rewritten — a single bracketed dated note was appended
  at that line pointing to its supersession by `skills/alter-g/` in M0, with the original
  preserved in git history.

Minor 7 (installed stack profile's `SKILL.md` contract not fitting this product) is a rules-
profile scoping question, not a build defect, and stays open for an owner ADR — out of scope for
this pass.

## M0 first playtest — 8 Aug 2026 (owner sitting, Tier-3 round 1: 11 findings)

First real sitting via `claude --plugin-dir` from a clean playtest folder. World commissioned,
several beats played, character dialogue exercised. The core loop ran end to end — truth written
before play, ledger checks firing, voice agent dispatched — but the player-facing surface leaks
machinery badly. Findings, triaged:

**Class A — machinery leaks into the fiction (systemic; findings 1, 2, 7, 9).** The orchestrator
narrates its own operations between beats: worldbuild phase verbosity and loading talk (1);
internal state prose shown to player — "none contradicted anywhere on disk, so fix in Ren's
favor, write binding" (2); status narration naming components and leaking a truth signal —
"ledger checking beat… timing of Vouch's restructure is load-bearing" (7); and worst, live
truth-file state narrated — "Truth silent on what the book is owed; fixing it now, in Ren's
favor, binding," which tells the player which facts were pre-committed and grades their question
(9). Root cause: SKILL.md has no hard rule that player-facing output is fiction only — the
orchestrator's working commentary ships in the same channel as the novel. Fix direction: a
player-surface discipline section — all machinery narration silent or redirected to state files;
truth/canon/ledger state never characterised to the player, not even obliquely.

**Class B — prose register (systemic; findings 3, 4).** Every beat ends with a "You could…
You could… Or something else" option coda — guided mode as hardcoded default (3); should be a
commission-time setting, default off for experienced players. Prose needs to read as pages of a
novel — continuous, no mechanical segmentation (4). Related feature captured for intake:
narrated echo-back (player's action reflected back in the world's prose while the next beat
generates) and an optional narrator-voice built from writer references — public knowledge only,
never referencing or reading the author's text, method disclosed at interview.

**Class C — vocabulary namespace collision (finding 8).** "Ledger", "book", "canon", "beat" are
simultaneously machinery terms and in-world terms in this campaign; after status leaks (7) the
player can no longer tell character idiom from system reference. Fix direction: machinery
vocabulary banned from the player surface entirely (subsumes part of Class A), and worldbuild
plausibility check should flag campaign nouns that collide with engine nouns.

**Class D — character-knowledge access (finding 10).** Opening brief too thin: the character
knows their own life, the player doesn't. Needs a richer commission-time brief plus an in-play
recall path ("what do I know about X") that serves only what the character legitimately knows —
dossier-side, never truth-side.

**Class E — performance/model matrix (findings 5, 6).** Beat latency noticeable; acceptable if
prose quality rises. Open research: which model tier per role (orchestrator vs voice vs ledger
vs worldbuild), whether the recommendation should be surfaced to the user at commission, and
whether it can be dynamic. Currently only ledger pins `model: haiku`.

Verdict on the sitting: machinery held (no crashes, state files correct); the *book* failed.
Every class above is a player-surface or authoring problem, not a state-integrity problem —
consistent with the M0 audits having verified structure, not voice. Fix wave next session;
re-review and a clean Tier-3 round required before the sentinel/merge.

**Addendum (finding 11, same round).** Class D extends beyond knowledge to *possessions*:
inventory, properties, assets, standing resources. The character owns things the player cannot
see or query. Same fix surface as finding 10 — character-sheet-side state with an in-play access
path, dossier/cover-side only, never truth-side.

## Model-tier research (plan task 5) — 9 Aug 2026 (Class E, findings 5, 6)

Research pass, no agent frontmatter changed. Full working notes in
`g-docs/agent-output/wave-1/model-tier-research.md`. Read all 9 agent files under `agents/`
before writing this table — `ledger` is currently the only agent pinned off `inherit`
(`model: haiku`); every other agent inherits whatever model the session runs.

**(a) Per-role tier recommendation:**

| Role | Recommended tier | Rationale |
|---|---|---|
| Orchestrator (main session) | Session default (Sonnet 5) | Holds continuity, dispatch judgment, and invariant enforcement across the whole sitting — every turn passes through it. Not a downgrade candidate; no evidence latency comes from here rather than from what it dispatches. |
| character-voice | Session default or higher — never downgrade | Voice quality *is* the product findings 3/4/8 are about. This is the one role where a cheaper tier is directly visible to the player as flattened dialogue. |
| ledger | Haiku 4.5 (already pinned — confirmed correct) | Four fixed mechanical checks against `canon.md`/`truth.md` — classification and diffing, not generation. The existing pin is the right call; this research affirms it rather than changing it. |
| worldbuild-setting | Sonnet 5 | Generative and load-bearing: writes the world's internal law (invariant 9) that every later file and beat must obey. Commission-time only (once per career) — latency here is amortized, not a per-beat cost, so there is little reason to cheapen it. |
| worldbuild-cast | Sonnet 5 | Dossiers are character-voice's *only* input for the rest of the career; a cheap pass here degrades every future beat's voice quality indirectly, not just the commission step. |
| worldbuild-situation | Sonnet 5 | Writes the sealed `ops/NNN/truth.md` — invariant 1, one-shot, must be internally consistent (deception map, clocks, fortune). Wrong place to cut generation quality. |
| worldbuild-plausibility | Session default or higher | Reasoning-heavy cross-file contradiction detection — the class of check that would catch the M0 clock-phase-error class before it reaches a sitting. Keep at or above session default. |
| world-clock | Haiku 4.5 (candidate — validate) | Closer to `ledger`'s profile than to prose generation: elapsed-time arithmetic through a fixed compression ratio, then templated thread advancement against `board.md`/`private.md`/`dormant.md`. Runs once per session, not per beat, so the latency win is small in absolute terms but the task shape fits cheap-tier well. |
| archivist | Session default (keep) | "Reports, never editorialises" sounds mechanical, but the dossier is the career's capping artifact and is read as prose — risk of flattening the payoff outweighs the latency win, and it dispatches once per career (end-gated), not per beat, so it isn't where sitting latency comes from. |

**(b) Latency mitigation, independent of tier:**

- The worldbuild rose is commission-time, not play-time — it never sits on the per-beat
  critical path findings 5/6 are about. Its own internal parallelism: `worldbuild-setting`
  and `worldbuild-cast` both consume only the commission summary and can dispatch in
  parallel; `worldbuild-situation` is sequential-after (needs the cast builder's CAST TRUTH
  block); `worldbuild-plausibility` is sequential-last by design (reads all three finished
  files, per its own agent file). No reordering available there beyond the
  setting‖cast parallel pair already implied by their frontmatter ("before or in parallel").
- `ledger` is already selective — dispatched only on fact-bearing beats, not every beat
  (per its description) — this is the right discipline already in place, not a gap.
- `world-clock` runs once per session before the first beat, not per beat — low frequency
  already; the only overlap opportunity is dispatching it as the very first orchestrator
  action so its write finishes while the player is still reading the session-start context
  block, rather than gating the first beat behind a strictly sequential clock-then-beat
  order.
- Per-beat hot path is really just two dispatches: `character-voice` and `ledger`. Where a
  beat involves more than one character speaking, the independent per-character
  `character-voice` dispatches can run in parallel rather than sequentially — this is a
  beat-pipeline overlap opportunity findings 5/6 didn't name explicitly but the dispatch
  model already supports (each call only needs its own dossier + the immediate exchange).
- Net read: the tier matrix (a) is the bigger lever than pipeline overlap — the hot path is
  short (two role types), and one of the two (`ledger`) is already cheap. `world-clock`
  is the only new downgrade candidate this pass surfaces.

**(c) Status.** These are recommendations only — no `model:` frontmatter line was changed in
this pass (scope was research + this log entry). Validate the `world-clock` downgrade
candidate in the next Tier-3 playtest round before pinning it; watch specifically for any
drop in thread-advance prose quality, since `world-clock` still writes player-visible "what
moved" digest text, not pure data.

## Owner rulings E–H — 10 Aug 2026 (decision queue after round-2 triage)

Round-2 evidence: `g-docs/playtest/round-2-transcript-audit.md` + `round-2-state-audit.md`
(12 unique findings, T1–T6 / S1–S7, T4≡S3). Rulings A–D (two-sided ledger, fix→sweep→
playtest→NAS sequence, NAS gates, merge-then-port) are recorded in the 2026-08-09/10
handoff. This entry records the design rulings that bind the engine corpus.

**Ruling E — out-of-fiction channel (closes T6, T3, recap depth, audit answers).**
One register: italic editorial aside, never a scene heading, never bold-labelled readouts —
anything not in that register is fiction. Terse by default, ~3-sentence cap, more only on
explicit player request (owner: out-of-fiction interjections were "95% of the time too
verbose"). Spoiler-safe by construction: recaps and audit answers draw only from canon the
character holds — never truth.md, never other-POV canon. Recap depth = character memory at
briefing length; deeper on request, still character-bounded. T6 itself (the sitting-004
"Out of fiction, answering…" scene-headed block) was unresolvable as evidence — the owner
couldn't confirm what rendered — but rule 1 makes the ambiguity impossible to recur: a
scene-headed out-of-fiction block is now a per-se violation regardless of intent.

**Ruling F — safeguard-termination protocol for character-voice (closes T2, invariant 6).**
Step 0, prevention: every character-voice dispatch carries a standing fiction frame — an
honest, trustworthy disclaimer stating explicitly what the agent is writing (adult
interactive fiction, cyberpunk noir, player-authored premise; scenes may involve violence,
gunfights, field surgery, drugs, alcohol, sex work — at published-thriller register), and
stating its own limits in the same breath (invariant 13: thriller-level only, no real-world
operational instructionals, no real living people; fade or cut within the fiction beyond
that register). Honest in both directions by design — it never misrepresents the task to
pass a safeguard, and the agent can rely on it. Then the escalation ladder on termination:
(1) redispatch fresh with the fiction-frame line, beat unchanged; (2) rearticulate — the
orchestrator rewrites the dispatch prompt from a different angle (presentation moves,
events don't; same canon facts; still bounded to dossier + immediate exchange) and
redispatches a fresh agent; (3) diegetic cut with a remediation narrative: the cut is
authored in the fiction's own grammar (smash cut, time skip, aftermath opening), the
player's chosen approach still resolves and its consequences land, every fact the player
was owed surfaces in the aftermath, scheduled warning beats and thread advancements
re-deliver, canon records the elided beat, and no fourth wall is broken ("content could
not be generated" never appears — if the player asks, the out-of-fiction channel answers
honestly per Ruling E). Orchestrator-authored dialogue: never, on any path — the
orchestrator holds truth.md; it authoring a voice collapses the fairness architecture.
M1 carries the structural half: tool-layer path scoping so voice agents physically cannot
read truth.md (acceptance criterion).

**Ruling G — who commits canon (closes S1's ownership question).** The engine commits,
automatically, at sitting close — one commit per sitting after the verifier passes, plus a
truth-seal commit at op creation. The player is never asked to run git. Amended by owner:
git is optional — "not everybody will repo it." Git is the audit trail when present, never
a dependency; the verifier is the portable enforcement floor. Full shape in ADR-001
(`g-docs/decisions/001-m1-derived-state-spine.md`).

**Ruling H — live campaign continuity.** Op 001 continues dirty: the running campaign
(Ren Okafor, Vesper City) plays round 3 on the fixed engine mid-op, seam accepted. Owner's
words: "I'm having fun with that story" — which is itself the finding. Campaign retention
survived two unclean Tier-3 rounds and a fix wave; the mid-career upgrade seam is exactly
what real players will hit, so round 3 dogfoods it deliberately.

## Owner rulings A–D — 9–10 Aug 2026 (promoted from the retired handoff)

The E–H entry above pointed at the 2026-08-09/10 `ROADMAP.md` handoff for rulings A–D; that
handoff block was rewritten by the rev-3 roadmap restructure (its old text survives at
commit `c276b5d`), so the rulings are promoted here verbatim — the design log, not a
transient handoff, is their durable record.

**Ruling A — two-sided ledger.** Never advertise / confirm when asked; discoverability is
the difficulty knob, and the prototype ships hard.

**Ruling B — sequence.** fix → sweep → playtest → NAS.

**Ruling C — NAS scope.** NAS full, with nas-core vs alter-g-bespoke gates. *(Posture
updated 2026-08-10 by the accepted seam proposal — NAS beside as advisory service, three
structural items, remainder advisory via scope manifest; see `g-docs/nas/seam-proposal-2026-08-10.md`
and `seam-response-2026-08-10.md`. The nas-core vs alter-g-bespoke gate table survives in
ADR-001.)*

**Ruling D — merge-then-port.** The M0 one-shot build merges to main as the v0.1.0
baseline; M1 ports the skill onto the ADR-001 spine from that merged trunk, not from a
BRIEF-only restart.

---

## 2026-08-14 — ledger model tier: Haiku → Sonnet (supersedes the 2026-08-11 table row)

The model-tier table above pins `ledger` at Haiku 4.5, "confirmed correct," on the grounds
that it runs *four fixed mechanical checks* — classification and diffing, not generation.
That reasoning was sound when it was written and is now out of date: the ledger has a fifth
check, and the fifth is judgment.

**What changed.** Check 5 (discretion flags, from finding 11) asks whether a detail the beat
leaves open could be *answered right now* from `truth.md`, `canon.md`, and the world files in
hand — without inventing anything load-bearing. Not-answerable flags HOLD the beat, because
answering one would be invariant 1's forbidden improvisation arriving a beat early;
answerable flags ship, because invariant 3 already covers writing the answer to canon when
the player reaches for it.

**Why the tier moves.** The check's whole value is catching what the author did not foresee,
so it cannot be narrowed into a whitelist of question types — recall matters more than
precision, and unbounded judgment is exactly what the cheap tier is worst at. Tightening the
prose was tried first and rejected on those grounds: a quoted-trigger requirement and a
two-flag cap both buy precision by discarding the unforeseen question. What survived is
calibration that does not bound the space (a worked flag/non-flag pair, noise-only
exclusions) plus the tier bump.

**Cost, accepted by the owner.** The ledger fires on every fact-bearing beat — the hottest
path in the engine — so this is a real per-beat latency charge, taken deliberately: "it needs
to be as reliable as possible from the get go," and "a little wait gives quality."

**Still unproven.** No playtest round has run against the reframed check. Round 3 is where
recall gets measured — does it reproduce finding 11 and surface gaps the round-2 audit
missed, without flooding clean beats. Revisit this row after round 3, not before.
