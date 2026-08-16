#!/bin/bash
# Alter-G — referential-integrity check (GRAPH-11)
#
# Deterministic set-difference check per g-docs/nas/id-namespace-declaration.md (task 10,
# M1 Wave 3): "An id in a requires_node: true namespace with no defining artifact is a
# dangling reference" (declaration line 3, NAS.md §14.2). This script is the mechanical
# implementation of that rule for the M1-active namespace set (declaration, "Namespace set
# for M1 referential-integrity check"): op, sitting, char, world, thread, node.
#
# Coverage — per the declaration's "Extraction recipes — machine-readable reference"
# section (the sole authoritative recipe source for this script; re-read it, don't rely on
# this comment, before changing anything below):
#
#   op      full set-difference. Defined ids = folder names under ops/. Referenced ids =
#           digit ids following "op" in cover.md, world/cast/*.md, sessions/*.md (the only
#           namespace for which the declaration gives BOTH a defined-id and a referenced-id
#           recipe — everywhere else only a defined-id recipe is documented).
#   world   singleton existence check (requires_node: true, but exactly one instance per
#           career, so there is no plural id set to diff). Per declaration line 3, a
#           missing world/setting.md IS the dangling case for this namespace: the sole
#           defining artifact is absent.
#   sitting, char, thread, node
#           the declaration documents only a defined-id extraction recipe for these four
#           (filenames under sessions/ and world/cast/; headings under world/board.md and
#           world/dormant.md). No referenced-id recipe is given anywhere in the
#           declaration's machine-readable section or its "Known false-positive risk" notes
#           (which only ever discuss hardening the DEFINED-id heading count, never propose a
#           referenced-id pattern). With no reference-extraction recipe to diff against,
#           there is nothing to set-difference for these four namespaces yet — this script
#           extracts and validates their defined-id sets (so a malformed or unreadable
#           source is caught) but does not claim dangling-ref detection coverage for them.
#           Closing this gap requires the declaration itself to gain referenced-id recipes
#           for these namespaces first; inventing ungrounded grep patterns here would not be
#           a mechanical implementation of the declaration, it would be a guess.
#
# Discipline:
#   - Pure bash + coreutils (grep, sed, sort, comm, ls, awk). No jq, no Claude runtime
#     dependency. Consumes zero agent/LLM tokens — mechanical extraction and set-difference
#     only.
#   - Deterministic: same tree in, same output out.
#   - Fresh install (no alter-g/, or no alter-g/cover.md — no career commissioned yet)
#     exits 0 untouched, matching hooks/stop.sh and hooks/session-start.sh's convention.
#   - Never reads any ops/NNN/truth.md. Namespace ids and refs live in cover.md,
#     world/cast/*.md, world/board.md, world/dormant.md, sessions/*.md, and ops/ folder
#     names only — none of it is truth-side content.
#   - Every dangling reference found is printed on stderr as
#       DANGLING <namespace> <id> — <context, incl. referencing file(s)>
#     and the script exits 1. A clean tree exits 0.
#
# Usage: check-referential-integrity.sh [WORKSPACE_ROOT]
#   WORKSPACE_ROOT defaults to $CLAUDE_PROJECT_DIR, then the stdin JSON "cwd" (the hook
#   payload's own root hint), then the current directory. The Alter-G state tree is
#   expected at WORKSPACE_ROOT/alter-g (cover.md, world/, ops/, sessions/) — this is the
#   same root-resolution convention hooks/stop.sh and hooks/session-start.sh use on the
#   identical SessionEnd surface (task 11 wires this script alongside stop.sh there); the
#   stdin fallback is required here for that reason, not merely copied for style — without
#   it this script would silently resolve the wrong tree (or $(pwd)) on any SessionEnd
#   invocation where CLAUDE_PROJECT_DIR is unset, exactly the case the other two hooks
#   guard against. Still standalone and directly runnable for testing: WORKSPACE_ROOT may
#   be passed positionally, or CLAUDE_PROJECT_DIR/cwd may be omitted entirely (falls back
#   to the current directory), and stdin is consumed defensively either way so the pipe
#   never blocks when invoked as a hook.

set -u

# --- defensive stdin (same convention as hooks/stop.sh) ---------------------------------
INPUT="$(cat 2>/dev/null || true)"

json_cwd="$(printf '%s' "$INPUT" \
  | sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
  | head -n 1)"
json_cwd="${json_cwd//\\\\/\\}"

ROOT="${1:-}"
[ -n "$ROOT" ] || ROOT="${CLAUDE_PROJECT_DIR:-}"
[ -n "$ROOT" ] || ROOT="$json_cwd"
[ -n "$ROOT" ] || ROOT="$(pwd)"
AG="$ROOT/alter-g"

