# Dormant Narrative Graph

<!-- The background of a life: things true about the officer before the book opens
     that are not currently anybody's plot — unclosed files, people from before,
     half-truths told to the officer, the ex who didn't actually move. Written at
     worldbuild, appended over play. When a node triggers it activates into a live
     thread on the standing or private board and leaves this file. The player's own
     record — past assessments, transcripts, promises — is legitimate node material. -->

<!-- Verifier-owned derived fields below (state / slow clock / signals-spent lines per
     node — node names and trigger definitions are worldbuild-authored at creation, not
     verifier-patched). Per GRAPH-4 (NAS.md §7.5), patched from canon deltas + the Close
     block at sitting close, never hand-typed during play (ADR-001 "Files and writers":
     world/dormant.md state fields | verifier agent | sitting close). -->

<!-- query: selection=state, slow clock, and signals-spent fields per node, derived from
     canon deltas since the node's worldbuild seed, appended over play | scope=this
     officer's dormant graph, canonical record (not per-observer) | time_anchor=as of the
     most recent sitting close | audience=the player, read via cover.md/board.md session
     context | writer=verifier agent (GRAPH-4, ADR-001) -->

## Nodes

### <node name>

- **state:** <where this stands right now>
- **slow clock:** <what it becomes on its own, and roughly when>
- **triggers:** <what activates it — elapsed time, a player action, or another node>
- **signal budget:** <how many small diegetic signals it may emit before activating — may be zero. A signal is a phone call not returned, a name on a distribution list, a changed lock. Never labelled, never explained.>
- **signals spent:** <log each signal as it is emitted: what, which sitting>

### <node name>

- **state:** <…>
- **slow clock:** <…>
- **triggers:** <…>
- **signal budget:** <…>
- **signals spent:** <…>

## Activated nodes

<!-- Moved here when a node triggers, with a pointer to the board thread it became. -->

<!-- query: selection=activation events moved from Nodes (activations are fired by the
     world-clock in fiction; this file's patch is verifier-at-close, per canon deltas +
     the Close block, ADR-001 line 33 "world/dormant.md state fields") | scope=this
     officer's dormant graph, canonical record (not per-observer) | time_anchor=full graph
     history to date (append-only) | audience=the player, read via cover.md/board.md
     session context | writer=verifier agent (GRAPH-4, ADR-001) -->

- <node name> | activated <sitting/date> by <trigger> | now: <thread name> on <standing | private> board
