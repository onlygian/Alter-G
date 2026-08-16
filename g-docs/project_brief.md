# Project Brief — Alter-G

**Status:** Approved (owner-authored)
**Canonical source:** [`../BRIEF.md`](../BRIEF.md) — the root `BRIEF.md` IS the project brief. This file is a pointer, kept so G-Forge tooling finds the brief at its standard path without duplicating content.

**Read `BRIEF.md` at the project root for everything:** what this builds (§1–2), the 14 design invariants (§3), architecture and data model (§4), systems (§5), prototype scope and build order (§6), risks (§7), open questions (§8), and post-prototype scope amendments — story packs and localisation (§9).

Rules of precedence: `BRIEF.md` wins over the `alter-g` skill files; on any conflict, update the skill to match the brief. Do not edit this pointer with content — edit `BRIEF.md`.

## Quick orientation (non-normative summary)

- **What:** Alter-G — a narrative engine as a Claude Code / Cowork plugin. Any premise accepted, given internal law (invariant 9); espionage is the playtested scenario, not the boundary. Play spans long-form careers and self-contained story-pack scenarios (§9.1) on the same truth/canon/fairness core. Truth fixed before play, no dice, fair-play deception, append-only canon, file-based state.
- **MVP:** the §6 prototype — one full career, 4+ sittings, both modes, deception caught via thread, warning beat, chapter break, generated dossier passing the protagonist test.
- **Non-goals:** media generation, MCP integrations, extra tracks, multiplayer, UI beyond terminal/Cowork, story packs and localisation (post-prototype, §9).
- **Stack:** Claude Code plugin — markdown skills/agents + bash hooks + file-based state tree. No app framework, no database, no deployment target.
