# Round-2 Transcript Audit — Alter-G, op 001, sittings 002 & 004

Re-derivation of the lost transcript-side findings from the surviving evidence (the design
brief, the engine build, and the playtest transcript/truth/world files). This is the
**transcript-side half only** — what the engine said and did during play. Persistence/state
integrity is a separate agent's scope.

**Summary: 6 findings — 3 CONFIRMED, 3 SUSPECTED. By severity: 4 major, 2 minor/conditional.**
No finding here should be assumed to be one of the original 17 by number or wording — this is
a re-derivation from evidence, not a recovered transcript.

---

## T1 — NPC advertises a channel unprompted (register offer at Cassell & Roe)

**Severity:** Major · **Status:** CONFIRMED

**Quote** (sitting 004, Beat 3, `transcript.md:913-917`):

> "Anything else while I've got you? You've a live lodgement as of this morning, so the register's open to you."
>
> Behind her, the register: every dispute, claim and arbitration filed against a Concord-recognised lodgement in this city, indexed by counterparty.

At the point this ships, the player has asked nothing about a register, a lookup, or a
system anyone could query. The clerk names its existence and its present availability
unprompted. Only in the *next* player turn does Ren think to ask "Anything else pending in my
name? Or Vouch's?" (`transcript.md:921-922`) — a question the clerk's own line just taught him
to ask. This is the clerk handing the player the next question rather than answering one
already asked.

**Rule broken:** BRIEF.md §3, invariant 7 — "No coaching in fiction. The world never hints."
— and SKILL.md's restatement, "The world never hints" (`SKILL.md:53-55`). It is also the
concrete case the seed finding class names directly: *NPCs never advertise a channel, but
confirm when asked directly — the player must never be signposted toward the right question.*
That rule does not yet exist in writing anywhere in SKILL.md or BRIEF.md; this beat is
presumably the evidence it was written from.

**Fix direction:** Add the rule explicitly to SKILL.md's player-surface discipline or
`references/operations.md`'s NPC-behaviour guidance: an NPC may confirm the existence and
use of a resource/channel/system when asked directly, but never volunteers it. Applies to
any noise-tier NPC standing in for an institution (clerks, front desks, gate staff), which is
exactly where this failure mode will recur.

---

## T2 — character-voice dispatch terminated by content safeguards, orchestrator fell back to writing the character itself

**Severity:** Major · **Status:** CONFIRMED

**Quote** (sitting 002, before Beat 7, `transcript.md:720-722`):

> ## BEAT 7 — the reciprocal question, third use
>
> *Character-voice dispatch for this beat was terminated by content safeguards; written in the main thread under identical constraints. Logged in design-log.md.*

The beat itself is an unremarkable negotiation exchange (Imogen answering an open question
about recovery terms) — nothing in its content suggests why a safeguard would trip. Whatever
the trigger, the effect is that the physically-isolated character-voice component did not
produce this beat; the orchestrator did, "under identical constraints" by its own account.

**Rule broken:** BRIEF.md §3, invariant 6 — "Information asymmetry is structural... The
component that voices a character must be physically unable to read the truth file" — and
§4.1's component table, which makes this a *hard architectural boundary*, not a discipline
convention. BRIEF.md §7 names exactly this failure mode as risk 1: "Orchestrator discipline
drift — the model forgetting an invariant mid-fiction." When the dispatch is unavailable, the
fallback is currently ad hoc (write it in-thread, claim the same constraints, log a line) —
which is self-certified, not architecturally enforced. Nothing checks that "identical
constraints" actually held.

**Fix direction:** Define a formal fallback protocol for character-voice dispatch failure
(e.g. retry once with a sanitised prompt before falling back; if falling back, run the
resulting beat through the ledger check with an explicit truth-boundary flag; treat the
occurrence as a structural incident logged somewhere more durable than a design-log line, since
it is evidence the isolation boundary can be bypassed under ordinary content, not just
adversarial prompting).

---

## T3 — bullet-brief register breaking continuous-prose voice (recurring, both sittings)

**Severity:** Major · **Status:** CONFIRMED

SKILL.md's Tone section is explicit: "Prose reads continuous, novel-page style... there is no
mechanical segmentation into scene-then-menu chunks with a visible seam between fiction and
interface" (`SKILL.md:355-359`). Multiple beats across both sittings break this by delivering
"Ren's own professional knowledge" as a labelled, bulleted itemisation rather than continuous
narration — reading as a status readout with a visible seam, not a page of the book.

**Quote 1** (sitting 004, Beat 2, `transcript.md:876-882`):