# No career, nothing to check.
[ -d "$AG" ] || exit 0
[ -f "$AG/cover.md" ] || exit 0

cd "$AG" || exit 0

FAIL=0

report() {
  # report NAMESPACE ID CONTEXT
  # stderr: SessionEnd hook surface shows stderr only — stdout never reaches anyone
  printf 'DANGLING %s %s — %s\n' "$1" "$2" "$3" >&2
  FAIL=1
}

# --- op ----------------------------------------------------------------------------------
# defined ids: ls -d ops/*/ | xargs -n1 basename
op_defined_raw="$(ls -d ops/*/ 2>/dev/null | xargs -n1 basename 2>/dev/null)"
# referenced ids: grep -rhoE '\bop[ _][0-9]+\b' cover.md world/cast/*.md sessions/*.md | grep -oE '[0-9]+' | sort -u
op_referenced_raw="$(grep -rhoE '\bop[ _][0-9]+\b' cover.md world/cast/*.md sessions/*.md 2>/dev/null | grep -oE '[0-9]+')"

# Normalise both sides to plain integers so "op 5" (referenced) matches folder "005"
# (defined) — the declaration notes op ids are folder names "zero-padded" (line 31).
op_defined_norm="$(printf '%s\n' "$op_defined_raw" | grep -E '^[0-9]+$' | awk '{print $0+0}' | sort -u)"
op_referenced_norm="$(printf '%s\n' "$op_referenced_raw" | grep -E '^[0-9]+$' | awk '{print $0+0}' | sort -u)"

while IFS= read -r rid; do
  [ -n "$rid" ] || continue
  if ! printf '%s\n' "$op_defined_norm" | grep -qx "$rid"; then
    files="$(grep -lrE "\\bop[ _]0*${rid}\\b" cover.md world/cast/*.md sessions/*.md 2>/dev/null | sort -u | paste -sd, -)"
    report "op" "$rid" "referenced in ${files:-an unknown file}, no ops/ folder defines it"
  fi
done <<EOF
$op_referenced_norm
EOF

# --- world ---------------------------------------------------------------------------------
# singleton existence check: test -f world/setting.md
if [ ! -f world/setting.md ]; then
  report "world" "world" "career is commissioned (alter-g/cover.md present) but world/setting.md is missing — no defining artifact"
fi

# --- sitting / char / thread / node — defined-id extraction only (see header) --------------
# sitting: ls sessions/*.md | xargs -n1 basename | sed 's/\.md$//' | grep -v '^_'
sitting_defined="$(ls sessions/*.md 2>/dev/null | xargs -n1 basename 2>/dev/null | sed 's/\.md$//' | grep -v '^_')"

# char: ls world/cast/*.md | xargs -n1 basename | sed 's/\.md$//' | grep -v '^_'
char_defined="$(ls world/cast/*.md 2>/dev/null | xargs -n1 basename 2>/dev/null | sed 's/\.md$//' | grep -v '^_')"

# thread: awk '/^## Threads/,/^## Resolved threads/' world/board.md | grep -E '^### ' | sed 's/^### //'
thread_defined="$(awk '/^## Threads/,/^## Resolved threads/' world/board.md 2>/dev/null | grep -E '^### ' | sed 's/^### //')"

# node: awk '/^## Nodes/,/^## Activated nodes/' world/dormant.md | grep -E '^### ' | sed 's/^### //'
node_defined="$(awk '/^## Nodes/,/^## Activated nodes/' world/dormant.md 2>/dev/null | grep -E '^### ' | sed 's/^### //')"

count_lines() {
  [ -n "$1" ] && printf '%s\n' "$1" | grep -c . || echo 0
}

echo "check-referential-integrity: op defined=$(count_lines "$op_defined_norm") referenced=$(count_lines "$op_referenced_norm")"
echo "check-referential-integrity: world $([ -f world/setting.md ] && echo present || echo MISSING)"
echo "check-referential-integrity: sitting defined=$(count_lines "$sitting_defined") (no referenced-id recipe in the declaration — presence-only)"
echo "check-referential-integrity: char defined=$(count_lines "$char_defined") (no referenced-id recipe in the declaration — presence-only)"
echo "check-referential-integrity: thread defined=$(count_lines "$thread_defined") (no referenced-id recipe in the declaration — presence-only)"
echo "check-referential-integrity: node defined=$(count_lines "$node_defined") (no referenced-id recipe in the declaration — presence-only)"

exit "$FAIL"
