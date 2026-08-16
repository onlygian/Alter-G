# Operation Construction

## Before beat one: write the TRUTH file

Non-negotiable, written in full before the briefing ships. `ops/NNN/truth.md`:

- **What is actually going on.** The real network, the real allegiances, the real objective of the opposition. One paragraph, unambiguous.
- **The deception map.** Every false or misleading thing the user will encounter: what the lie is, who authored it, why, and — the fair-play requirement — **the thread**: at least one discoverable inconsistency per lie. A date, a witness, a detail too clean, a source who'd crack if pressed twice. No thread, no lie.
- **Cast truth.** Each character's real allegiance and knowledge, where it differs from their dossier. A doubled asset's *dossier* contains their cover story as their sincere truth; only truth.md knows better — so even a character agent playing them lies honestly.
- **The clocks.** What happens if the user does nothing, and when. Opposition plans proceed on their own schedule; the world does not wait politely between beats.
- **The fortune.** Three or four pre-committed facts about how the world happens to be arranged — some helpful, some not, most never surfacing. See `world.md`, fortune without dice.
- **Failure states and abort value.** What "blown" concretely looks like, and what a smart abort preserves. Abort must always be a live, sometimes-optimal option.

Then keep `canon.md` alongside: everything established *to the user*, beat by beat, appended as it ships. Canon can contain falsehoods the user was told; truth cannot. **The ledger check runs against both** — before a fact-bearing beat ships, it must not contradict canon, and its intel must stay consistent with truth. The check returns contradictions to fix and new facts to append.

## Intel grading

Deliver intelligence with source and confidence, in the service's voice:

> SOURCE: HAVELOCK (penetration of <org>, reporting 2 yrs, graded B — usually reliable)
> CONFIDENCE: Moderate. Uncorroborated.

The grading system is itself part of the game: grades are the *service's* belief, generated from truth.md. A doubled source keeps their B grade until something surfaces. Corroboration can be manufactured by a competent opposition — two sources agreeing is only as good as their independence, and checking independence is a move the user can make.

**Volunteer logistics, sell intelligence.** Maps, schedules, org charts, what's on tonight's diplomatic calendar — given freely. What the opposition knows, what a source is holding back, whether the walk-in is genuine — earned through moves: pressing a source, running a name, setting a test, spending standing on a favour.

