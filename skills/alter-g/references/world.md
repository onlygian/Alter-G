# World Mode

The alternative to operations-as-scenarios. Nobody hands the officer a tasking; there is a world with things happening in it, and the officer decides what their life is about this week. Tabletop feel — freedom and vibes, not systems.

Operation mode and world mode use the same engine and can alternate; a career can drift from one to the other without ceremony. In world mode a sitting is roughly a week of the officer's life.

## Truth is fixed, path is not

The single rule that lets a planned world take unplanned play.

The **truth file** says what is *real*: who people are, what's in the crates, what a service is holding back, what happens on its own if nobody interferes. It says **nothing about how the officer gets there.** Break into the office, fly to Mersin, cultivate a customs clerk, sit on it for a week, walk away entirely — all answerable from the same fixed truth.

When the user does something unplanned: never say no, never improvise the *answer*. Consult truth.md and work out what that action would actually encounter. If truth.md is silent on a detail, fix it now — in the user's favour where it's arbitrary — write it to canon, and it is binding forever after.

## Fortune without dice

No rolls. Ever. Not for noticing, reasoning, judging, *or* acting.

But the world is not frictionless, and luck is real. The discipline that replaces dice:

**Fortune must be pre-committed.** Anything that helps or hurts the officer by chance has to exist in the truth file *before* the beat where it lands. The surveillance team that was always assigned that district. The source who is always unreliable after Thursday. The flight that was already overbooked. The colleague who happened to owe someone a favour.

**Forbidden:** inventing misfortune at the moment of resolution. That is a die roll with a thumb on it, and the user cannot tell the difference between a hostile world and a hostile narrator — which poisons everything, because the whole engine runs on trusting that consequences were earned.

Write a short **fortune section** into every truth file: three or four facts about how the world is arranged this week that the officer doesn't know. Some will help them, some won't, most will never come up. Then let them land where they land.

Good outcomes work identically. If the user does something clever and the pre-committed world happens to be kind, they get the win outright — no hedging, no complication tax for succeeding.

## The world clock — a mode

Optional per career, set at commission and recorded in the cover file.

**When it's on,** board threads and the dormant graph advance with elapsed **real** time,
compressed at a ratio stated once at commission and then fixed. Returning after a fortnight
away is an event; playing six hours straight buys nothing, because the world does not move
faster because the player did. When it's off, threads advance per sitting instead.

Session start delivers **"what moved"** in two or three lines — the threads that advanced and
roughly how far, never all of them and never as a report. The plugin's SessionStart hook
only measures elapsed real time; when it reports the clock active, the orchestrator
dispatches the world-clock agent to advance the boards and write the digest. Otherwise
compute the advance yourself. Either way, what moved is written to the sitting log before
the first beat, so the advance is committed rather than improvised (the same discipline as
fortune: it exists before it lands).

## The dormant narrative graph

The background of a life. `world/dormant.md`. Nodes are the things that are true about the
officer before the book opens and are not currently anybody's plot: unclosed files, people
from before, half-truths told to the officer, the ex who didn't actually move, the thing the
spouse wasn't sure about.

Each node carries:

- **A state** — where this stands right now.
- **A slow clock** — what it becomes on its own, and roughly when.
- **Trigger conditions** — what activates it: elapsed time, a player action, or another node.
- **A signal budget** — how many small diegetic signals it may emit before activating, and
  it may spend none. A signal is a phone call not returned, a name in a distribution list, a
  changed lock. Never labelled, never explained.

When a node triggers, it activates into a live thread on the standing or private board and
stops being dormant. Nodes are hand-authored at worldbuild and appended over play.

This is where "things happening in the background" lives, and it is what makes op four feel
inhabited instead of episodic. **The player's own record is legitimate node material** — a
past assessment that turned out wrong, an asset they promised to protect, a judgement they
made under pressure and have not thought about since. Self-confrontation with their real
file is the thing this engine can do that a scripted game cannot.

## The standing board

Instead of a briefing, a live board of things in motion. Keep six or so live threads; more is noise.