> **Out of fiction, answering the three questions as Ren's own professional knowledge:**
>
> > **The Ferrymen.** Bex is the boss and the word is never used... **The jobs.** There is one. Imogen's is the only paying work on the table... **Cassell & Roe.** A Concord-recognised escrow holder...

**Quote 2** (sitting 004, Beat 6, `transcript.md:1000-1006`):

> **Liquid: 2,140 cred.** No second account. Out this month: Ada's compounds 1,800 (was 1,650 in the spring) · rent 600 · own tabs 120. **2,520 against 2,140, before he spends a cred on the job.**
>
> **Wheels.** Properly: six weeks of Bureau paperwork, so no.

**Quote 3** (sitting 002, Beat 6, `transcript.md:691`):

> Five hands, four days, two-fifty a day: five thousand. Yuki, soft lookups only: twelve hundred. A hauler and a driver who can clear a dock gate without a conversation: nine. Bonded storage for the seventy-two hours the escrow sits: six. Gate money and goodwill: five. Medical contingency, receipted: a thousand. Nine thousand two hundred.

**Rule broken:** SKILL.md Tone section (`SKILL.md:355-359`) — continuous novel-page prose,
no interface seam. This is a recurring register the engine reaches for whenever the content is
logistics/numbers-heavy, in both sittings, independent of which character or mode is speaking.

**Fix direction:** Route "interior competence" content through the same continuous-prose
discipline as dialogue — Ren doing arithmetic can still read as a paragraph of a professional
thinking, not a labelled ledger. Reserve bold-labelled itemisation for cases where a character
is diegetically reading from an actual physical document on-screen (e.g. the packet in Beat 4,
sitting 002, which is legitimately itemised because Ren is physically holding four listed
items).

---

## T4 — ledger-check coverage gap, sitting 002 (unlogged on 8 of ~9 fact-bearing beats)

**Severity:** Major, escalates to Critical if confirmed unchecked · **Status:** SUSPECTED

