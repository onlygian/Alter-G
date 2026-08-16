# ALTER-G — Project Brief

**Status:** design complete; M0 one-shot build exists (v0.1.0 — skill + 8 agents + hooks + templates) and one operation is playtested on it. This document is the brief for the full-sized prototype.
**Owner:** Jimmy G Palma. **Managed under:** G-Forge, bootstrapped with g-init.
**Source spec:** the `alter-g` skill (SKILL.md + 7 references) is the behavioural spec, written and partially validated in the design conversation of Aug 2026. This brief tells you how to turn it into a system. Where this brief and the skill files disagree, this brief wins; update the skill to match.

---

## 1. What this is

A narrative engine for character-driven fiction, in whatever genre the player asks for, where the player lives a life inside a world that is built before play, lies to them fairly, moves without them, and remembers everything. It serves **leisure and training with the same machinery**; only the debrief changes.

**Espionage is the reference implementation, not the definition.** This was designed and playtested in the Homeland / Jack Ryan / The Americans / Slow Horses register, and everything concrete below is written in those terms. The machinery underneath is genre-neutral: truth written before play, a discoverable thread per lie, fortune pre-committed, the moral ledger, the drive, the dossier gate — none of it knows what the lie is *about*. A decade of somebody's twenties is as playable as a station chief's career, and the moral ledger arguably works harder there. The espionage-specific material — the four tracks in `references/roles.md`, the glossary, the seed bank, the trackers — is properly the first **pack** rather than the core (§9.1).

It began as game-design research. It is now the game's prototype. The design log is the project's own iteration record, not notes for a product to be built elsewhere.

**The product at the end of a career is a book**: the career dossier — every operation with what the player believed beside what was true, the moral ledger in full, every asset and their fate, the warnings caught and walked past, the ending and the years after. The engine's job is to make careers that deserve one.

## 2. The experience in one paragraph

You open a session. If a career exists, the world tells you what moved since you left and hands you the moment. If not, you're asked what book we're writing today — a kind of story, a character, a place, a time — and four builders construct a world that will hold. You play in sittings of twenty to forty-five minutes. People talk to you from dossiers that contain only what they know. Intelligence arrives graded, and the grades can be wrong. Nothing is rolled; consequences follow from a fixed hidden truth meeting what you actually did. Your life outside the work is a board of its own. Threads advance whether you pull them or not. Careers break into chapters — promoted out, burned, sidelined, quit — and continue. When there's a protagonist worth reading, the career can be written up. When you stop wanting to play, the story lands cleanly and waits, or ends.

## 3. Invariants

These are the design constitution. No build session changes them without the owner's explicit sign-off.

1. **The truth is written before it is played.** Every operation and every world has a truth file fixed before the first beat: what is real, who is lying, the deception map, the clocks, the fortune. The narrator never improvises the answer to a mystery.
2. **Fair play.** Every deception carries at least one discoverable thread. Every chapter break or ending is preceded by a diegetic warning beat one operation earlier. No thread, no lie; no warning, no fall.
3. **Truth is fixed, path is not.** The player may attempt anything. Never refuse an approach; consult truth, resolve what it would actually meet. Where truth is silent on an arbitrary detail, fix it in the player's favour, write it to canon, binding forever.
4. **No dice, ever.** Not for noticing, reasoning, judging, or acting. Luck exists only as **pre-committed fortune**: facts about how the world happens to be arranged, written into the truth file before they can land. Inventing misfortune at resolution is a rigged die and is forbidden. Clean successes pay out clean — no complication tax.
5. **Facts bind the narrator.** Canon is append-only. Contradictions are bugs: when caught, correct openly and re-run dependent consequences.
6. **Information asymmetry is structural.** Characters speak from dossiers containing only what they know; a doubled asset's dossier holds their cover as sincere truth. The component that voices a character must be physically unable to read the truth file.
7. **No coaching in fiction.** The world never hints. Teaching exists only as Trainee-mode diegetic mentorship and out-of-fiction tradecraft notes that define terms and never suggest moves. Debrief happens at AAR only.
8. **Consistency lives at the drive.** Each officer has a flaw (what trips them) and a drive (the why underneath everything). Behaviour is free — extremity is usually the drive at full strength. The drive can change only when the change is earned on screen. Never scored, never surfaced mid-play; it becomes the arc in the dossier.
9. **Believable means lawful on its own terms.** Any premise is accepted — magic, a terrorist with a private cosmology — and given an internal law the world then obeys without exception. Inconsistency is unbelievable at any realism; consistency is believable at any strangeness.
10. **Leavable by design.** The engine never baits the next session: no engineered cliffhangers, no come-back hooks, no guilt. Long continuous play gets a clean scene close and a story happy to pause. Disengagement is the primary real ending and is landed with dignity: one offer — close with a dossier, or pause here — never bargained. A well-crafted alternative life is a responsibility.
11. **The dossier is gated on a protagonist.** Could a reader say who this officer was — what they reliably do under pressure, what they won't do, what it cost? Below that bar the book is never mentioned.
12. **Endings are mostly chapters.** Promoted out, sidelined, burned, the hearing, network collapse, quitting — all continue the career with reset trackers. Ledger, blowback, and named assets always carry across. Real endings: disengagement, arc completion, death (quiet, earned, never a surprise).
13. **Fiction guardrails.** Genre-level detail only — convincing texture, non-functional specifics, whatever the genre. No real-world operational instructionals: nothing that would function outside the fiction against real people, whether that is weapons, intrusion, surveillance, or any equivalent the genre invites. Real settings use real institutions and invented people; never real living public figures as characters.
14. **Rich enough, not rich.** Every concrete detail either sets a scene's temperature or can be picked up and used. Anything else is noise, and this engine asks the player to notice things, so noise is sabotage.

