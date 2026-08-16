# Retro: roadmap-rev3-nas-seam — 2026-08-11

## What was done

- Verified ADR-001 against the corpus per the §C decision-hygiene handoff task: 5 claims held, 1 drifted (the truth.md writer row misattributed invariant-3 fixes to truth.md; corpus sends them to canon.md). ADR amended twice (commit 9bee219; second amendment in e7ee351).
- Committed the prior session's retro after its doc gate returned DOCS READY (commit 7d7b16c).
- Restructured the roadmap to rev 3, owner-approved through three presented revisions (commit e7ee351): M0 closed ✅ as success (v0.1.0 shipped baseline), M1 rewritten as "The Spine Port" (v0.2.0), M2 gains the joint-ADR seam contract, M8 renamed "NAS Seam" with the delete-NAS test as acceptance criterion, versions cascade to 0.9.0.
- Received, verified, and answered Francesco's seam proposal: NAS-repo digest agent verified every proposal claim against the actual v0.17 spec; outbound response drafted and delivered to owner (`g-docs/nas/seam-response-2026-08-10.md`) — accepts the three structural items with the invariant-6 constraint (read-modality records truth-side only), draws the line at three, demands a worked `rules_excluded` example and register-citations-with-live-edition-checks.
- Survived a DOCS HOLD round: 6 blocking findings fixed — rulings A–D promoted verbatim into design-log.md from the retired handoff (durable record), ADR-001 amendment (2) bounding GRAPH-4/MODAL-1 adoption, ruling B re-quoted in full everywhere, `.claude/g-roles.properties` reseamed from the rejected canon-layer framing to advisory-seam, M1.md milestone file filled, todo ledger opened.
- Received Francesco's second drop (v0.12→v0.17 delta note, inbound ADR-002 draft, duplicate proposal): duplicate discarded by hash, both new docs archived under `g-docs/nas/`, roadmap touched up (ADR-002 named as unsigned input in M2; M8 premortem high→med, addressing frozen vs content moving).
- Francesco confirmed the 3-vs-10 catch same session (relayed via owner, 2026-08-11): ADR-002 §2 superseded on his side — drafted pre-agreement, never revised, "same class as the SOFTWARE.md drift in my own ledger"; demands 1 and 2 both accepted, his fixes timed to our requirements dossier. Recorded in `g-docs/nas/seam-note-2026-08-11-francesco-ack.md`; archive banner added to the inbound ADR-002 copy.

## Decisions made

- Owner rejected the original "implement then bin" M8 shape mid-planning; rev 2 split contract from build; Francesco's proposal (beside-not-underneath) then superseded both — rev 3 adopted the advisory-service shape (evidence: three roadmap revisions presented before approval, e7ee351).
- Owner directed requirements-first posture toward NAS: Alter-G states demands, NAS is measured against them — `g-docs/nas/nas-requirements.md` leads M1 before template shapes freeze (evidence: rev-2/rev-3 M1 scope, e7ee351).
- Inbound ADR-002 draft explicitly NOT signed: it predates our response, and its §2 adoption table (10 rule clusters) exceeds the proposal's own line-at-three. Its author confirmed §2 superseded on 2026-08-11 (line-at-three stands); the draft remains M2 joint-ADR input, negotiated from our requirements dossier (evidence: roadmap M2 scope line, seam-note-2026-08-11-francesco-ack.md).
- Mixed-commit gating exercised as designed: `.claude/g-roles.properties` classifies code (fallthrough → CODE), so the rev-3 commit ran both gates and stamped both sentinels to one tree (evidence: e7ee351 commit message, code-lead + doc-reviewer records).

## Patterns

### Worked well

- Fresh-session §C hygiene loop closed: the handed-off "verify ADR-001" task ran first and caught a real drift the deliberation agent's context had confabulated (9bee219).
- Doc gate caught 6 real blocking findings on the roadmap rewrite — including near-loss of the rulings A–D record — before commit; claim-check-the-HOLD discipline confirmed all 6 against sources before fixing.
- Background review agents overlapped with owner conversation throughout; no serialization stalls.

### Avoid / do differently

- Handoff rewrites can destroy the only copy of decision records: rulings A–D lived solely in the old handoff text and were recovered from git (`c276b5d`). Promote decisions to design-log/ADRs at the moment they're made; the handoff is transient by design.
- PowerShell 5.1 splits native-command args on embedded double quotes even inside single-quoted here-strings — the rev-3 commit failed until routed through `git commit -F <message file>`. Both multi-line-message routes (PS here-string, Bash heredoc) are now known-bad; always use a message file (memory: `commit-messages-via-file`).
- Sentinel writes and the gated `git commit` must be separate tool calls — PreToolUse inspects the command before the compound runs (re-observed this session; already in the 2026-08-10 retro).
- External summary docs drift from their sources — Francesco's proposal glossed a spec field ("whose knowledge" vs "scope (whose record)") and his repo's own manifest lagged its spec by two versions. Verify inbound claims against primary sources before answering; the digest agent did, and the response cited the discrepancies.
- Never round-trip file content through PowerShell 5.1 strings: a Get-Content/Set-Content handoff splice double-encoded g-docs/ROADMAP.md (Get-Content without -Encoding reads UTF-8 as ANSI; re-writing as UTF-8 bakes the mojibake in — 71 corrupted lines, caught by the session-end doc gate). File surgery goes through Write/Edit tools only; the shell touches files for git and hashing, never content.

## Cold-start context

**Branch:** main
**Active milestone:** M1 — The Spine Port (⬜ not started; M0 closed ✅ 2026-08-10)
**Next up:** /g-plan M1 — wave the Spine Port scope (requirements dossier leads pre-freeze; build phases per ruling B fix→sweep→playtest→NAS)
**Key files touched:** ROADMAP.md, design-log.md, 001-m1-derived-state-spine.md, M1.md, todo.md, todo-done.md, g-roles.properties, seam-proposal-2026-08-10.md, seam-response-2026-08-10.md, nas-v0.12-to-v0.17-delta.md, adr-002-draft-inbound-2026-08-10.md, seam-note-2026-08-11-francesco-ack.md, 2026-08-10-baseline-merge-and-rulings-e-h.md
**Carry-over context:** Playtest campaign LIVE mid-op: <playtest-workspace> — Ren Okafor, Vesper City, op 001 signed and unresolved; playtest repo zero commits (S1) — init + pre-commit lib/ check before round 3. Owner still to send seam response to Francesco. Session-close changeset: g-docs/nas/ three new files (delta note, inbound ADR-002 draft, ack note) + ROADMAP touch-ups + this retro — doc-class, gated and committed as the session's final act. NAS v0.17 snapshot in ephemeral scratchpad — re-extract from Downloads/novelwriting.zip if needed.

## Journal basis

2026-08-10.jsonl, 94 events total (84 agent · 4 commit · 3 push · 3 session); in-session window 79 events (70 agent · 3 commit · 3 push · 3 session)
