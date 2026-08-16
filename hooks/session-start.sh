#!/bin/bash
# Alter-G — SessionStart hook (BRIEF S4.1)
#
# Responsibilities:
#   1. If a career exists (alter-g/cover.md in the player workspace), load the
#      cover file and emit a compact context block on stdout so the orchestrator
#      opens the session already knowing the officer.
#   2. If the career's world clock is active, note the elapsed REAL time since
#      the last sitting so the orchestrator can dispatch the world-clock step.
#      This hook only measures; the world-clock subagent does the advancing.
#
# Discipline:
#   - No Claude runtime dependency, no jq. Plain bash + coreutils only.
#   - Degrades gracefully: a fresh install (no alter-g/) emits nothing and
#     exits 0. Any internal failure also exits 0 — a hook must never break
#     session start.
#   - This hook never reads any truth.md. It has no reason to, and keeping
#     that true keeps the context block safe to show the player.

# --- defensive stdin -------------------------------------------------------
# Hook input is JSON on stdin. We consume it (so the pipe never blocks) and
# only try to pull "cwd" out of it as a fallback workspace root. Parsing is
# best-effort; failure is fine.
INPUT="$(cat 2>/dev/null || true)"

json_cwd="$(printf '%s' "$INPUT" \
  | sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
  | head -n 1)"
# JSON escapes backslashes in Windows paths; undo that.
json_cwd="${json_cwd//\\\\/\\}"

ROOT="${CLAUDE_PROJECT_DIR:-}"
[ -n "$ROOT" ] || ROOT="$json_cwd"
[ -n "$ROOT" ] || ROOT="$(pwd)"

AG="$ROOT/alter-g"

# Fresh install / no career: stay silent. The orchestrator skill handles the
# commission question; the hook has nothing to add.
[ -d "$AG" ] || exit 0

# --- helpers ---------------------------------------------------------------
# mtime FILE -> epoch seconds (GNU stat, then BSD stat, then 0)
mtime() {
  stat -c %Y "$1" 2>/dev/null || stat -f %m "$1" 2>/dev/null || echo 0
}

# humanize SECONDS -> "3d 4h" / "4h 12m" / "12m"
humanize() {
  s="$1"
  case "$s" in (''|*[!0-9]*) echo "unknown"; return;; esac
  d=$(( s / 86400 )); h=$(( (s % 86400) / 3600 )); m=$(( (s % 3600) / 60 ))
  if   [ "$d" -gt 0 ]; then echo "${d}d ${h}h"
  elif [ "$h" -gt 0 ]; then echo "${h}h ${m}m"
  else                      echo "${m}m"
  fi
}

COVER="$AG/cover.md"

# Career directory exists but no cover file yet: commission is incomplete.
# Say so compactly and get out of the way.
if [ ! -f "$COVER" ]; then
  echo "=== ALTER-G SESSION CONTEXT ==="
  echo "alter-g/ workspace exists but alter-g/cover.md is missing."
  echo "The commission is incomplete or was interrupted; resume it before play."
  echo "=== END ALTER-G SESSION CONTEXT ==="
  exit 0
fi

# --- last sitting ----------------------------------------------------------
last_log=""
last_log_mtime=0
if [ -d "$AG/sessions" ]; then
  for f in "$AG/sessions"/*.md; do
    [ -e "$f" ] || continue
    m="$(mtime "$f")"
    if [ "$m" -gt "$last_log_mtime" ] 2>/dev/null; then
      last_log_mtime="$m"
      last_log="$f"
    fi
  done
fi

now="$(date +%s 2>/dev/null || echo 0)"
elapsed=0
if [ "$last_log_mtime" -gt 0 ] && [ "$now" -gt "$last_log_mtime" ]; then
  elapsed=$(( now - last_log_mtime ))
fi

# --- world clock -----------------------------------------------------------
# The cover file carries the clock switch, e.g. "mode: world | clock: on".
# Matches "clock: on" / "clock:on" / "world clock: on" / "world_clock: on",
# case-insensitive. The template placeholder "clock: <on|off>" does NOT match.
clock_on=0
if grep -qiE '(^|[|[:space:]])(world[_ -]?)?clock:[[:space:]]*on\b' "$COVER" 2>/dev/null; then
  clock_on=1
fi

# --- emit the compact context block ---------------------------------------
echo "=== ALTER-G SESSION CONTEXT ==="
echo "Career found: alter-g/cover.md"
echo ""
# The cover file is compact by design; cap defensively so a malformed one
# can never flood the context window.
# The BLOWBACK QUEUE section is withheld: its "disguise: how it arrives" column
# would surface queued consequences at every session open, defeating the
# caused/disguised/late requirement (BRIEF S5.6). Cover-on-disk stays
# player-readable by design; this hook just doesn't push spoilers into context.
# Matches the section header as "BLOWBACK QUEUE" or "## Blowback queue" (any
# case); skips until the next ALL-CAPS or markdown section header. CR is
# stripped first so CRLF covers (pasted fallback blocks saved on Windows)
# don't defeat the all-caps section-end match.
filtered="$(awk '
  { sub(/\r$/, "") }
  toupper($0) ~ /^(#+[[:space:]]*)?BLOWBACK QUEUE/ {
    skip=1
    print "BLOWBACK QUEUE: [withheld at session open - orchestrator reads cover.md directly]"
    next
  }
  skip && (/^#+[[:space:]]/ || /^[A-Z][A-Z _-]+$/) { skip=0 }
  skip { next }
  { print }
' "$COVER" 2>/dev/null || true)"
printf '%s\n' "$filtered" | head -c 12000 || true
# Truncation notice measures the FILTERED stream — the raw file size would
# fire falsely when the withheld blowback section is what pushed it over.
filtered_size="$(printf '%s' "$filtered" | wc -c 2>/dev/null || echo 0)"
if [ "${filtered_size:-0}" -gt 12000 ] 2>/dev/null; then
  echo ""
  echo "[cover.md truncated at 12000 bytes — read the file for the rest]"
fi
echo ""
echo "--- session state ---"

if [ -n "$last_log" ]; then
  echo "Last sitting log: alter-g/sessions/$(basename "$last_log") ($(humanize "$elapsed") of real time ago)"
else
  echo "No sitting logs yet — this is the first sitting of this career."
fi

if [ "$clock_on" -eq 1 ]; then
  if [ -n "$last_log" ] && [ "$elapsed" -gt 0 ]; then
    echo "World clock: ACTIVE. Elapsed real time since the last sitting: $(humanize "$elapsed") (${elapsed}s)."
    echo "Orchestrator: dispatch world-clock to advance board threads and the dormant graph"
    echo "by this elapsed time (at the career's stated compression ratio) before opening the sitting."
  else
    echo "World clock: ACTIVE. No prior sitting log — nothing to advance yet."
  fi
else
  echo "World clock: off."
fi

echo "=== END ALTER-G SESSION CONTEXT ==="
exit 0
