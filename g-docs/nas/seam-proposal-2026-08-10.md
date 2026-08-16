# NAS ↔ Alter-G — what we're actually proposing

**From:** Francesco · **For:** Gian · **Date:** 2026-08-10
**Status:** proposal, nothing built, nothing committed on your side. Written to be argued with.

---

## The short version

NAS should sit **beside** Alter-G, not **underneath** it.

You keep your files, your schemas and your decision layers exactly as they are. NAS reads a projection of your state and hands back findings. You decide what to do with them, including nothing. Three small things become shared shape; everything else is advisory and ignorable.

**If you deleted NAS tomorrow, Alter-G would still run.** That's the test this whole design is built to pass.

---

## Why the shape changed

My first draft of the joint ADR said *"NAS owns the canon layer; Alter-G plays on top."* That's **embedding**, and it's wrong for you right now.

You're still designing decision layers. Embedding would mean NAS's model constrains work that isn't finished — every time NAS moved, you'd have a migration, and every time you wanted a different shape, you'd be arguing with a spec you didn't write. That's not collaboration, it's a dependency.

So: **not a framework you build inside. A service you call.**

The closest familiar thing is a **language server**. It doesn't own your code. Your editor hands it a document, it hands back diagnostics, you decide. Turn it off and everything still compiles. That's the relationship.

---

## What changes for you: three things

Each is small, each is defensible on its own merits, and **each is something you'd plausibly want with NAS deleted.** That was the filter — nothing goes in the structural set just because NAS wants it.

### 1. Deltas-only — **already yours, zero cost**

State is never asserted in two places; current-state views fold from a delta record.

**You already ruled this in ADR-001.** Nothing changes. It's listed only so the shared shape is named rather than assumed.

### 2. Derived views record their query — **small cost, fixes S2**

You already derive views. The addition is that a generated view states **what question it answers**: which facts, whose knowledge, as of when, for whom.

**Why it's worth a header line.** Your round-2 finding S2 — the dossier/canon crew-count contradiction that survived two sittings — is only diagnosable if you know whether the two documents were answering the *same question*. Without that, every cross-file disagreement looks identical, and you can't tell a real bug from two views that legitimately differ.

Concretely it splits disagreements three ways: a **real conflict** (fix it), a **different question** (nothing is wrong), or **someone hardened a claim into a fact** (see below). Only the first is a bug, and right now all three look the same.

This one has teeth from our side too: in my own 79k-word corpus, the contradiction I'd been treating as the most important one for months turned out to be **two documents answering different questions.** The fix I had planned would have deleted a true fact.

### 3. Two-place modality — **one field each side, and it makes invariant 2 checkable**

Every statement carries what kind of thing it is — `is` (fact) / `must` (law) / `saw` (somebody's claim). And every dossier records **what its holder takes it for**, which can differ.

**This is your invariant 6, written down:**

> *"A doubled asset's dossier holds their cover as sincere truth."*

Canonically the cover is `saw` — somebody's claim. In that asset's dossier it's read as `is`. **The gap between those two is the deception**, and it becomes a thing you can query instead of a thing you have to remember.

**What it buys you:** a mechanical form of *"every deception carries at least one discoverable thread."* Every `saw`-read-as-`is` must have at least one attesting scene the player can reach. **No thread, no lie — as a check, at the ledger agent's existing cadence.** Right now that invariant is a discipline; this makes it detectable.

**Cost:** one enum on statements in `truth.md`, one on dossier entries. Nothing structural, no new files.

---

## Everything else is advisory

NAS has ~50 rules. **Five are relevant to you; three are proposed as shared shape; the rest arrive as findings you can ignore.**

There's already a mechanism for that — NAS's scope manifest declares which rules a project accepts and which are excluded, with reasons. "Adapted NAS" isn't a fork or a special build. It's a manifest saying *these apply here, those don't.*

And the dependency runs one way: **NAS knows nothing about Alter-G.** No Alter-G concepts in NAS, ever. The adapter — the thing that maps your files to NAS objects — lives on your side, because that's the side that knows your files and controls when it updates. If NAS changes and you're not ready, you don't move.

---

## The honest cost

I'd rather say this than have you find it later.

**Embedding would have bought stronger guarantees.** NAS's best property is that certain bugs become *impossible to write* — a birth-year contradiction can't exist if age is computed from one node rather than typed twice. As a service beside you, that degrades to *found afterwards*, which is the same grade your ledger agent already gives you.

So the trade is real: **structural guarantees vs. your independence.** I'm proposing independence, because your decision layers aren't finished and a spec that constrains unfinished work is worse than a spec you consult.

The three structural items are the exception because they're stable, cheap, and you'd want two of them anyway.

---

## What's in it for each side, plainly

**You get:** a diagnosis vocabulary for cross-file contradictions (S2), a checkable form of your fairness invariant, and a filing layer that's been beaten on hard — 16 defects found in NAS itself in one day of stress-testing, including one that would have made a rule recommend the exact failure it exists to prevent.

**I get more than you do, and it's worth naming.** NAS has three scenes and one instrumented day behind it. You have a playtested engine and a real player. Your sittings would be the first evidence NAS has that isn't drawn from my own corpus. **I'm the one with something to prove here**, which is also why none of this should gate your milestones.

---

## What I need from you

1. **The three structural items — any of them wrong?** Especially #3: is a modality field on `truth.md` statements something you'd accept, or does it collide with how the deception map already works?
2. **Where's the line?** If even deltas-only feels like it constrains the spine you're still shaping, say so — *everything advisory, zero structural* also works. It just gives up the fairness check.
3. **Timing.** M8 sits after M2 in your roadmap. Nothing here needs to move earlier; the question is only whether you'd rather I stop refining it until your core is proven.
4. **The adapter — who writes it?** My argument is you do, because it's your file shapes and your cadence. But if you'd rather I draft it against your templates and hand it over, that's fine too.

---

## How to say no

Any of these is a complete answer and none of them costs anything:

- **"All advisory, none structural."** Works. Weaker checks, zero commitment.
- **"Modality no, the other two yes."** Works. You keep the fairness invariant as discipline.
- **"Not until M2 ships."** Works — that's your own roadmap's sequencing anyway.
- **"The whole framing is wrong because…"** — most useful of all. The last two times someone pushed back on this system's shape, the pushback was right and the correction was the best thing that happened that day.

---

*Longer versions if you want them: a v0.12→v0.17 delta note (what changed in NAS since you assessed it, and what's been retired so your old notes don't reference dead objects), and a full draft ADR. Both are in the NAS repo under `interop/`. This document is the part that matters; those are the detail.*
