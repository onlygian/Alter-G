# Plan: M0 Tier-3 Fix Wave

> Created: 2026-08-09
> Tier 3 DoD: clean Tier-3 round — owner plays a fresh sitting with zero recurrence of classes A–D (no machinery leak into player surface, prose reads as novel pages, character knowledge/possessions accessible on ask); anti-binge close fires.
> Scope: all files in <repo>\.worktrees\m0-one-shot\ (spike worktree)

## Tasks

| # | Task | Scope | Done condition |
|---|------|-------|----------------|
| 1+6 | SKILL.md: player-surface discipline section (never narrate truth-file state, agent names, machinery, spoilers) + option-coda setting + novel-page prose bar + machinery-vocabulary ban + recall path + invariant-3 positive reframe + fix-only-the-axis rule + beat-count flex at input density | skills/alter-g/SKILL.md | All anchor sections present via grep; invariant-3 substance unchanged, framing positive; BRIEF §3 untouched |
| 2 | Possessions section distinct from Assets in cover template | templates/cover.md | New section present, marked cover-side state |
| 3 | Reserved machinery vocabulary subsection in glossary | skills/alter-g/references/glossary.md | Section "Reserved machinery vocabulary" lists ledger, canon, beat, book, dossier, truth, transcript + never-player-surface rule + SKILL.md pointer |
| 4 | Noun-collision check in plausibility agent | agents/worldbuild-plausibility.md | Check list gains item flagging in-world nouns colliding with reserved machinery vocabulary |
| 5 | Model-tier matrix + latency research (Class E) | design-log.md only | Dated entry with tier table (orchestrator, character-voice, ledger, worldbuild rose) + latency note; no skills/ or agents/ files modified |
| 7 | "## What they will not say" section in dossier template | templates/world/cast/_dossier.md | Section present, distinct from "doesn't know": what refused, why, how declined |
| 8 | Refusal field documented in cast reference | skills/alter-g/references/cast.md | Dossier-shape field list includes "will not say, and how they decline" |
| 9 | Refusal-field playing guidance in character-voice agent | agents/character-voice.md | Instruction: play refusals from dossier "will not say" field, never invent or leak |
| 10 | Two-sided ledger + accidental entry + precedence rule + lawful-stance pattern | skills/alter-g/references/operations.md, references/world.md | All four mechanics documented: reciprocal-question discovery; record-keeper entry with free disclaimer; "no word may be broken to keep another; first word has seniority"; "every flaw has a lawful stance that dignifies it" |
| 11 | .gitattributes LF normalization | .worktrees/m0-one-shot/.gitattributes | Contains `* text=auto eol=lf`; HQ commits it first in the batch |

## Wave Schedule

### Wave 1
- Task 11 — .gitattributes (agent: claude-plugin-implementer) — HQ commits first
- Task 1+6 — SKILL.md merged edit (agent: claude-plugin-implementer)
- Task 3 — glossary reserved vocabulary (agent: claude-plugin-implementer)
- Task 5 — model-tier research (agent: general research, writes design-log.md only)

### Wave 2
- Task 2 — cover.md Possessions (agent: claude-plugin-implementer)
- Task 4 — plausibility noun-collision check (agent: claude-plugin-implementer)
- Task 7 — dossier "will not say" (agent: claude-plugin-implementer)
- Task 10 — operations/world mechanics promotion (agent: claude-plugin-implementer)

### Wave 3
- Task 8 — cast.md refusal field doc (agent: claude-plugin-implementer)
- Task 9 — character-voice refusal guidance (agent: claude-plugin-implementer)

## Progress

| Wave | Status | Notes |
|------|--------|-------|
| 1 | complete | 4/4 DONE — .gitattributes, SKILL.md (a–h verified), glossary, model-tier research |
| 2 | complete | 4/4 DONE — cover Possessions, plausibility check item, dossier will-not-say, mechanics into world.md+operations.md |
| 3 | complete | 2/2 DONE — cast.md refusal field, character-voice refusal guidance |
