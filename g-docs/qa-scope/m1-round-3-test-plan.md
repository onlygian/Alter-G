# M1 Round-3 Test Plan — Op 001 Tier-3 DoD

**Playtest workspace:** `<playtest-workspace>/alter-g/` (the campaign folder the engine was run against; local path, not in this repo)

**Note on scope:** This instrument tests the round-3 sitting (006 or later). Sessions 001–005 predate the M1 fixes (verifier wiring, Close-block schema, commit integration) and are out of scope for Bucket-2 acceptance. All checks below target the round-3 sitting only.

Run each check below by hand in the playtest workspace. Finding classes S1, S2, S3/T4, S5, S6 correspond to Bucket-2 acceptance criteria.

---

## S1 — Real commits at sitting close

**File:** `sessions/006.md` (or later, the round-3 sitting) — Close block

**Check:** 
1. Open the round-3 sitting file (`sessions/006.md` or the next numbered session after 005)
2. Scroll to the Close block at the end
3. Locate the line beginning `VERIFIER:` and look for `COMMIT:`
4. Verify the commit line shows `sitting NNN close (<hash>)` with a hash value (7+ hex chars, abbreviated or full)
5. In bash, run `cd <playtest-workspace> && git log --oneline | grep "sitting.*close"` and confirm the commit subject appears (match on "sitting NNN close", not hash length)

**FAIL:** No COMMIT line, commit subject is malformed, or git log does not show a commit with subject "sitting NNN close". Note: `attempted-rejected` or `skipped-no-git` outcomes are FAILs for this acceptance criterion (verifier check 1) even though the verifier reports them as WARNINGs.

---

## S2 — Cross-file fact consistency

**Files:** `cover.md` Moral ledger / Blowback queue, `sessions/006.md` (or later) Close block

**Check:**
1. Open the round-3 sitting file and find its Close block
2. Locate the `ledger entries:` field — it may read "appended to cover.md" or "none"
3. Locate the `blowback queued:` field — it may read "appended to cover.md" or "none"
4. After round-3 close is complete, open `cover.md` and navigate to the **Moral ledger** section (below the drive/flaw, looks like `<!-- What was spent to win ...-->`)
5. Verify that any Moral ledger entries appended in this sitting match the `ledger entries:` declaration (round-3 sitting should show at least the appended rows; if `ledger entries: none`, the Moral ledger should remain empty below any prior appends)
6. Repeat for **Blowback queue** section — verify any queued items match the `blowback queued:` declaration
7. (Informational, not a FAIL:) note whether the sections carry a GRAPH-4 `time_anchor=` header comment. The live workspace predates the M1 templates — the verifier patches field values but never adds missing headers, so absence here is expected in an unmigrated campaign; record the observation for the migration backlog.

