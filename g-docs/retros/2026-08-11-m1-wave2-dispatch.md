# Retro: m1-wave2-dispatch — 2026-08-11

## What was done
- Session re-hydrated via /g-resume (briefing written to .claude/reentry.md; ADR-001, Wave-1b carry-overs, owner queue loaded).
- M1 Wave 2 dispatched: 7 agents in one parallel batch per plan (tasks 2, 3, 4, 6, 9, 19, 26).
- 6 of 7 tasks DONE, all uncommitted pending /g-review:
  - Task 2 — GRAPH-4 query headers on verifier-owned sections of templates/cover.md + templates/world/board.md.
  - Task 3 — same GRAPH-4 header on verifier-patched fields of templates/world/private.md + templates/world/dormant.md.
  - Task 4 — verifier-owned "Facts established" section added to templates/world/cast/_dossier.md, zero modality fields (invariant 6 respected).
  - Task 6 — g-docs/nas/rule-registry.md created: 11 rows (5 NAS M1-enforced + 6 Bucket-1), all last_exercised=never / dormant=yes.
  - Task 9 — g-docs/nas/id-namespace-declaration.md created: 6 active namespaces (op, sitting, char, world, thread, node), requires_node vs id-in-place, grep-extractable patterns per GRAPH-11.
  - Task 19 — agents/verifier.md created: 5 ADR-001 checks, Close-block reporting, git-optional enforcement.
- Task 26 BLOCKED (playtest pre-commit proof): check-commit.sh denies every git-commit-shaped Bash command with no repo/cwd scoping, so the `git commit --allow-empty` proof in <playtest-workspace> cannot run from a session. 2/3 done-condition clauses evidenced (no active hooks in playtest repo — .sample only; zero tracked files modified; live campaign untouched). Root cause verified inline by HQ (check-commit.sh:157 is_git_commit on raw command string).
- Plan Progress table updated: Wave 2 `in progress` with full block context and the three owner options (run proof via `!` prefix / accept 2-of-3 met-with-note / scope-fix hook as new task).
- Session closed at owner-signaled context limit before Wave 2 could close; Wave 3 not dispatched.

## Decisions made
- Interrupted-agent handling: tasks 6 and 9 were platform-killed mid-attempt (journal: doc-writer aa86ad63 / aae70632 stop without result 13:05, restart 13:03); both resumed via message per §C interrupted≠FAILED, both returned DONE. Evidence: journal restarts + DONE results.
- Skipped the error-detective/debugger dispatch pair on the task-26 BLOCKED signal: root cause was fully stated by the agent and verified inline by HQ against check-commit.sh source (verify-on-plausibility, not ritual). Evidence: grep of check-commit.sh in-session.
- None else inferred from journal.

## Patterns
### Worked well
- Single-message 7-agent dispatch: all Wave-2 agents started 12:58:31–12:59:30 (journal), no wave split.
- Resume-not-redeploy on platform kills: both interrupted agents advanced to DONE on first resume, no context poisoning, no redeploy needed.
- Absolute paths + forbidden-roots in task-26 prompt: agent touched zero files in the live playtest repo and evidenced it (forecast risk #4 mitigation held).
### Avoid / do differently
- Commit-gate over-breadth: check-commit.sh gates by command shape only, blind to target repo — any legitimate commit in a second repo (playtest sitting-close cadence is a core M1 mechanic) is blocked from session context. Scope-fix candidate; surfaced to owner, not fixed mid-wave.
- Platform kills recurred (2 of 7 agents, same class as Wave 1b's 2–3 kills) — resume worked both times, but ground-truth check before resume (files on disk? git status?) remains mandatory first step.
- Task 6 result block dropped the DONE_CONDITION line (nonstandard block after resume) — claim-check at review, not report-trust (forecast risk #2 discipline).

## Cold-start context
**Branch:** main
**Active milestone:** M1 — The Spine Port (Waves 1a/1b complete; Wave 2 in progress: 6/7 DONE uncommitted + task 26 BLOCKED; Waves 3–6 pending)
**Next up:** Owner clears task 26 (option 1 recommended: `! cd <playtest-workspace> && git commit --allow-empty -m "pre-commit fail-open check"`), then /g-review Wave 2 output, commit, then /g-execute 3
**Key files touched:** cover.md, board.md, private.md, dormant.md, _dossier.md, verifier.md, rule-registry.md, id-namespace-declaration.md, m1-spine-port.md (plan), reentry.md
**Carry-over context:** Playtest campaign LIVE mid-op: <playtest-workspace> — Ren Okafor, Vesper City, op 001 signed and unresolved; playtest repo still zero commits (S1), pre-commit verified fail-open-by-absence (only .sample hooks). Wave 2 output uncommitted — review gate not yet run.

## Journal basis
Session slice (11:54Z clear → close): 7 wave-agent starts · 7 result stops (6 DONE, 1 BLOCKED) · 2 resume restarts · 0 commit · 0 test. Full day: 197 agent · 5 commit · 4 push · 8 session.
