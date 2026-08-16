#!/bin/bash
# Alter-G — SessionEnd hook (BRIEF S4.1, registered as "Stop" in the brief's prose)
#
# Responsibility: verify that the current sitting's session log
# (alter-g/sessions/NNN.md) was written. If play happened this sitting but no
# log was written, repair SILENTLY by writing a minimal stub so the record
# stays continuous. NEVER block the stop — this script always exits 0, on
# every path, including internal failure.
#
# Detection heuristic (no session-start timestamp is available to a stop
# hook, so we compare state mtimes): if ops/*/transcript.md or ops/*/canon.md
# — positive evidence that play happened, not merely that a career was
# commissioned — is newer than the newest session log by more than
# LOG_GRACE_S, play happened without a log. Commission artifacts alone
# (cover.md, world/*, a freshly written truth.md with no transcript/canon
# growth) never trigger the repair. The grace window absorbs the legitimate
# case where the orchestrator writes the sitting log and then touches
# cover.md (AAR tracker moves) moments later.
#
# Discipline:
#   - No Claude runtime dependency, no jq. Plain bash + coreutils only.
#   - Fresh install (no alter-g/, or no cover.md) exits 0 untouched.
#   - The stub is a system record, not fiction: no narration, no coaching,
#     and it never contains anything from any truth.md.

# Generous by design: a false "missing" writes a harmless labelled stub; a
# false "present" only delays the record one sitting. 300s absorbs post-log
# cover/canon touch-ups observed in normal AAR flow.
LOG_GRACE_S=300

# --- defensive stdin -------------------------------------------------------
INPUT="$(cat 2>/dev/null || true)"

json_cwd="$(printf '%s' "$INPUT" \
  | sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
  | head -n 1)"
json_cwd="${json_cwd//\\\\/\\}"

ROOT="${CLAUDE_PROJECT_DIR:-}"
[ -n "$ROOT" ] || ROOT="$json_cwd"
[ -n "$ROOT" ] || ROOT="$(pwd)"

AG="$ROOT/alter-g"

# No career, nothing to verify.
[ -d "$AG" ] || exit 0
[ -f "$AG/cover.md" ] || exit 0

# --- helpers ---------------------------------------------------------------
mtime() {
  stat -c %Y "$1" 2>/dev/null || stat -f %m "$1" 2>/dev/null || echo 0
}

SESS="$AG/sessions"
mkdir -p "$SESS" 2>/dev/null || exit 0

# --- newest session log ----------------------------------------------------
last_log_mtime=0
max_num=0
for f in "$SESS"/*.md; do
  [ -e "$f" ] || continue
  m="$(mtime "$f")"
  [ "$m" -gt "$last_log_mtime" ] 2>/dev/null && last_log_mtime="$m"
  base="$(basename "$f" .md)"
  case "$base" in
    (*[!0-9]*|'') : ;;                       # non-numeric name: ignore for numbering
    (*) n=$(( 10#$base ))                    # 10# guards octal on 008, 009
        [ "$n" -gt "$max_num" ] && max_num="$n" ;;
  esac
done

# --- newest evidence of play (transcript/canon growth only) ---------------
newest_state=0
while IFS= read -r f; do
  [ -n "$f" ] || continue
  m="$(mtime "$f")"
  [ "$m" -gt "$newest_state" ] 2>/dev/null && newest_state="$m"
done <<EOF
$(find "$AG/ops" -type f \( -name 'transcript.md' -o -name 'canon.md' \) 2>/dev/null)
EOF

# No transcript/canon growth at all: nothing was played (commission-without-play
# included) — nothing to repair.
[ "$newest_state" -gt 0 ] 2>/dev/null || exit 0

# Log is current (or newer than state): nothing to repair.
if [ $(( last_log_mtime + LOG_GRACE_S )) -ge "$newest_state" ]; then
  exit 0
fi

# --- silent repair: minimal stub ------------------------------------------
next=$(( max_num + 1 ))
stub="$(printf '%s/%03d.md' "$SESS" "$next")"

# Never overwrite an existing log, even on a numbering collision.
[ -e "$stub" ] && exit 0

state_when="$(date -d "@$newest_state" '+%Y-%m-%d %H:%M' 2>/dev/null \
  || date -r "$newest_state" '+%Y-%m-%d %H:%M' 2>/dev/null \
  || echo "epoch $newest_state")"

{
  printf '# Sitting %03d — stub (auto-repaired)\n' "$next"
  echo ""
  echo "- date: $(date '+%Y-%m-%d %H:%M' 2>/dev/null || echo unknown)"
  echo "- written by: Alter-G stop hook — no session log was found for this sitting"
  echo "- last state change: $state_when"
  echo ""
  echo "Play occurred this sitting but the orchestrator did not write a log."
  echo "Reconstruct what happened from ops/*/transcript.md and ops/*/canon.md"
  echo "if needed, and append to this file rather than replacing it."
} > "$stub" 2>/dev/null || true

exit 0
