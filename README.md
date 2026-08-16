# Alter-G

Alter-G is a Claude Code plugin that runs a narrative engine: you play a character inside a world whose hidden truth was written before you arrived, which lies to you fairly, moves without you, and remembers everything you did.

## The design invariants

These are fixed. `BRIEF.md` §3 is the constitution; nothing in the engine overrides it.

**The truth is written before it is played.** Every operation has a truth file, sealed before the first beat: what is real, who is lying, what the deception map is, what the clocks are counting down to. The narrator never invents the answer to a mystery while you are asking the question.

**Deception is fair play.** Every lie in the world carries at least one thread you could have pulled. Every ending or chapter break is preceded by a warning beat, in the fiction, one operation earlier. No thread, no lie. No warning, no fall.

**No dice, ever.** Nothing is rolled: not noticing, not reasoning, not acting. Luck exists only as fortune written into the truth file before it can land. Inventing a complication at the moment of resolution is a rigged die and the engine is forbidden to do it. A clean success pays out clean.

**Canon is append-only.** Once a fact is written it binds the narrator. Contradictions are bugs, not retcons. When one is caught it is corrected in the open and everything downstream of it is re-run.

**The component that voices a character physically cannot read the truth file.** The `character-voice` agent receives one dossier and the immediate exchange, pasted inline. Its tool grant is `Glob` and nothing else, so it can see file names and no file contents (`agents/character-voice.md:5`). This is an allowlist, not an instruction. A doubled asset's dossier holds their cover story as sincere truth, and the agent speaking them believes it because it has no way not to.

**Truth is fixed, the path is not.** You may attempt anything. The engine never refuses an approach; it consults the truth file and resolves what you would actually have met. Where truth is silent on some arbitrary detail, it is fixed in your favour, written to canon, and binding from then on.

**The world never hints.** No coaching inside the fiction. An NPC confirms a thing when asked directly and never volunteers it.

**Leavable by design.** No cliffhangers, no come-back hooks, no guilt. When you stop, the story lands and waits. Disengagement is a real ending and is given a real one.

## Ownership

**Alter-G is mine (onlygian), MIT licensed.** That covers everything in this repository: the orchestrator skill (`skills/alter-g/`, SKILL.md plus 7 reference files), the 9 agents in `agents/` (character-voice, ledger, verifier, world-clock, archivist, and the four worldbuild roles), the hooks in `hooks/`, the state templates in `templates/`, the design constitution `BRIEF.md`, and the project record in `g-docs/`.