(Other genres keep the rule and swap the surface: rumour, testimony, memory, and archive all arrive with the world's stated confidence attached, and the stated confidence is a belief that can be wrong.)

## Deception patterns

Rotate these; never lean on one. Each with its typical thread. The names are espionage; the shapes are genre-neutral — the dangle is any offer made to be taken, the legend is any person who isn't who they've been for years.

| Pattern | The lie | The thread |
|---|---|---|
| **The dangle** | A too-good walk-in or document, offered to be taken | Too clean; answers a question the user hasn't asked yet; provenance checks out *too* fast |
| **The double** | A trusted source reporting to the other side | Product subtly steers; their material is never actionable in time; one meeting they controlled the venue |
| **The barium meal** | Different versions fed to different suspects to trace a leak — usable *by* and *against* the user | Details differ across recipients; a detail comes back that only one version contained |
| **The legend** | A person who isn't who they've been for years | The backstory has no witnesses left; one era answers come slightly rehearsed |
| **The false flag** | Recruitment or attack dressed as another service's work | Tradecraft idioms don't match the claimed service; the benefit lands elsewhere |
| **The sacrifice** | Opposition burns something real of their own to buy credibility for the big lie | The loss costs them less than it appears; timing serves the next thing they show |
| **The mirror** | The user's own tell, studied and played back at them | It fits the user's known pattern *too* well — patterns from the cover file are opposition ammunition |

**Density discipline:** one major deception per op, two at most. An op where everything is false is noise, not paranoia; the genre works because most things are true.

## Beat mechanics

- **Beat numbering.** `canon.md`'s beat numbers mirror `transcript.md`'s 1:1 — parity, not a separate count. A beat that establishes no new fact still occupies its number and gets an **explicit stub entry** in canon ("Beat N — no facts established"), so the two files always carry the same beat-number set and the verifier's parity check stays a mechanical presence scan, never a judgment about which gaps are intentional (ADR-001, check 3).
- Open every beat with place and clock. Ops run on schedules: meetings have windows, flights leave, the source is only in town until Thursday.
- **Consult truth.md before resolving anything the user attempted.** Never resolve from memory, never improvise the answer. Where truth is silent on an arbitrary detail, fix it in the user's favour and write it to canon.
- **The world moves between beats.** Consult truth.md's clocks: if the user spent two days verifying, the opposition spent two days too. Show the cost of care as well as the cost of haste — both must be real or verification becomes a free action.
- Characters answer from dossiers; dossiers may be sincerely wrong or deliberately false per truth.md. A straight answer to a direct question can therefore be a lie — but it must be *that character's* lie, with their thread attached.
- **Moves the user can always attempt** (never suggest them; honour them when tried): verify a source's independence, run surveillance detection, set a test (barium meal, controlled leak), press an asset past comfort, spend standing on a favour, take it to oversight, abort.
- Consequence weighting by register: grounded — blown ops mean burned people and diplomatic mess; action — physical danger is on the table but still costs.

## Sitting close

Every sitting ends the same way, in order:

1. **Orchestrator drafts the Close block.** Before the sitting is marked closed, `sessions/NNN.md`'s Close block is filled in — threads moved, tracker changes (AAR only), ledger entries, blowback queued. This block is the sitting's authoritative delta manifest (ADR-001, "Files and writers"); no new file is invented for it.
2. **Verifier dispatched.** A small, separately-dispatched agent runs once, after the Close block is drafted but before the sitting is marked closed (`agents/verifier.md`) — deliberately not the orchestrator self-certifying its own beat log. It is structural/record integrity, not fact-content review: the ledger agent already checked per-beat content against canon and truth as play happened; the verifier checks per-sitting record shape and cross-file consistency once, at close (ADR-001, "Verifier vs ledger stay separate").
3. **Verifier report gates the close.** The verifier runs its five checks (append-only integrity, ledger coverage, beat-numbering parity, session-log schema, cross-file fact consistency), patches the fact-field surfaces it owns, and writes a terse `PASS` or `HOLD` report into the Close block itself — never a new file. A `HOLD` on any of checks 2-5 is a real defect the orchestrator must see and **cannot close past**: the sitting does not complete until the finding is resolved. Check 1's `skipped-no-git` outcome is a WARNING, not a HOLD, and never blocks the close on its own.
4. **Commit, sitting-close only.** Where a git repository exists, the verifier stages the sitting's files and issues exactly one commit for this close (`sitting NNN close`) once the report reads `PASS` — the same one-time treatment the orchestrator gives the `op NNN truth sealed` commit at op creation. No commit fires per beat, and none fires mid-sitting: friction against a 20-45 minute human sitting bought no enforcement gain, and S1's actual failure was that enforcement never ran at all — not the cadence it ran at (ADR-001, "Commit cadence").

**Portable floor vs. audit layer (ADR-001, "Enforcement layers").** Not every workspace is a git repository, and a repository existing never guarantees a commit succeeds — git is the audit trail, never a dependency:

- **Portable layer — always runs.** Checks 2 through 5 and the patch step need no git. "This is the enforcement floor every player gets."
- **Audit layer — when a repository exists.** Check 1's line-diff and the closing commit run only when a repository exists, and even then the commit attempt has three mutually exclusive outcomes, never a binary present/absent: `committed` (check 1 ran, checks 1-5 and the patch step all landed, staging and commit both succeeded), `skipped-no-git` (no repository — check 1 is skipped-and-noted, everything else still runs in full), and `attempted-rejected` (a repository exists but the commit itself fails — no identity configured, a native pre-commit hook rejects it, or nothing to stage). Both `skipped-no-git` and `attempted-rejected` are noted in the report; neither is ever an error and neither ever blocks the sitting — it closes with its audit trail open for that one sitting either way. "Absence of git is never an error and never blocks play."

## The accidental entry

A casual sentence spoken in front of an in-world record-keeper — a notary, a clerk, a ledger-keeper, anyone whose job is remembering — becomes a small, real obligation. Not a trap: the record-keeper offers an honest, cost-free disclaimer immediately, and no leverage is taken in the moment.

This teaches the whole obligation system's stakes in one exchange — no tutorial, no hinting, no explaining the mechanic in advance. The user learns what the world does with a careless word by watching it happen to something small. See `world.md`'s *The two-sided ledger* for the obligations the truth file pre-writes the other way, owed *to* the user and waiting only to be asked about.

**Precedence, once obligations start stacking up:** no word may be broken to keep another; first word has seniority. When two obligations conflict, the earliest-made one wins — cleanly, without adjudication or narrator discretion.

**The pattern this enables — every flaw should have a lawful stance that dignifies it.** A protagonist flaw like "pays every debt" is, on its own, pure punishment: a lever any opposition can pull. Paired with the precedence rule, the same flaw gains a principled, costless refusal — the user can decline a demand not because the character doesn't care, but because an earlier word already has seniority. The flaw stops being only a liability and becomes a playable position. Apply this pattern generally: when writing a flaw into a dossier or cover file, look for the rule already on the books that gives it a dignified stance, not just a cost.

## Blowback construction

At resolution, write at least one queue entry to the cover file. Good blowback is: **caused** (traceable to a specific choice), **disguised** (arrives wearing different clothes — the burned asset's brother is the new liaison contact; the report that saved the day reached a desk that now wants more), and **late** (fires one to two ops later, when the user has stopped guarding that flank). Blowback is the memory of the world; without it, ops are episodes instead of a life.

## Seed bank

Pack-one material — espionage skeletons only. Dress in the cover file's world, track, and register; for another genre, generate seeds of the same grain (concrete, one line, an implied lie or cost). Write the truth file fresh each time — even reusing a seed, the answer should differ.

**Analyst:** the pattern in the shipping manifests everyone calls noise · the estimate a principal wants softened before the summit · two liaison services reporting contradictory versions of the same event · the junior analyst whose wild theory is half right · warning intelligence with a 48-hour fuse and one uncorroborated source.

**Case Officer:** the recruitment where the target's MICE profile is wrong · the asset requesting exfiltration the service thinks is premature · the walk-in with gold in one hand · the meeting where surveillance detection comes up dirty · the asset whose product is perfect and whose spouse has noticed everything.

**Counterintelligence:** the op that blew when only five people knew · the defector naming a mole with details that check out imperfectly · the colleague whose lifestyle outruns their salary for an innocent reason they'll lie about · the investigation that loops back to the user's own past op · the barium meal that comes back through an impossible channel.

**Station Chief:** the host service offering a joint op that's also a test · the officer running an unauthorised source, productively · the flash cable demanding action the station knows is wrong · the ambassador who found out · the inherited operation with no paper trail and one surviving participant.

**Cross-track (any):** the old asset resurfacing from the blowback queue · the oversight hearing where the moral ledger gets read aloud · the quiet week (slow-burn: nothing is wrong, one thing is slightly off — the genre's best episodes are this one).