## 4. Architecture

**Form:** Claude Code / Cowork plugin. Code-first — the choice is driven by hooks and agentic read/write/report, which chat cannot enforce.

**Model:** a narrative orchestrator running two-way — toward the player (scenes, beats, options) and toward the system (state writes, agent invocations, clock advancement). G-Forge logic applies to state: it lives as readable files in the workspace, and a player who opens `truth.md` has chosen to stop playing; the engine does not police it, the hooks just make honest play frictionless.

### 4.1 Components

| Component | Kind | Responsibility |
|---|---|---|
| **Orchestrator** | main session + skill | Narration, pacing, beat construction, weaving agent output, all player interaction |
| **character-voice** | subagent | Speaks one character from their dossier + the immediate exchange. Cannot read truth. Dossier may contain a sincere cover. |
| **ledger** | subagent (small model) | Pre-ship check of every fact-bearing beat against canon *and* truth. Returns contradictions, omissions, new facts to append. |
| **setting / cast / situation / plausibility** | worldbuild subagents | The commission rose. Parallel where possible; plausibility reads the other three and reports contradictions without fixing them. |
| **world-clock** | hook + subagent | On session start: compute elapsed real time, advance board threads and dormant graph per their clocks, write a "what moved" digest for the orchestrator. |
| **archivist** | subagent | Assembles the career dossier from existing state when gated and requested. Reports; never editorialises. |
| **verifier** | subagent | At sitting close: patches derived world views (board, private, dormant, dossier facts, cover fields — trackers/patterns/possessions AAR-gated) from the Close block + canon deltas, runs the ADR-001 spine checks, commits where git exists. Sole writer of the derived layer; never invents facts. |
| **Hooks** | plugin hooks | SessionStart: load cover file + measure elapsed real time only — the orchestrator dispatches world-clock (a bash hook never invokes a subagent). SessionEnd: verify session log written, repair silently, never block. |

### 4.2 Data model (workspace files)

```
alter-g/
  cover.md                  officer, track, register, proficiency, mode,
                            trackers, chapter, drive+flaw, patterns,
                            moral ledger, blowback queue, sitting cadence log
  world/
    setting.md              rules of this world, power map, ordinary life,
                            three boring true things
    board.md                standing threads: what, clock, cost to pull
    private.md              private board: people, body, avoided things, clocks
    dormant.md              the dormant narrative graph (see 5.4)
    cast/<name>.md          dossiers by tier (see 5.2), with voiceprint
  ops/NNN/
    truth.md                fixed pre-play: reality, deception map w/ threads,
                            cast truth, clocks, fortune, failure states
    canon.md                append-only established facts
    transcript.md           player answers verbatim, beat by beat
  sessions/NNN.md           per-sitting log
  design-log.md             iteration findings (the project's own record)
  dossier/                  generated career books
```

Chat fallback (degraded mode): paste-back cover file; unresolved-op truth emitted **sealed** in a marked spoiler block — single-player, reading it only cheats yourself. Ship it, don't gold-plate it.

## 5. Systems

### 5.1 Sittings — the unit of play

- **Beat** — one scene, one decision, ~150–300 words including options. Phone-sized. World doesn't advance around it.
- **Sitting** — default, 20–45 min, 4–8 beats. Opens with *previously* in two lines. Engine steers to a **natural close** — a scene that ends something — never an engineered cliffhanger. An operation is 1–3 sittings; in world mode a sitting ≈ a week of the officer's life.
- **Errand** — downtime, one low-stakes scene. Maintain a source, make the avoided call. Counts as play.

Anti-binge cadence: after a long continuous stretch, close the current scene cleanly and stop offering forward motion. No lecture. (Invariant 10.)

### 5.2 Cast tiers