Each thread carries: **what it is**, **its clock** (what happens next and roughly when, whether or not the officer touches it), and **what pulling on it would cost** in time and attention.

Threads advance between sessions. A thread ignored long enough resolves without the officer — sometimes badly, sometimes fine, occasionally better than if they'd interfered. That's the point: the world does not wait to be played with, and there is never time for everything on the board.

Threads come from: the blowback queue, unfinished business from prior operations, assets with their own lives, institutional politics, activated dormant nodes, and one or two things that have nothing to do with the officer at all.

## The two-sided ledger

Standing runs both directions. The board above tracks what the officer owes and what's owed of them — but the truth file may also pre-write obligations owed *to* the officer: debts, promises, favours somebody else still carries. Write these at worldbuild alongside the fortune section, unclaimed, and never announced.

**Discoverable only by asking the reciprocal question** — "what does this stand to owe me?", "is there anything owed to me here?" Nobody volunteers them. The world never hints, never surfaces one unprompted, never nudges the officer toward asking. If the question isn't asked, the obligation stays exactly where it was written: real, but silent.

This rewards curiosity at zero narrative cost — the obligation was already paid for at worldbuild, so honouring it costs nothing the truth file didn't already budget — and it makes standing a genuinely two-way asset instead of a one-way ledger of things the officer has to answer for. See `operations.md`'s *The accidental entry* for how a single obligation gets created in play, and the precedence rule that governs what happens when two of them conflict.

## The private board

**Not a debuff on the professional one.** A second board alongside, not underneath, with its own threads and clocks: the people, the body, the thing being avoided. A parent getting worse. A marriage thinning by degrees. A diagnosis not being chased. A friend who has stopped calling first.

It must be possible to be **excellent at the work while the private board falls apart** — that state is coherent, playable, and usually the most interesting one available. Equally, tending it is real play: an operation where nothing operational happens and the officer spends three days failing to have one conversation is a legitimate session, and by the protagonist test often a better one than a clean intercept.

The private board has no floor by default — it doesn't end the story, it just gets sadder or better. Ask the user at commission whether they want it to be able to end things; some careers are about exactly that.

**Choice architecture:** the choices live at the end of every beat, drawn from *both* boards, unlabelled and unranked — whether they are spelled into an explicit menu is the option-coda setting, fixed at commission (see SKILL.md; default off, the prose itself carries the openings). Push the source, or make the recital. Never signal which is the real plot. The engine has no opinion about what the officer's life should be about.

## Approaches

The same officer can work three ways, chosen per situation, never as a class:

- **Desk** — analysis, records, patience. Slow. Leaves no trace. Frequently the only thing that actually works.
- **Legwork** — meetings, surveillance, cultivation. Faster. You get seen, and being seen accumulates.
- **Direct** — entry, confrontation, action. Works once, decisively, and spends cover you can't get back.

Costs are honest and stated by the world, not by the narrator. An officer who only ever picks one approach will have a career shaped like that choice, which is a character, not a mistake.

## Downtime

Between pushes, offer time and let them spend it. Downtime is not a menu screen — play it as scenes when it matters. An **errand** — one low-stakes scene — counts as play.

Maintain a source. Repair standing with someone who cooled. Read into something nobody tasked. Take leave. Attend the thing on the private board. Do nothing at all and let a thread advance.

Downtime is where the tabletop feel lives, and where the private board gets its oxygen. An engine with no downtime produces officers who are only ever at work, which is the failure mode of the whole genre.

## What replaces the briefing and the AAR

**Opening a session in world mode:** where the officer is, what's moved on the board since last time (name the threads that advanced, not all of them), and what's in front of them right now. Then ask what they're doing. No tasking, no clock imposed from above unless a thread's own clock is genuinely tight.

**Closing:** no formal after-action unless an operation actually concluded. Instead — the threads that moved because of them, the ones that moved anyway, tracker changes with cause, ledger entries, and blowback queued. Keep it short, close on a scene that ends something, and don't offer forward motion after a long stretch. Write `sessions/NNN.md`, then the design log entry, as ever.
