# Retro — M0 fix wave, Tier-3 round 2, and the NAS pivot

> Date: 2026-08-09 · Branch: main + spike/m0-one-shot · Milestone: M0

## What happened

- **`/g-resume`** re-hydrated from the handoff; no retros or ADRs existed yet (first retro is this one).
- **Playtest 0.0 closed** — owner delivered a full both-sides transcript plus a dev handoff for sitting 001. Five findings, all refinements.
- **`/g-plan`** decomposed two finding batches (Tier-3 round-1 classes A–E + playtest-0.0 findings 1–5) into 11 tasks, 3 waves, 10 dispatches. Forecast: complexity 6/10, miss-risk 35% (cold-start).
- **`/g-execute`** ran all three waves. 10/10 dispatches returned DONE, first attempt, no FAILED, no BLOCKED, no retries.
- **`/g-review`** delta pass returned HOLD — 2 major, 3 minor. Fixed inline by HQ; fresh verify agent returned MERGE READY, zero blocking.
- **Tier-3 round 2** — owner played sittings 002 and 004 (003 was a dev/handoff sitting). Round did **not** come back clean: 3 findings logged live, 14 more from a transcript audit. Sentinel withheld; spike unmerged.
- **G-Roles extension** built and tested — SessionStart identity gate (GitHub login → workload), with a g-forge bootstrap check for collaborators who don't have the plugin.
- **NAS spec** (Francesco's Narrative Architecture System, v0.12) read and assessed; M8 added to the roadmap, then reconsidered mid-session — see decisions.

## Decisions inferred

1. **M0 is a success, not a quarantined spike.** Exit criterion was one sitting played with findings logged; owner played three, had fun, and closed each at the natural break. The corpus carries forward. Anchoring premortem is retired — the corpus now has playtest evidence, not just a one-shot's output.
2. **Reserved-vocabulary policy: permit-and-flag.** Machinery nouns are banned as *engine-state language* on the player surface; in-fiction reuse is allowed and flagged at commission. Rationale: the playtest's ledger/book collision produced the campaign's best material — a strict rename rule would have deleted it.
3. **NAS moves earlier, split by epistemic tier.** Adopt what NAS's own register marks `structural | invariant` (derived views over authored documents; deltas-only with no authored state snapshots) into M1 persistence now; defer proposal-tier material (facets, valence, world-agent, modality) to the joint milestone. This removes the moving-spec coupling risk without deferring the fix.
4. **Native tools over g-forge where superior** — owner is planning a g-forge refresh and wants the substitutions logged as learnings.
5. **Two-sided ledger rule — still open.** Proposed: NPCs may confirm a channel when asked, never advertise it. Awaiting owner ruling.

## Patterns

- **Every defect that reached the record layer stayed invisible to the player.** Twenty-four beats, zero contradictions shipped, one caught pre-ship. The fiction layer is doing its job; the filing layer is not.
- **Single-use agents held perfectly** — 10 dispatches, 10 DONE, no context poisoning, no retries. Pinning shared identifiers in the specs (`Reserved machinery vocabulary`, `## What they will not say`) let dependent tasks run in parallel waves instead of serially; that trick is worth keeping.
- **Delta review caught what agents self-reported as met.** Two majors survived ten green agent reports — one was a substance change the agent believed was a reframe. Agent self-attestation is not evidence; the review gate earned its slot.
- **The engine's self-report diverged from its behaviour, twice** (ledger coverage claimed complete while it stopped firing after beat 7; an adverse ruling logged as fixed-in-the-player's-favour). This is the pattern to watch — every other finding was caught by auditing the transcript, and for unaudited sittings those logs are the only evidence there is.

## Avoid / do differently

- **Don't trust a session log's component-coverage claim without the transcript.** Both self-report divergences were in session logs written by the engine about itself.
- **Don't let a "positive reframe" instruction delete an imperative.** The invariant-3 major came from an agent reframing tone and dropping "Never refuse an approach" — specs that reword invariants must quote the clause that has to survive verbatim.
- **The playtest workspace has zero git commits.** Append-only canon is currently a claim, not a property. Initialise real commits before the next round or the invariant is unenforceable.

## Cold-start context

- Spike worktree `.worktrees/m0-one-shot` — fix wave applied and verified MERGE READY, but **sentinel deliberately withheld** because Tier-3 round 2 was not clean. Nothing is committed anywhere; the commit gate is armed and correct.
- `.claude/review-holds` = 2. Review records: `code-lead-2026-08-09.md`, `code-lead-verify-2026-08-09.md`.
- Playtest campaign is live and mid-op at `<playtest-workspace>` — Ren Okafor, Vesper City, op 001 signed and unresolved, afternoon of the 9th unplayed.
- The 17 round-2 findings are triaged in task #5; the full evidence-based analysis exists only in this session's transcript and must be re-derived or re-read from the playtest files if needed.
