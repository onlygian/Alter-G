# <Name>

<!-- Copy to world/cast/<name>.md for every character who appears twice.
     THE FIREWALL: this file's content, pasted inline by the orchestrator, is everything
     a character-voice agent sees, and the only thing — the agent's tool allowlist grants
     no content-reading tool. A doubled or lying character's dossier holds
     their cover story as their sincere truth — the real allegiance lives only in
     ops/NNN/truth.md, which character-voice is physically unable to read (invariant 6). -->

- **tier:** <protagonist | recurring — noise is never written down; planted noise gets a purpose line in truth.md at creation, never here>
- **role:** <what they are to the officer>
- **first appeared:** <op NNN / session NNN>

## Who they are

<Two or three lines. Facts, not summary.>

## What they want

<The thing driving them in this world. For protagonist tier, their drive.>

## What they know

<Only what this character actually knows. If they believe something false, it goes
here stated as true — because that is what they believe.>

## What they don't know

<Explicit gaps. Prevents the character answering a question they couldn't answer.>

## What they will not say

<!-- Distinct from "doesn't know": this is knowledge deliberately withheld, with a manner.
     Without this, a character who must refuse a topic has nothing to play — the voice
     agent either invents a refusal or leaks the truth. One entry per topic. -->

- **topic:** <what they refuse to discuss>
  **why:** <their reason — this may itself be secret, known only to this dossier>
  **how:** <their manner or formula of refusal — the line or move the voice agent plays>

## Voiceprint

<!-- What keeps this character the same person in session six. Required at
     protagonist and recurring tier. Actual dialogue, not descriptions of dialogue. -->

lines:
  - "<a sample line, relaxed>"
  - "<a sample line, pressed>"
  - "<a sample line, cornered>"
habits: <sentence length; whether they answer the question asked; what they do with silence; whether they use names; filler, or none>
never says: <the thing they will not name, the register they will not drop into, the reassurance they won't give — the most useful field>

## Arc

<!-- Protagonist tier only. They advance offscreen whether the officer engages or not;
     check their clocks at session start. -->

- **position:** <where they are in their own story>
- **next:** <what happens to them offscreen, and roughly when>

## History with the officer

<!-- Appended over play. Mandatory at every sitting's close, not AAR-gated (S4, round-2
     playtest finding): if this character — recurring or protagonist tier — appeared this
     sitting, update this section before the sitting is marked closed, the same pass the
     Close block is drafted. Hand-authored by the orchestrator; the verifier never touches
     this section (see "Facts established", below the rule, for the block it does patch).
     What passed between them, which op. -->

- <what happened> | op <NNN>

---

## Facts established

<!-- VERIFIER-OWNED DERIVED BLOCK — everything above this rule is hand-authored (orchestrator /
     worldbuild rose) and is never touched by the patch step below; everything from here down is
     patched by the verifier agent, and only the verifier agent, once per sitting close, from
     ops/NNN/canon.md deltas (ADR-001 "Files and writers": "world/cast/<name>.md — 'Facts
     established' block (new, distinct from Who-they-are / Voiceprint / What-they-will-not-say) |
     verifier agent | sitting close, once | patched from canon deltas; hand-authored subsections
     untouched"). Never hand-typed during play — a fact enters here only after it has entered
     canon.md as a delta (SCENE-3, g-docs/nas/nas-requirements.md §1).

     This view's provenance is recorded in the canonical GRAPH-4 query header below (NAS.md §7.5 /
     g-docs/nas/nas-requirements.md §1 "KnowledgeScope model") so a future contradiction with
     another derived view is checkable, not guessed at.

     Zero modality fields in this block, by design, not omission: MODAL-1 canonical/read modality
     (NAS.md §7.8) lives truth-side only, in ops/NNN/truth.md and its cast-truth section — never in
     any file a character-voice agent can read (g-docs/nas/nas-requirements.md §2, "Invariant-6
     constraint"). A fact here is stated plainly, with no is/must/saw tag and no per-holder read. -->

<!-- query: selection=canon.md entries naming or bearing on this character | scope=per-character
     canonical record, this dossier's facts only, never another character's | time_anchor=as of
     the most recent sitting close (career-to-date through the last verifier patch) |
     audience=orchestrator, worldbuild rose, archivist — never character-voice (invariant 6) |
     writer=verifier agent (GRAPH-4, ADR-001) -->

- <fact, stated plainly, no modality tag> | op <NNN> | canon.md:<line>