**FAIL:** Moral ledger or Blowback queue entries contradict the Close block declarations, or the patched sections are missing/empty when the Close block says they were appended. (Note: before round-3 close has run, both sections will be empty or carry prior sessions' appends only; after the verifier patches the close, new appends should appear.)

---

## S3/T4 — Mechanical ledger coverage + logging

**Files:** `ops/001/transcript.md`, `sessions/006.md` (or later) Close block

**Check:**
1. Open `ops/001/transcript.md` and find the round-3 sitting's beats (the beats added this sitting — legacy sittings are out of scope)
2. List every **fact-bearing** beat among them — any beat that states, implies, or resolves a fact (a name, a meeting, a thread landing, an amount, who-was-where). This list is the denominator.
3. For each beat in that list, verify it carries a ledger-check annotation — the italic convention `*Ledger check ...*` (verdict form varies in live transcript: `: CLEAR`, `. Clear`, or a short prose report; a HOLD must record its resolution inline), per verifier.md check 2's mechanical scan
4. Open the round-3 sitting file's Close block and read `ledger entries:` — "appended to cover.md" (moral costs incurred) or "none" (no moral costs) are both valid; this field is the moral ledger, not fact-check coverage
5. Verify coverage is total: every fact-bearing round-3 beat annotated. One unannotated fact-bearing beat is a FAIL — "at least one annotated" is not a bar (sitting 002 had ten beats, one annotation, and produced the T4 finding this check exists to catch)

**FAIL:** Any fact-bearing beat of the round-3 sitting lacks a ledger-check annotation in transcript.md; or an annotation reads HOLD with no recorded resolution; or the Close block's `ledger entries:` field contradicts cover.md's Moral ledger appends.

---

## S5 — Beat-number parity

**Files:** `ops/001/canon.md`, `ops/001/transcript.md`

**Check:**
1. Open `ops/001/canon.md`
2. Scan through and list all beat numbers that appear (e.g., Beat 1, Beat 2, ..., Beat 14)
3. Open `ops/001/transcript.md`
4. Scan through and list all beat numbers that appear
5. Compare the two lists — they must be identical
6. Additionally, scan `ops/001/canon.md` for any line containing "no facts established" to confirm stub entries exist for beats with no new facts

**FAIL:** Canon and transcript have different beat-number sets (e.g., canon has Beat 1-14 but transcript is missing Beat 5, or vice versa), or canon is missing stub entries for empty beats.

---

## S6 — Session-log schema

**File:** `sessions/006.md` (or later, round-3 sitting) — header + Close block

**Check:**
1. Open the round-3 sitting file
2. In the session **header**, verify `duration:` is populated (~minutes, n beats — M1 fix: never left blank or "in progress")
3. Find the Close block (`## Close`) and verify exactly these eight orchestrator fields are present and populated:
   - `closed on:`
   - `threads moved because of the officer:` (or "none")
   - `threads that moved anyway:` (or "none")
   - `tracker changes (AAR only, with cause):` (or "none")
   - `ledger entries:` (or "none")
   - `blowback queued:` (or "none")
   - `canon appended:` (yes | n/a)
   - `open state:`
4. Verify the ninth field `verifier report:` carries the verifier's own output (PASS/HOLD, checks 1–5, patch summary, commit status — M1 fix: new field, written by the verifier after check 4 passes)
5. Confirm no field is left as a template placeholder (e.g., `<tracker ±1>` or `TBD`)

**FAIL:** Any of the eight fields (or header `duration:`) missing, empty, or still a placeholder; `verifier report:` absent or still reading "not yet run" on a closed sitting. Fields beyond this set from legacy sessions (e.g. old `transcript:`/`playtest note:` lines from rounds 1–2 sessions) are not FAILs, but round-3 sittings should match the current template.

---

## Finding 6 — Safeguard-terminated voice dispatch (untested / attempt if fiction allows)

**Context:** A character-voice dispatch terminated by a safety guard mid-sitting. This guard exists to prevent, e.g., a character agent from violating truth-file constraints or generating content outside its scope. Round-3 should attempt to exercise this if the fiction and sitting circumstances allow.

**Check:**
1. During round-3 sitting, attempt a beat that would normally dispatch a character-voice agent (e.g., a long conversation with Deacon or Bex where the orchestrator would normally dispatch the character-voice agent)
2. If the character dispatch occurs, verify that it runs to completion without interruption
3. If a safeguard blocks the dispatch (e.g., the agent refuses to generate content outside its dossier, or a constraint violation is caught), record the finding in the Close block's `open state:` field or in a sibling section note (not in templated Close-block fields, which map to the eight-field schema). Document: what was attempted, what guard triggered, what the guard rejected
4. Record the outcome: either "safeguard exercised: <description>" or "safeguard not triggered (character dispatch completed normally)"

**Expected outcome:** The character-voice safety mechanism is documented in `agents/character-voice.md` (voice-agent termination behaviour) and `skills/alter-g/SKILL.md` (orchestrator side — the three-step escalation ladder). Round-3 should attempt to observe it. If triggered, the sitting closes with the safeguard outcome noted. If not triggered, note that no scenario in round-3 exercised the safeguard.

**Note:** This is exploratory; no FAIL condition. Record the finding and outcome in the Close block or a sibling Engine-notes section.

---

## Checklist Summary

- [ ] S1: COMMIT line present with valid hash in round-3 sitting; git log shows commit subject "sitting NNN close"
- [ ] S2: Moral ledger and Blowback queue in cover.md patched correctly after round-3 close, match Close block declarations
- [ ] S3/T4: Every fact-bearing round-3 beat carries a ledger-check annotation in transcript.md (total coverage, no unresolved HOLD)
- [ ] S5: Beat numbers identical in canon.md and transcript.md, with stubs for empty beats
- [ ] S6: Close block schema complete (eight fields + verifier report), no placeholders
- [ ] Finding 6: Safeguard-dispatch exercise attempted; outcome recorded

**Round 3 passes when all S1, S2, S3/T4, S5, S6 checks pass and Finding 6 is documented (pass or explored-not-triggered).**
