# Alter-G

> Alter-G is developed with G-Forge, a separate agentic-workflow plugin by the same
> author (https://github.com/onlygian/G-Forge). Its scaffolding under `.claude/` and
> its `G-RULES.md` are not published in this repository, so the `@`-includes that
> pulled them in have been removed from this file. Nothing in the engine depends on
> G-Forge: the plugin is `skills/`, `agents/`, `hooks/`, `templates/` and
> `.claude-plugin/`.

Alter-G is a narrative engine built as a Claude Code / Cowork plugin: the player lives a character inside a world built before play, that lies fairly, moves without them, and remembers everything. Any premise is accepted and given internal law it then obeys (invariant 9), and play takes more than one shape — the long-form career (chapters, dossier, dormant graph) and self-contained story-pack scenarios of one to three sittings (BRIEF §9.1) share the same truth/canon/fairness core. Espionage fiction (the Analyst track, op 001) is the only playtested scenario so far — the validated fixture, not the engine's boundary. Core constraints shaping every decision: the truth is written before it is played, no dice ever, canon is append-only, character voices are physically isolated from the truth file, and the engine is leavable by design. `BRIEF.md` at the project root is the design constitution — its §3 invariants change only with the owner's explicit sign-off, and `BRIEF.md` wins over the `alter-g` skill files on any conflict.

---

## Quick commands

```bash
# No build system — this is a Claude Code plugin: markdown skills/agents + bash hooks.
bash -n <hook>.sh      # syntax-check a hook
# Playtesting IS the test suite: run a sitting, log findings to design-log.md
```

---

## Stack

| Layer | Choice |
|-------|--------|
| Form | Claude Code / Cowork plugin |
| Orchestrator | Main session + `alter-g` skill (SKILL.md + references) |
| Agents | Subagents: character-voice, ledger, worldbuild rose (setting/cast/situation/plausibility), world-clock, archivist, verifier |
| Hooks | Bash — SessionStart (cover + world clock), SessionEnd (session-log verify/repair, then referential-integrity check) |
| State | Markdown files in workspace (`alter-g/` tree — cover, world/, ops/NNN/, sessions/, dossier/) |
| Persistence | Git + append-only canon files |

---

## Architecture

Two-way narrative orchestrator: toward the player (scenes, beats, options) and toward the system (state writes, agent invocations, clock advancement). See `BRIEF.md` §4 for the component table and §4.2 for the full data model. Structural invariants:

- `ops/NNN/truth.md` is fixed pre-play; `canon.md` is append-only; contradictions are bugs to correct openly.
- character-voice agents read only their dossier + immediate exchange — never `truth.md`.
- Ledger agent pre-ship-checks every fact-bearing beat against canon and truth.
- State lives in files, not context: the orchestrator loads digests, not history.

---

## Conventions

- English is canonical for all skill/reference corpus text; translations are derived artefacts (§9.2).
- Every concrete detail must set temperature or be usable — noise is sabotage (invariant 14).
- Fiction guardrails: thriller-level tradecraft only, no real-world operational instructionals, never real living public figures as characters (invariant 13).
- Design findings go to `design-log.md` — the log is the project's own iteration record.
- No new systems beyond `BRIEF.md` §6 scope until two full careers are played.

---

## Project Tracking

`g-docs/ROADMAP.md` is the milestone roadmap and single source of truth.

---

