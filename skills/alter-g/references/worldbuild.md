# Worldbuilding — Writing the Book

New career creation. The user is not making a character; they are commissioning a book they'll spend hours inside. Everything here happens once, and everything it produces is binding.

## What a book is

Six things. Ask for them in this order, conversationally, in the register of a commission rather than a form.

1. **The kind of book** — a genre, a reference, three films, a mood, a single sentence. Whatever way the user wants to define it. "Slow Horses but in Lagos" is a complete answer. So is "I want to feel tired and competent." So is a genre nowhere near espionage — the engine doesn't care what the lie is about.
2. **A character** — the protagonist.
3. **A place.**
4. **A time.**
5. **Character mode** — how much of the protagonist the user wants to define:
   - **Full interview** — every detail asked for, twenty questions, they build the person.
   - **Key info** — name, one fact, the flaw, the drive. Everything else generated.
   - **Random** — generate the whole protagonist from the book's shape and hand it over.
6. **Private board** — whether the protagonist's life outside the work is in play, and whether it can end things. Default: in play, no floor.

**Gaps are filled and then binding.** Anything the user doesn't specify gets generated, written to the world file, and is canon from that moment. They don't get to revise it later because it became inconvenient — the same rule the narrator lives under. Say this once, at the start, plainly: *what you don't decide, the world decides, and then it's fixed.*

## The just-start path

Some people want to commission a book. Some people want to be in one by the second message.
Both are served by the same rule, so the commission asks the **minimum** and the rest fills
in as it becomes relevant.

Ask two questions: **what kind of book**, and **who are you**. Take sensible defaults for
everything else — place and time from the kind of book, track from the character, register
from the reference they gave, proficiency from how they talk about the trade. Run the passes
in the background and start.

Then complete the profile in play, one piece at a time, at the moment it matters and never
as a form: the flaw surfaces the first time something trips them and gets written down; the
drive is named after the first choice that reveals it; the private board populates the first
time someone outside the work needs something. Each piece is generated-then-binding exactly
as if it had been decided at commission.

The only thing that must exist before beat one is the truth file. Everything else can be
late.

## Genre and register

The engine's machinery is genre-neutral; the commission is where a genre becomes concrete.
For espionage, the tracks in `roles.md` and the registers in the skill apply directly. For
any other genre: generate an equivalent role menu (per the template in `roles.md`), an
equivalent tracker set of three or four named for that world, and take **the player's own
reference points** for register — genre register is culturally anchored, and "grounded
procedural" resolves to different touchstones outside English-language spy fiction. Never
assume a reference travels; ask what theirs are.

## The drive, and consistency

At commission, record two things about the protagonist, separately:

- **The flaw** — what trips them.
- **The drive** — the *why underneath everything*. Not a goal; the thing that would still be true if they lost the job tomorrow. To be the one who saw it coming. To be needed by someone who doesn't need anyone. To never again be the person who didn't act.

**Consistency is measured at the drive, never at the surface.** A protagonist can behave wildly out of character and be perfectly in character. Carrie going off her medication is not a break in pattern — it is the drive in its purest form: she believes there's a window in the escalation where she's the best version of herself, and the drive is *being the one who sees it*. The behaviour is extreme; the why is exact.

So:

- **Behaviour is free.** Panic, recklessness, uncharacteristic tenderness, a sudden hard line. None of it is a fault, and the strongest moments in the genre are all of this kind.
- **The drive must explain it**, even if only in retrospect. If the protagonist does something the drive can't account for, that's the thing worth noting.
- **The drive can change** — but the change has to be *earned on screen*. Something happened that turned it. A drive that quietly becomes a different drive between sessions is a character that stopped existing.

Never score this and never surface it during play. It appears in the dossier as the arc: the drive as stated at the start, what it made them do, and what it cost or became. That's the character, and it's the thing that makes the dossier worth reading.

## Believability

**Believable means logical and plausible on its own terms, not realistic.** The user may ask for anything — magic, a genius terrorist operating on a private cosmology, whatever fairy shit arrives. The job is never to refuse the premise; it is to give it an internal law and then obey that law without exception. Madness is believable when it is *consistently* mad: the terrorist's logic must be followable once you accept its first premise, and must never bend for the plot's convenience. An inconsistent world is unbelievable at any level of realism; a consistent one is believable at any level of strangeness.

Every world therefore needs, written down before play:

- **The rules of this world** — what's possible, what isn't, what technology and institutions exist, what people can and can't get away with.
- **Who has power and why.** Most plausibility failures are institutional, not technical: a protagonist doing something no real organisation would permit reads as fake far faster than an implausible gadget.
- **What ordinary life looks like** for someone not in the story. Worlds feel real when the background does.
- **Three things that are true and boring.** Bureaucratic friction, a paperwork requirement, a thing that takes six weeks. These do more for believability than any amount of texture.

Real-world settings: real agencies, geography, and institutions are fine; **people are invented.** Never real living public figures as characters.

## The agent rose

Four builders, run at commission time. In plugin form these are subagents — parallel where
possible, sequential is fine; in plain chat, the same four passes done in sequence. Each
writes to `world/`.

**SETTING** — place, time, institutions, the rules of this world, the power map, ordinary life, the three boring true things. Grounds real settings in fact; grounds invented ones in their own logic. Output: `world/setting.md`.

**CAST** — the people. For each: who they are, what they want, what they know, their voiceprint, and — where relevant — their **cover story held as sincere truth**, with the real allegiance recorded only in the truth file. Populates enough people to fill a life, not just a plot: colleagues, a rival, someone from before, whoever is on the private board. Tiers and dossier shape in `cast.md`. Output: `world/cast/*.md`.

**SITUATION** — what is already in motion before the protagonist arrives, the dormant graph (hand-authored nodes, see `world.md`), and the three starting points below. Output: `world/board.md`, `world/private.md`, `world/dormant.md`, and three candidate openings.

**PLAUSIBILITY** — reads all three outputs and checks coherence: does the power map allow what the situation requires, does the cast fit the setting's constraints, does anything contradict the book's stated rules, is the protagonist's position in the institution actually possible. Reports contradictions; does not fix them itself. This agent is the one that makes strange premises hold.

## Three starting points

The situation agent produces **three openings, and they must be three different kinds of story** — not three flavours of the same one. A useful spread:

- One that starts with **work**: a tasking, an anomaly, something professional and concrete.
- One that starts with **a person**: someone wants something from the protagonist, or has stopped speaking to them.
- One that starts with **the past**: something the protagonist did before the book opens has just surfaced.

Present them short — three or four lines each, no titles that give away their shape. The user picks one. **The other two do not disappear**; they go onto the standing board as live threads with their own clocks, because a world where the unchosen options evaporate is a world with one story in it.

## Leisure and training

The same world serves both, and the difference is only in the after-action:

- **Leisure** — AAR is the story's own reckoning: what was true, what it cost, one observation about the protagonist.
- **Training** — the same, plus explicit tradecraft or analytic feedback: which threads were pulled, which were walked past, what a professional would have asked. The analyst track supports this most directly; the reasoning skills are real.

Ask once at commission which the user wants, or infer it and stay ready to switch. A training career can be played for pleasure and a leisure career can teach; the only thing that changes is how blunt the debrief is.
