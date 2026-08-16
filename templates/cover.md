# Cover File — <officer name>

<!-- The career's single source of identity and standing state. Written at commission,
     updated at AAR only (trackers move one point at a time, visibly, with cause).
     Tracker names below are from the espionage reference pack; a different pack
     renames them, the shape stays. -->

## Identity

- **officer:** <name — who the player is in this world>
- **track:** <Analyst | Case Officer | Counterintelligence | Station Chief — which game this career plays (pack-defined)>
- **register:** <grounded procedural | prestige thriller | action-adjacent — pacing, violence level, opposition competence>
- **proficiency:** <trainee | officer | veteran — separate from register; drives the training overlay>
- **mode:** <operations | world — careers move between them without ceremony>
- **service:** <the agency, invented or lightly fictionalised>
- **world:** <one line locating place and time>
- **world clock:** <on | off — if on, state the real-time compression ratio once, fixed at commission>
- **AAR overlay:** <leisure | training — changes only the debrief, never the play>

## Drive and flaw

- **flaw:** <what trips them — one line, chosen or generated at commission>
- **drive:** <the why underneath everything — never surfaced in play; consistency is measured here, not at behaviour>

## Chapter and arc

- **ops run:** <n>
- **chapter:** <n — title, e.g. "1 — The Desk">
- **arc:** <early | established | reckoning | ending>

## Trackers

<!-- Diegetic, not scores: standing opens doors, oversight heat determines latitude
     or a hearing, network is whether anyone answers the phone. Move at AAR only. -->

<!-- query: selection=tracker deltas from Close block (standing, network, oversight_heat,
     cover_integrity) | scope=this officer's career, canonical | time_anchor=through last
     AAR | audience=officer's own cover file | writer=verifier agent (GRAPH-4, ADR-001) -->

| Tracker | Value (1–5) | Last moved (op, cause) |
|---|---|---|
| standing | <n> | <op NNN — one-line cause> |
| network | <n> | <op NNN — one-line cause> |
| oversight_heat | <n> | <op NNN — one-line cause> |
| cover_integrity | <n> | <op NNN — one-line cause; field tracks only> |

## Moral ledger

<!-- What was spent to win. Never moralised in-fiction; it resurfaces instead.
     Append-only; carries across every chapter break. -->

<!-- query: selection=spend-what-to-win entries from Close block | scope=this officer's
     career, canonical | time_anchor=full career to date (append-only) | audience=officer's
     own cover file | writer=verifier agent (GRAPH-4, ADR-001) -->

- <what was spent — asset burned, promise broken, lie to oversight, dinner missed> | op <NNN>

## Blowback queue

<!-- Good blowback is caused (traceable to a choice), disguised (arrives wearing
     different clothes), and late (fires 1–2 ops on). Carries across chapter breaks. -->

<!-- query: selection=consequences queued from Close block, pending fire | scope=this
     officer's career, canonical | time_anchor=full career to date (carries across chapter
     breaks) | audience=officer's own cover file | writer=verifier agent (GRAPH-4, ADR-001) -->

- <consequence> | from op <NNN> | fires op <NNN+1..2> | disguise: <how it arrives>

## Patterns

<!-- Observed tells, named at AAR when they repeat. Opposition ammunition — that is
     the genre, not unfairness. -->

<!-- query: selection=tells named at AAR from Close block | scope=this officer's career,
     canonical | time_anchor=through last AAR | audience=officer's own cover file
     | writer=verifier agent (GRAPH-4, ADR-001) -->

- <tell, e.g. "trusts HUMINT over SIGINT"> | seen ops <NNN, NNN>

## Assets

<!-- Every named asset and their fate. Carries across chapter breaks. -->

- <name> | <MICE motivation> | <active | burned | dormant | hostile> | <what they know about the officer>

## Possessions

<!-- The officer's own property, tools, and resources — cover-side (dossier-visible)
     state, never truth-side. Distinct from Assets (named NPCs). Updated at AAR. -->

<!-- query: selection=item state changes from Close block | scope=this officer's career,
     cover-side (dossier-visible), canonical | time_anchor=through last AAR | audience=
     officer's own cover file | writer=verifier agent (GRAPH-4, ADR-001) -->

- <item> | <issued | acquired | personal> | <held | lost | seized> | <op NNN — cause, if op-acquired>

## Sitting cadence log

<!-- One line per sitting: date, duration, mode. Feeds the anti-binge cadence —
     after a long continuous stretch, close cleanly and stop offering forward motion. -->

<!-- query: selection=one line per sitting (date, duration, mode) from Close block
     | scope=this officer's career, canonical | time_anchor=full career to date
     (append-only) | audience=officer's own cover file | writer=verifier agent
     (GRAPH-4, ADR-001) -->

- <date> | <n beats, ~minutes> | <operations | world | errand>