| Tier | Has | Behaviour |
|---|---|---|
| **Protagonist NPC** | full dossier, drive, arc, voiceprint | Own trajectory that advances offscreen — promoted, retires, dies — engaged or not |
| **Recurring** | dossier + voiceprint, no arc until earned | Stable presence; earns an arc through play |
| **Noise** | generated on the spot | The newspaper guy. Discardable |
| **Planted noise** | generated on the spot, truth-backed purpose | Looks like noise; knows something, or someone. Purpose recorded in truth.md at creation |
| **Promotion path** | — | Engage with a noise character enough and they get a retroactive dossier consistent with everything already shown |

**Voiceprint** (every dossier, tiers 1–2): three sample lines, speech habits, what they never say. This is what keeps Merrit the same man in session six. Character continuity is a data problem, not a talent problem.

### 5.3 World clock — a mode

Optional per career. When on: board threads and the dormant graph advance with elapsed **real** time (compressed at a stated ratio), so returning is an event and bingeing buys nothing — the world doesn't move faster because you played six hours. Session start delivers "what moved" in two or three lines, never a report.

### 5.4 Dormant narrative graph

The background of a life. Nodes: unclosed files, people from before, half-truths told to the officer, the ex who didn't actually move, the thing the spouse wasn't sure about. Each node: a state, a slow clock, trigger conditions, and a signal budget — it may emit small diegetic signals (or none) as it evolves. Nodes activate into board threads when triggered by time, player action, or another node. Written at worldbuild, appended over play. This is where "shit happening in the background" lives, and it is what makes op four feel inhabited instead of episodic. The engine's unique advantage feeds it: the player's own past assessments and transcripts are legitimate node material — self-confrontation with their real record.

### 5.5 Boards and choice architecture

Standing board ≤ ~6 live threads. Private board alongside, not underneath — excellence at work while the life thins is a coherent, playable, often optimal-for-story state; default no floor (configurable at commission). End-of-beat options draw from both boards, unlabelled, unranked. The engine has no opinion about what the officer's life is about.

### 5.6 Operations layer

As specified in `references/operations.md`: truth file discipline, intel grading (grades are the service's belief and can be wrong), the seven deception patterns each with typical threads, one major deception per op (two max), the world moving between beats, moves always available and never suggested, blowback that is caused/disguised/late.

### 5.7 Worldbuild commission

As `references/worldbuild.md`: kind of book → character (full interview / key info / random) → place → time → private board config → gaps generated-then-binding, stated once plainly. The rose runs; three starting points of three *different kinds* (work / a person / the past); the two unchosen become live board threads. **Just-start path:** two questions, sensible defaults, profile completable in play — commission asks the minimum and the rest fills as it becomes relevant, generated-then-binding.

### 5.8 Endings, chapters, dossier

As `references/endings.md`: chapter table, warning covenant, tracker thresholds (move at AAR only, one point at a time), disengagement handling, protagonist gate, dossier contents (personnel record; ops grouped by chapter with believed-vs-true; ledger unedited; assets and fates; patterns; warnings caught and walked past; ending and epilogue). Archivist renders it as a real document file — the reward should look like the reward.

### 5.9 Training overlay

One switch, set or inferred at commission, changing only the AAR: leisure gets the story's reckoning; training adds explicit tradecraft/analytic feedback — threads pulled and walked past, what a professional would have asked. Trainee proficiency adds diegetic mentorship, boxed tradecraft notes (define, never direct), survivable early mistakes, and options listed until the player stops using them.

## 6. Prototype scope

**Goal:** full-sized prototype proving the loop end to end. Feasibility first, polish never.

**In:** plugin skeleton (hooks, state tree) · orchestrator skill (port + reconcile the existing skill files) · character-voice + ledger agents · worldbuild rose (sequential is fine) · one track fully playable (Analyst — already validated by op 001) · operations mode + world mode minimal · world clock v1 · dormant graph v1 (hand-authored nodes at worldbuild; dynamic spawning later) · cast tiers with voiceprints · sittings + anti-binge cadence · endings/chapters/warning beats · archivist + dossier generation · design-log discipline.

**Out (explicitly):** media generation of any kind · MCP content integrations · other tracks beyond stubs · multiplayer · chat-mode parity beyond the degraded fallback · any UI beyond the terminal/Cowork surface · **story packs and localisation, both recorded in §9 and both post-prototype.**

**Build order:** 1) g-init the repo, port skill as spec, state tree + hooks. 2) Truth/canon/ledger loop on a hand-written op — replay op 001's shape as the fixture. 3) Character-voice with voiceprints. 4) Worldbuild rose + three openings. 5) World clock + boards + dormant v1. 6) Chapters/endings/archivist. 7) Two full careers played by the owner; findings to design-log; then we talk.

