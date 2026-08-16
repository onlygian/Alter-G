# TRUTH — op <NNN>: <working title>

<!-- SEALED. Written IN FULL before the briefing ships (invariant 1) and never shown
     to the player until AAR. The character-voice component never reads this file.
     If you are the player and you are reading this before AAR: it's single-player —
     you are only cheating yourself.
     Truth says what is REAL; it says nothing about how the officer gets there.
     Where truth is silent on an arbitrary detail, fix it in the player's favour,
     write it to canon, binding forever. -->

## What is actually going on

<One paragraph, unambiguous: the real network, the real allegiances, the real
objective of the opposition.>

## Deception map

<!-- Every false or misleading thing the player will encounter. THE FAIR-PLAY RULE:
     at least one discoverable thread per lie — a date, a witness, a detail too
     clean, a source who'd crack if pressed twice. No thread, no lie.
     Density: one major deception per op, two at most.

     MODAL-1 (NAS.md §7.8, g-docs/nas/nas-requirements.md §1 "Is/must/saw modality"):
     every lie carries one canonical modality, tagged HERE at seed time — never as
     a post-hoc pass once play has started. The tag is the author's claim-type, not
     a verdict on the lie's truth:
       is   — presented as a fact ("the transfer happened on the 9th")
       must — presented as a law / obligation / constraint ("couriers never carry twice")
       saw  — presented as an attestation ("I watched him leave the embassy")
     Frozen at three per NAS.md line 1495 — tag exactly is | must | saw, no variants. -->

| Lie | Author | Why | Modality | Thread (discoverable) |
|---|---|---|---|---|
| <what the lie is> | <who authored it> | <why they authored it> | <is \| must \| saw> | <the inconsistency the player can find> |

## Cast truth

<!-- Each character's REAL allegiance and knowledge, only where it differs from
     their dossier. A doubled asset's dossier holds their cover as sincere truth;
     only this file knows better. Planted-noise purposes are recorded here at the
     moment of creation, never retrofitted.

     MODAL-1, two-place (NAS.md §7.8, g-docs/nas/nas-requirements.md §1): every
     cast-truth fact carries one canonical modality (is | must | saw — see
     Deception map above for the enum) AND a read modality per holder who knows
     of it. Read modality records how THAT holder holds the fact, not what it
     objectively is — a holder can read as `saw` a fact that is canonically `is`.
     Ledger agent verifies at check time: any fact read as `saw` and then used
     as `is` needs a reachable attesting scene (NAS.md §7.8). Tag both at seed
     time here, never retrofitted — this is truth-side only. Invariant 6
     (BRIEF §3): world/cast/<name>.md dossiers carry ZERO modality fields; a
     character-voice agent must never see a modality tag. -->

- <name> | real allegiance: <…> | actually knows: <…> | dossier says: <the cover held as sincere truth>
  modality: <is | must | saw>  <!-- canonical: what kind of statement this fact is -->
  reads: <holder> reads as <is | must | saw>; <holder> reads as <is | must | saw>

## Clocks

<!-- What happens if the player does nothing, and when. The world moves between
     beats: if the player spends two days verifying, the opposition spends two too. -->

- <event that proceeds on its own> | <roughly when>

## Fortune

<!-- Pre-committed luck: three or four facts about how the world happens to be
     arranged this week that the officer doesn't know. Some help, some hurt, most
     never come up. Written HERE, before they can land — inventing misfortune at
     resolution is a rigged die and is forbidden. Clean successes pay out clean. -->

- <a fact about how the world is arranged — helpful, harmful, or inert>
- <…>
- <…>

## Failure states and abort value

<!-- What "blown" concretely looks like, and what a smart abort preserves.
     Abort must always be a live, sometimes-optimal option. -->

- **blown looks like:** <the concrete shape of failure>
- **a smart abort preserves:** <what walking away keeps intact>