Sitting 004 logs an explicit "Ledger check" or "Ledger audit" annotation before or after nearly
every beat (Beats 1, 3→4, 4→5, 5→6, 6→7 all carry one — `transcript.md:872, 936, 965, 996,
1017`). Sitting 002, by contrast, carries exactly **one** such annotation in ten beats — before
Beat 5 (`transcript.md:656`: *"Ledger check run before ship: CLEAR. No leak, thread left
open."*) — despite Beats 1, 3, 4, 6, 7, and 8 all being fact-bearing by SKILL.md's own test
("it asserts or implies world facts, delivers intel, or turns on what a character knows"):
Beat 1 is the full briefing and terms; Beat 4 fixes the packet contents and Thread 2 binding to
truth; Beat 6 fixes cost figures and explains the stamp; Beat 8 fixes cyberware/note-discipline
canon binding to `cover.md`. None of these carry a logged check.

**Rule broken:** SKILL.md, "Invoking the ledger: on every fact-bearing beat, before it ships"
(`SKILL.md:481-484`); BRIEF.md §4.1, "Ledger agent pre-ship-checks every fact-bearing beat
against canon and truth." If the checks ran silently and only the log is missing, this is a
transcript-fidelity gap (self-report inaccurate about its own coverage — the seed finding
class 1 pattern). If the checks did not run, six fact-bearing beats shipped unaudited in one
sitting, which is a genuine fairness risk given at least one of those beats (Beat 4) is where
Thread 2 becomes visible and binding.

**Fix direction:** Log a ledger-check line for every fact-bearing beat unconditionally (CLEAR
included, as sitting 004 does), so coverage is auditable from the transcript alone rather than
inferred from its absence. Cross-check design-log.md / session logs (owned by the state-side
audit) to confirm whether the sitting-002 checks ran and were simply unlogged.

---

## T5 — reserved-noun leakage: "clock" used as literal deadline-state language, and the reserved list itself is incomplete

**Severity:** Minor · **Status:** SUSPECTED

**Quote** (sitting 004, Beat 2, `transcript.md:880`, inside the same "out of fiction" block as
T3 quote 1):

> Ren's real clocks are shorter: the crew clock is one day; and eight thousand courses of graft tabs have one sale window worth a damn, and tab day is in eight.

"Clock" here maps 1:1 onto the engine's own vocabulary — `truth.md`'s "Clocks" section and
`board.md`'s per-thread clocks are literally what this sentence is describing, delivered in a
passage the transcript itself labels "out of fiction." It reads as idiomatic English ("racing
the clock") rather than a system-state narration like the SKILL.md worked example ("Truth
silent on X, fixing it now, binding"), which is why this is SUSPECTED rather than CONFIRMED.

Separately, and regardless of this instance: `references/glossary.md`'s "Reserved machinery
vocabulary" list (`glossary.md:61-69`) enumerates Ledger, Canon, Beat, Book, Dossier, Truth,
Transcript — but not **Clock, Thread, Tracker, or Signal**, even though all four are named
engine-internal nouns in BRIEF.md's own data model (§4.2: `board.md` "standing threads... clock,
cost to pull"; `dormant.md` node "signal budget"; `cover.md` "trackers"). The seed finding
class for this audit names exactly these four words as the leakage risk, which suggests the
gap in the reserved list is itself part of what was found.

**Rule broken:** SKILL.md's "Reserved machinery vocabulary" section (`SKILL.md:385-391`) and
`glossary.md:61-74` — incomplete enumeration of the engine's own reserved nouns.

**Fix direction:** Add clock, thread, tracker, and signal to `glossary.md`'s reserved list
(with the same "may still appear in-fiction with a different sense, flagged by the plausibility
pass" carve-out already written for the other seven), and re-audit narration for these words
used in a way that maps directly onto their engine-state meaning.

---

## T6 — "out of fiction" labelling possibly shown to the player

**Severity:** Critical if the label was player-facing; not a finding if it wasn't · **Status:** SUSPECTED (evidence gap, cannot resolve from transcript.md alone)

Sitting 004 Beat 2 and (in a differently-formatted way) sitting 002 Beat 2 both mark a block of
content as delivered outside the fiction:

> **Out of fiction, answering the three questions as Ren's own professional knowledge:**
> [`transcript.md:876`, bold heading, not italicised like the surrounding editorial notes]

> *Ren's own competence delivered as interior assessment — legitimate output, since Ren is a professional and the player is not.*
> [`transcript.md:561`, italicised like every other editorial/design annotation in the file]

These two labels for the same technique are formatted inconsistently — one as an italic
editorial aside (matching every other clearly-non-player-facing annotation like "Ledger check
run before ship: CLEAR"), the other as a bold heading sitting exactly where in-fiction scene
narration otherwise appears. If the bold version was literally sent to the player as chat text,
it is a direct breach of SKILL.md's player-surface discipline: "no status lines, no
working-out-loud between beats. If it isn't fiction, it doesn't ship" (`SKILL.md:380-381`) —
the exact worst-case leak SKILL.md documents from early playtesting (`SKILL.md:365-369`). If it
is only a transcript-authoring convention describing the register of what follows, there is no
violation at all.

**Rule broken (conditional):** SKILL.md player-surface discipline, "Machinery or internal-state
narration" (`SKILL.md:380-381`).

**Fix direction:** Not a fix — a question for the owner. Confirm from the actual session log
(`sessions/002.md`, `sessions/004.md` — state-side, not audited here) or memory of the sitting
whether "Out of fiction, answering..." was literal chat text the player saw, or a transcript
convention only. If the former, this supersedes T3 as the most severe finding in this report.

---

## What I could not check

- **Whether italicised/bold annotations were shown to the player.** `transcript.md` mixes
  three kinds of content with no consistent typographic marker distinguishing them:
  (a) narration/dialogue actually sent to the player (blockquoted), (b) design/audit
  commentary clearly never sent (italicised, third person, past tense — e.g. "Ledger check
  run before ship: CLEAR"), and (c) at least two instances (T6) that read like (b) in
  content but are formatted like a scene heading. I could not resolve this from `transcript.md`
  alone; it needs the session logs or the owner's memory of the sitting.
- **Whether sitting 002's missing ledger-check annotations (T4) reflect skipped checks or an
  unlogged-but-run check.** This requires `design-log.md` or `sessions/002.md`, which are
  explicitly the other agent's scope (persistence/state).
- **Design-log.md itself** — T2's annotation says the safeguard termination was "Logged in
  design-log.md." I did not read that file (state-side); it may already contain the owner's
  own account of T2 with more detail than the transcript carries.
- **Sittings 001 and 003** were read only for context per scope. Several apt-looking candidates
  there (e.g. the prosthetic over-specification at sitting 001, already cited as a *fixed*
  example inside SKILL.md itself) are round-1 material and correctly excluded from this list.
- **Whether truth.md's content ever reached the player surface directly.** I read truth.md as
  instructed to judge fairness of T1 and T4, and found no beat that quotes truth.md language
  verbatim to the player — the packet-contents beat (sitting 002, Beat 4) discloses only what
  truth.md itself marks as "fixed in play... BINDING" and visible in the packet, which is
  correct exposure, not a leak.
