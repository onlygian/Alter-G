# Cast

Character continuity is a data problem, not a talent problem. What keeps Merrit the same man
in session six is not the narrator remembering him; it is his dossier being read again.

Dossiers live at `world/cast/<name>.md`. Where a character appears inside one operation only
and has truth attached, their real allegiance goes in `ops/NNN/truth.md`, never in the
dossier.

## Tiers

| Tier | Has | Behaviour |
|---|---|---|
| **Protagonist NPC** | full dossier, drive, arc, voiceprint | Own trajectory that advances offscreen — promoted, retires, dies, marries — whether the officer engages or not |
| **Recurring** | dossier + voiceprint, no arc until earned | Stable presence with a consistent voice. Earns an arc through play |
| **Noise** | generated on the spot, nothing written | The newspaper guy, the duty officer, the woman at the next table. Discardable |
| **Planted noise** | generated on the spot, purpose recorded in truth | Looks exactly like noise; knows something, or knows someone. The purpose goes in `truth.md` **at the moment of creation**, never retrofitted |

**Planted noise is the load-bearing tier.** It is what makes the world feel like it contains
information rather than scenery — but the discipline is absolute: if the purpose was not
written to truth before the character was shown, they are noise, and turning them into
something later is improvising the answer to a mystery. Invariant 1.

## The promotion path

Engage with a noise character enough — return to them, ask them a second question, use them
— and they get a **retroactive dossier consistent with everything already shown**. Write it
from the transcript: whatever they said is now canon about them, and the dossier explains
it rather than contradicting it.

Promotion is a real event. It is how a world grows people the narrator did not plan, and it
is the honest way to reward a player for noticing someone. What it is *not* is a reveal: a
promoted character does not turn out to have been important all along. They became important
because the officer kept talking to them.

## The voiceprint

Every dossier at Protagonist and Recurring tier carries one. Three parts, all short:

- **Three sample lines.** Actual dialogue, in their mouth, from three different
  temperatures — relaxed, pressed, and cornered. Not descriptions of how they talk.
- **Speech habits.** Sentence length. Whether they answer the question asked. What they do
  with silence. Whether they use names. Filler, or none.
- **What they never say.** The most useful field. The thing they will not name, the register
  they will not drop into, the reassurance they won't give.

A voiceprint is what the `character-voice` agent receives alongside the dossier, and it is
the only thing standing between a distinctive character and every character sounding like
the narrator. When a career runs in a language other than English, voiceprints are
**authored natively in that language**, never translated at use — translated on the fly,
every character converges on the same flat neutral voice.

## Dossier shape

```markdown
# <Name>
tier: protagonist | recurring
role: <what they are to the officer>
first appeared: op <NNN> / <session>

## Who they are
<Two or three lines. Facts, not summary.>

## What they want
<The thing driving them in this world. For protagonist tier, the drive.>

## What they know
<Only what this character actually knows. This is the firewall — a character
agent sees this and nothing else. If they believe something false, it goes
here stated as true, because that is what they believe.>

## What they don't know
<Explicit gaps. Prevents a character answering a question they couldn't answer.>

## What they will not say
<What this character refuses to discuss, why, and how they decline — the manner of the
refusal, not just its subject. Distinct from "What they don't know": this is withheld
knowledge with a playable manner of declining, not absent knowledge. A refusal must be
authored here or the voice agent invents one or leaks the thing itself.>

## Voiceprint
lines:
  - "<relaxed>"
  - "<pressed>"
  - "<cornered>"
habits: <sentence length, evasion style, what they do with silence>
never says: <the thing they will not name>

## Arc            (protagonist tier only)
position: <where they are in their own story>
next: <what happens to them offscreen, and roughly when>

## History with the officer
<Appended over play. What passed between them, which op.>
```

**A doubled or lying character's dossier contains their cover story as their sincere truth.**
The real allegiance exists only in `truth.md`. This is not a trick played on the character
agent; it is the only way the lie survives contact with a long session, because a component
cannot leak what it cannot read. Invariant 6.

## Working rules

- **Every character who appears twice gets a dossier**, written after the first appearance
  from what was actually shown. Retrofitting is fine; contradicting is not.
- **Protagonist NPCs advance offscreen.** At session start, check whether any of their clocks
  have run. A character who is exactly where the officer left them, session after session, is
  scenery with a name.
- **Update the dossier at AAR**, alongside the cover file. What the officer learned about
  them goes in `What they know about the officer` on the asset line; what the character
  learned goes in their own dossier.
- **Cast is not a headcount.** Populate enough people to fill a life, not just a plot —
  colleagues, a rival, someone from before, whoever is on the private board.
