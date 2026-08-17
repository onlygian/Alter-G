# Retro: alter-g-public-release — 2026-08-17

## What was done
- Prepared the repository for public release and audited it first. Three blockers were found before anything was pushed: the `vendor/nas` submodule pointed at a private repository shipping no LICENSE, nine documents under `g-docs/nas/` were a third party's writing sent privately, and `SESSION-CAPTURE.md` carried employment history and a mental-health line and had been tracked since the second commit.
- Obtained the NAS author's clearance. He added an MIT LICENSE (`Copyright (c) 2026 Francesco Di Ruscio`), made `FreysoftIT/nas` public, and consented to publishing the seam correspondence. Verified independently through the GitHub API rather than taken on the message alone.
- Shipped `github.com/onlygian/Alter-G` (MIT, public, 75 files, root commit `eec4148`) as a fresh-history repository rather than a `filter-repo` rewrite, so the personal file never existed in the public repo instead of being stripped from it.
- Split the G-Forge development scaffolding out of the release: `.claude/` and `G-RULES.md` gitignored, `CLAUDE.md`'s two `@`-includes removed there and replaced with a pointer to `onlygian/G-Forge`. 38 files dropped from the published tree.
- Rewrote `README.md` for a reader with no context: invariants in plain language, an explicit ownership split, install and run instructions, and an evidence section linking both playtest audits and naming the T2 safeguard-terminated voice dispatch.
- Closed the documentation gate's findings across three rounds, then mirrored the same content fixes back into the development repo (`88ac58c`).

## Decisions made
- Fresh-history repository chosen over `git filter-repo` (Alter-G root commit `eec4148` has no parent; `SESSION-CAPTURE.md` appears in no commit). A rewrite would have left the old objects reachable by SHA on the previously-pushed remote.
- Submodule pin held at `8f56083` rather than advanced to a licensed commit. The M1 gap analysis in `g-docs/nas/nas-requirements.md` is written against that exact version; moving the pin would invalidate it. The licence and pre-alpha status were documented as upstream properties instead.
- G-Forge gitignored rather than forked into the release (`.gitignore:43-47`). Nothing in the engine depends on it, and a fork would have created a sync burden against `onlygian/G-Forge`.
- Tier 3 recorded as not-applicable for the release changeset. The plugin surface was byte-identical to the reviewed baseline apart from one removed parenthetical, and the real round-3 gate was already in flight in the live campaign with sitting 006 open.
- Alter-G designated the development home; G-Heroes to be archived.

## Patterns
### Worked well
- Verifying a collaborator's claims against ground truth before acting on them. Every point of the NAS clearance was confirmed through the GitHub API, and every one held.
- Gate scoping, once corrected. A code gate given named files, a baseline declared already-reviewed and off-limits, exact commands, expected output and a tool-call target returned in 4 tool calls with zero findings; the same work unscoped ran 20 minutes before being killed. Reproduced twice.
- Mechanical verification over inference for counts. A direct `cmp` across all 19 changed files produced the divergence figure that two prior estimates had got wrong.

### Avoid / do differently
- Asserting a third party's licence or self-description from the upstream page instead of the vendored artifact at its pinned commit. `README.md` claimed NAS was MIT three times while pin `8f56083` contained no LICENSE at all. A naive case-insensitive `MIT` grep appears to confirm it and is false-hitting inside *committed*, *omitted*, *emitted*.
- Sweeping absolute paths with one path shape. Four exist on this platform (drive-letter backslash, drive-letter forward-slash, MSYS `/d/...`, WSL `/mnt/...`); the MSYS form survived the first sweep and reached the documentation gate.
- Escalating a changeset to a heavier gate than its content warrants. Three string edits triggered a full code gate; the review surface was one comment line and two JSON name fields.
- Editing a file while a review agent is reading it. The handoff correction had to wait for the doc gate to return to avoid invalidating its verdict.

## Cold-start context
**Branch:** main
**Active milestone:** M1 — The Spine Port (🔄 In progress; Waves 1a/1b/2/3/4/5 closed, Wave 6 remaining)
**Next up:** Tier-3 round 3 = Wave 6, still M1's last open item. Sitting 006 is OPEN in the live campaign; its Close block is empty, so there is no verdict yet and the README says so
**Key files touched:** README.md, CLAUDE.md, LICENSE, plugin.json, marketplace.json, verifier.md, design-log.md, ROADMAP.md, nas/README.md, round-2-state-audit.md, m1-round-3-test-plan.md, m0-tier3-fix-wave.md, m1-spine-port.md, and four retros
**Carry-over context:** Alter-G is the development home at `eec4148`, clean and level with origin/main. G-Heroes is archived at `88ac58c`. `todo.md` row 7 (commit-gate repo scoping) is now three-for-three and blocks any commit made outside the session's own repository. Agent memory and the observer journal were copied into Alter-G before archival; both are gitignored there, so they exist as a single unversioned on-disk copy.

## Journal basis
59 agent · 6 session · 1 commit · 1 push · 1 destructive · 1 test (69 events, 2026-08-16 and 2026-08-17). The commit and push counts undercount the session: the release commits were made in a second repository and via the `!` prefix, which the observer does not journal — the same session-scoping limit as `todo.md` row 7.