**NAS is not mine.** NAS (Narrative Architecture System) is a separate project by Francesco Di Ruscio (GitHub: CryusFrey, org FreysoftIT), at [FreysoftIT/nas](https://github.com/FreysoftIT/nas). It is a formal language for story state: a causal world graph, event-sourced deltas, per-observer knowledge scopes, and a register of checkable rules with declared enforcement tiers. Upstream it is MIT licensed, `Copyright (c) 2026 Francesco Di Ruscio`, and its README carries an explicit pre-alpha warning: no software, an unstable spec, no stability guarantee. Read that warning before building on it.

**The vendored pin is older than both of those.** `vendor/nas` is pinned at `8f56083`, the v0.20 snapshot the M1 gap analysis was written against. That commit predates the LICENSE file and the pre-alpha warning, so neither appears in the vendored tree. Both are properties of the upstream repository, not of this snapshot. The pin is deliberate: moving it would invalidate the version-specific analysis in `g-docs/nas/nas-requirements.md`.

**Alter-G does not run NAS, and does not depend on it.** What it did was borrow the shape of five NAS rules into its own M1 state spine: SCENE-3 deltas-only, GRAPH-4 query provenance, MODAL-1 modality enums, GRAPH-11 id namespaces, REG-1 the rule register. Those are named by rule ID in `g-docs/nas/rule-registry.md` and specified in `g-docs/nas/nas-requirements.md`, both of which I wrote. Delete NAS and the engine runs identically; that is the acceptance test for the seam, not a figure of speech.

**How NAS is consumed here:** as a git submodule at `vendor/nas`, pinned to commit `8f56083`, pointing at `https://github.com/FreysoftIT/nas.git`. The submodule is a pointer. No NAS file content is stored in this repository's git objects, and nothing loads it at runtime.

**The seam correspondence is published, with its author's consent.** `g-docs/nas/` holds the exchange the borrowing came out of: his proposal, his version-delta notes, his inbound ADR-002 draft, and the Alter-G-side responses and triage. It is there so a reader can see where a decision came from and what was argued, including the parts where each side was wrong. See [`g-docs/nas/README.md`](g-docs/nas/README.md).

**Licence.** Both projects are MIT. This repository's licence covers Alter-G; NAS carries its own upstream, `Copyright (c) 2026 Francesco Di Ruscio`, which the vendored pin predates as noted above.

## Install and run

Alter-G is a Claude Code plugin. There is no build step. Everything is Markdown skills and agents plus three bash hooks.

Clone it:

```
git clone --recurse-submodules https://github.com/onlygian/Alter-G.git
cd Alter-G
```

Run it the way it was playtested, pointing Claude Code at the plugin directory from whatever folder you want your campaign to live in:

```
mkdir my-campaign && cd my-campaign
claude --plugin-dir /path/to/Alter-G
```

Or install it as a marketplace plugin from a Claude Code session:

```
/plugin marketplace add /path/to/Alter-G
/plugin install alter-g@alter-g
```

Then say what you want to play. Two ways in:

- **The commission.** Say what book you want: a kind of story, a character, a place, a time, how much of the character you want to define. Four worldbuild agents (setting, cast, situation, plausibility) build a world that holds, and you are offered three starting points of three different kinds. The two you do not pick stay live.
- **The just-start path.** Two questions, what kind of book and who you are. Everything else defaults and completes itself in play. The only thing that has to exist before beat one is the truth file.

Play happens in sittings of roughly 20 to 45 minutes, 4 to 8 beats.

Your state is plain Markdown in the working folder under `alter-g/`: `cover.md`, `ops/NNN/truth.md`, `ops/NNN/canon.md`, `world/`, `sessions/`. It is readable on purpose. Opening the truth file before the after-action review is not policed. It is single player, and reading it only cheats you.

Two hooks fire automatically (`hooks/hooks.json`): SessionStart loads the cover file and records elapsed real time for the world clock, SessionEnd verifies the sitting log and then checks referential integrity, reporting dangling references without blocking.

## Evidence

One operation has been played across six sittings by one person (me), and it is still running. Everything here is a hypothesis with a paper trail, not a validated system. The record in this repository is deliberately unflattering. The transcript audit below covers sittings 002 and 004; the state audit covers the workspace as it stood after sitting 004. Sittings 005 and 006 are later and are not audited here.

**The playtest artifacts:**

- [`g-docs/playtest/round-2-transcript-audit.md`](g-docs/playtest/round-2-transcript-audit.md) covers what the engine said and did during play. 6 numbered findings, T1 to T6. 3 confirmed, 3 suspected. 4 major, 2 minor or conditional. The conditional one is T6, rated Critical if its out-of-fiction label reached the player and not a finding at all if it did not; the audit could not resolve which from the transcript alone.
- [`g-docs/playtest/round-2-state-audit.md`](g-docs/playtest/round-2-state-audit.md) covers persistence and record integrity. 7 numbered findings, S1 to S7. 5 confirmed, 2 suspected. 1 critical, 2 major, 4 minor. The coverage table is at the top of that file under "Summary counts".
- Both audits end with a **"What I could not check"** section listing what was out of scope or unverifiable. The state audit's says a line by line canon versus transcript diff was never run and that no tamper detection beyond filesystem timestamps was possible; the transcript audit's says it could not tell which annotations were shown to the player.
- [`design-log.md`](design-log.md) holds round 1: 11 findings from the first owner sitting on 8 Aug 2026, triaged into five classes.

**What the playtests actually caught:**

Round 1 found that the machinery held and the book failed. State files were correct and no component crashed, but the orchestrator narrated its own operations into the player channel: worldbuild loading talk, internal state prose, and worst, live truth-file state ("Truth silent on what the book is owed; fixing it now, in Ren's favor, binding"), which tells the player which facts were pre-committed and grades the question they just asked. It also found that engine vocabulary ("ledger", "canon", "beat", "book") collided with in-world vocabulary in that campaign, so after a status leak the player could no longer tell character idiom from system reference.

Round 2 found that the engine's own claims about itself were unverifiable. `S1`: the playtest workspace had **zero git commits**, so "canon is append-only" and "truth is fixed before play" had no enforcement mechanism and no evidence. Whether the sealed truth file had been edited mid-play could only be checked forensically, from filesystem timestamps that any copy would have destroyed. It held, by luck. `S2`: a crew count contradicted itself between a character dossier and canon, and survived two full sittings undetected. `S3` and `T4`: ledger checks were logged on 1 of about 9 fact-bearing beats in one sitting, so the record could not show whether the checks ran at all. `S5`: beat numbering diverged between canon and transcript. `T1`: a clerk volunteered the existence of a records register the player had not asked about, which taught the player their next question and broke the no-coaching invariant.

**The safeguard-triggered agent fault (`T2`).** In sitting 002, before beat 7, the `character-voice` dispatch was **terminated by content safeguards**, and the orchestrator wrote the character itself, in the main thread, annotating the transcript with "written in the main thread under identical constraints." The beat was an ordinary negotiation exchange with nothing in it that suggests why a safeguard would trip. This matters more than its content: the whole point of the voice agent is that it is physically unable to read the truth file, and the orchestrator can. On that beat the truth firewall was not bypassed by a bug in the engine, it was bypassed by the fallback path the engine took when its isolated component was killed. A safeguard trip on the voice agent silently degrades the one invariant that has a hardware-style enforcement mechanism. The fault is confirmed and open. Sitting 005 later ran 9 character-voice dispatches with no terminations, but that sitting's material was inheritance and procedure rather than the content class that tripped the safeguard in 002, so the campaign's own design log records it as untested rather than resolved. That log lives in the playtest workspace, which is not part of this repository.

The M1 milestone was built to close the state-integrity half of this: derived views, deltas-only writes, a separately dispatched `verifier` agent running five checks at sitting close, and a referential integrity hook. See `g-docs/decisions/001-m1-derived-state-spine.md`. Tier-3 round 3, the human gate that tests whether those fixes hold, is the sitting currently in progress. Its close block is still open, so there is no verdict yet and none is claimed here.

## Fiction guardrails

Genre level detail only, whatever the genre. Craft is depicted the way the shows depict it: convincing texture, non-functional specifics. Never real-world instructionals. Nothing that would function outside the fiction against real people, in any genre: no weapon or explosive construction, no actual surveillance or intrusion technique, no real security bypass detail. Real settings may use real institutions and real geography. People are invented. Never real living public figures. This rule does not relax when the genre softens.

## Status

`0.1.0`. One operation playtested, 11 findings in round 1 and 13 in round 2 (T4 and S3 are one defect seen from the transcript and state sides), M1 state spine built, M1's human verification gate in progress. `BRIEF.md` is the canonical spec and wins over anything in `skills/alter-g/` on a conflict.

## Licence

MIT, for everything in this repository authored by me. See [`LICENSE`](LICENSE).

NAS is a third-party project and is not covered by this repository's licence. Upstream it is MIT, `Copyright (c) 2026 Francesco Di Ruscio`; the vendored pin `8f56083` predates that file, see the note under Ownership. No NAS content is redistributed here; `vendor/nas` is a submodule pointer. The seam documents under `g-docs/nas/` that are marked inbound are his writing, published with his consent.
