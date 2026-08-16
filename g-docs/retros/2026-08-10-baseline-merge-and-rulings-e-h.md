# Retro — 2026-08-10 — baseline commits, six-pass gate, rulings E–H, ADR-001

## What happened

- Re-derived the lost round-2 finding inventory from playtest evidence: 12 unique findings (T1–T6 transcript, S1–S7 state, T4≡S3), written to `g-docs/playtest/`. The remembered "17" did not survive quote-or-drop.
- Committed everything for the first time in project history: `a5fafa2` scaffold (45 files) → `d13a6c7` M0 engine v0.1.0 → `6f85d07` merge --no-ff → `e91162a` handoff → `c276b5d` rulings + ADR-001. Pushed; spike branch pushed.
- Six review passes on the scaffold commit; every pass found a real defect the previous one missed (personal email, unset git identity, hook contract documented backwards ×3 carriers, undocumented two-sentinel gate, missing alter-g Skill-rule exemption in both agent-preloaded copies).
- Native `.git/hooks/pre-commit` had been broken since Aug 6 — `lib/` never installed, fails closed — silently making ALL commits impossible. Repaired.
- Owner cleared the full decision queue: rulings A–H (see design-log entry "Owner rulings E–H — 10 Aug 2026" and the handoff). ADR-001 (M1 derived-state spine, hybrid) accepted with git-optional amendment.

## Decisions inferred

All decisions were explicit owner rulings this session — none inferred. See design-log.md and ADR-001.

## Patterns

- **Verify the class, not the named files.** Three consecutive passes each missed an unnamed carrier of a defect they were told about in named-file form. The pass that swept by class (exhaustive grep, index-blob diff) closed classes; the passes that checked named files extended the chain.
- **Self-report ≠ behaviour, at every layer.** The engine's session logs misreported ledger coverage (T4/S3); the repo's rule corpus misdescribed its own commit gate; a verify agent asserted fixes absent while reading the wrong file. Same failure shape three layers deep.
- **Wrong premises propagate cheaply.** HQ told three reviewers the repo was public without checking; one escalation (third-party PII) was built entirely on that premise. Verify facts before feeding them to agents — `gh repo view` took two seconds.
- **Fails-closed infrastructure can silently define project history.** The broken pre-commit hook is a plausible partial cause of "zero commits anywhere." When a repo has surprising absence-of-activity, check the gates before assuming discipline failure.

## Avoid / do differently

- Absolute paths in every agent prompt; forbid out-of-scope roots explicitly (two BRIEF.md files → false HOLD). Memory: `absolute-paths-in-agent-prompts`.
- Claim-check HOLD verdicts as hard as PASSes — refute against index blobs (`git show :path`).
- Sentinel writes and the gated `git commit` must be separate Bash calls — PreToolUse inspects before the compound command runs, so an in-line sentinel write never happens.
- PowerShell here-strings don't work in the Bash tool — use a message file for multi-line commits.
- The 5 G-Forge rule-file fixes are local to this repo's installed copies; `/g-update` will revert them unless pushed upstream to the plugin. Queued task, not optional.

## Cold-start context

- `main` at `c276b5d`, clean, pushed. Spike merged and retired (worktree can be removed). Repo is PRIVATE (verified via API — do not re-assert public).
- ADR-001 accepted: `g-docs/decisions/001-m1-derived-state-spine.md`. First task next session: verify its claims against the corpus (Close-block shape, canon delta shape, template sections) — §C decision hygiene; the deliberation agent read those files, HQ did not.
- Then: `/g-roadmap` restructure (M1 = spine port + Bucket-2 acceptance criteria; M8 = NAS proposal-tier; M0 closes) → `/g-plan` Bucket-1 fix wave (rulings E, F, A corpus edits + T5, S4, S7) → Tier-3 round 3 on op 001, dirty continuity per ruling H.
- Playtest campaign live mid-op: Ren Okafor, Vesper City, op 001 signed and unresolved, afternoon of the 9th unplayed. Playtest repo still zero commits — init git there before round 3, and check it for the same broken pre-commit `lib/` install.
- `.claude/review-holds` = 5 (feeds rework-rate telemetry; `/g-telemetry` resets on stable).
