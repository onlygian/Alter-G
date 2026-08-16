# Sitting <NNN> — <date>

<!-- Copy to sessions/NNN.md, one per sitting. A sitting is 20–45 minutes, 4–8 beats,
     opening with "previously" in two lines and steering to a natural close — a scene
     that ends something, never an engineered cliffhanger. The Stop hook verifies
     this file was written and repairs silently; it never blocks. Duration is
     populated at close, filled from the sitting's actual elapsed time and beat count
     — never left as "in progress" or dropped (closes S6, round-2 state audit). -->

- **mode:** <operations | world | errand>
- **op:** <NNN, if in operations mode>
- **duration:** <populated at close: ~minutes, n beats — filled from actual elapsed time and beat count, never left as a placeholder>

## What moved (written BEFORE the first beat)

<!-- World-clock output: the threads that advanced since last time and roughly how
     far — two or three lines, never all of them, never a report. Committed here
     before play so the advance exists before it lands (same discipline as fortune). -->

- <thread> — <how far it moved>

## Previously

<Two lines. Where the officer is and what the moment is.>

## Beats

<!-- One line per beat: where, what was decided, what it met. -->

1. <place, clock> — <the decision made> — <what it met>

## Close

<!-- The orchestrator drafts every field below except verifier report. Check 4
     (session-log schema, ADR-001/round-2 S6) validates exactly these eight fields
     are populated and none left as a template placeholder: closed on, threads moved
     because of the officer, threads that moved anyway, tracker changes, ledger
     entries, blowback queued, canon appended, open state. verifier report is the
     ninth field — it is the verifier agent's own output, appended after check 4
     passes, and is never itself part of what check 4 validates. -->

- **closed on:** <the scene that ended something>
- **threads moved because of the officer:** <which, how>
- **threads that moved anyway:** <which, how>
- **tracker changes (AAR only, with cause):** <tracker ±1 — cause | or none>
- **ledger entries:** <appended to cover.md | none>
- **blowback queued:** <appended to cover.md | none>
- **canon appended:** <yes | n/a>
- **open state:** <resolved | op unresolved — resume mid-beat next session | warning beat pending | chapter break pending>
- **verifier report:** <written by verifier agent at close — PASS/HOLD, checks 1-5, patch summary, commit status | not yet run>