**Definition of prototype-done:** one career of 4+ sittings across both modes, containing at least one deception caught via its thread, one warning beat (caught or missed), one chapter break or ending, and a generated dossier that passes the protagonist test — plus a design log honest about where it strained.

## 7. Risks

- **Orchestrator discipline drift** — the model forgetting an invariant mid-fiction. Mitigation: ledger agent on every fact-bearing beat, hooks for state, invariants restated at the top of the skill, small fixtures for regression.
- **Context growth over long careers** — mitigated by file-based state and per-sitting logs; the orchestrator loads digests, not history.
- **Scope gravity** — this project has already grown twelve features on one playtest. The build order is the diet. No new systems past §6 until two careers are played.
- **The alternative-life problem** — taken seriously as invariant 10, revisited after real play with real usage patterns.

## 8. Open questions (decide during build, not before)

Time-compression ratio for the world clock · dormant-node signal frequency tuning · dossier visual format · whether ledger runs on every beat or fact-bearing beats only (cost/latency) · promotion mechanics for noise→recurring (how much engagement earns a dossier).

## 9. Scope amendments — post-prototype

Added 6 Aug 2026, owner-approved as direction. Recorded here rather than folded into §5 because §5 systems carry a playtest behind them and these carry none. **Neither is built until the §6 build order completes.**

Both come from wanting the engine to be enjoyable for friends and family — people architecting and sharing one-shots, or longer, in the old tabletop way. **This is an addon layer on §1–§8, not a repositioning of them.** The career engine, the dossier, and everything §1 says this is remain the thing; §9 is a second way in for people who want to author and share a story rather than live a career.

### 9.1 Story packs — the addon layer

**The insight: `ops/NNN/truth.md` is already a module format.** It holds the real situation in one unambiguous paragraph, a deception map with a discoverable thread per lie, cast truth, clocks, pre-committed fortune, and failure states with abort value. That is a self-contained scenario, and it is one *only because of invariant 1* — an engine that improvised the answer would have nothing to hand over. The sharable artefact is a side effect of the fairness discipline, not a new system.

A **pack** lives in its own subfolder and is authored, played, and given away:

```
packs/<pack-name>/
  manifest.md      title, author, language, register, track, sittings, content notes
  truth.md         the fixed scenario — as §5.6
  setting.md       only what this pack needs from the world
  cast/*.md        dossiers with voiceprints, covers held as sincere truth
```

**Never ships:** `canon.md` and `transcript.md`. Those are the *author's* playthrough — canon is what was established to one particular player, and shipping either spoils the pack for everyone else. Export strips them.

**The fair-play gate.** Before a pack can be exported, every entry in its deception map is walked and confirmed to carry a thread. Export refuses otherwise. This is the whole trust model: a friend who gets blindsided by something undiscoverable is done with the format, and no amount of good writing recovers it. It is also the same machinery as the ledger agent, so it is reuse rather than a new component — **which is why §6 build step 2 stays first. Packs depend on it.**

**Authoring** is the worldbuild rose (§5.7) pointed at a single operation instead of a career.

**What a pack does not use:** chapters, the blowback queue, the dormant graph, the protagonist gate, the dossier. All of that is *career* machinery. A pack is one to three sittings, self-contained, and ends. Recognising this early is what keeps the addon from dragging the career engine out of shape.

**Distribution is a folder.** Zip it, send it. No infrastructure, no registry, no accounts — consistent with §6's "any UI" exclusion.

### 9.2 Localisation

**One translation of the corpus, not per-beat translation.** When a language is selected or detected, the English skill and references are translated once into a local folder, which is gitignored. The repository stays English-only and carries no translation maintenance burden.

Consequences, in order of how easy they are to get wrong:

- **The model then operates in the target language**, so cast dossiers and voiceprints are *authored* natively rather than translated at use. This is the point. Voiceprints carry three literal sample lines each and are what keep a character the same person in session six (§5.2); translated on the fly, every character converges on the same flat neutral voice and the failure is invisible — the cast just quietly stops being distinct.
- **English stays canonical.** The translated corpus is a derived artefact. On any disagreement the English wins, exactly as this brief wins over the skill files. A translated invariant that softens *never* into *avoid* changes engine behaviour silently, so the translation pass verifies the invariants specifically rather than trusting a whole-corpus pass.
- **Translations go stale.** The local corpus stamps the source it was generated from, so drift is detectable and re-translation can be offered when the English changes.
- Genre register (§5.7) is culturally anchored. "Grounded procedural" resolves to different reference points outside English-language spy fiction, and the commission should take the player's own references rather than assuming Slow Horses travels.

---

*Everything in §1–§8 was designed and argued in conversation; op 001 (the Karadeniz assessment) is the only validated evidence. Treat every §5 system as a hypothesis with a good argument. §9 is direction, not design — it has no evidence at all yet. The prototype exists to replace arguments with findings.*
