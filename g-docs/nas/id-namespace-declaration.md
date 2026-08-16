# ID Namespace Declaration — Alter-G M1

Per GRAPH-11 (NAS.md §14.2, Starter register — rule ID `GRAPH-11`) and task 9 (M1 Wave 2): every id namespace declares `requires_node`, determined by the test: does any fold read state from its members? An id in a `requires_node: true` namespace with no defining artifact is a dangling reference; in `requires_node: false` it resolves to itself as a label.

**Currency:** NAS v0.20 (pin `8f56083`), Alter-G M1 espionage track.

## Adopted from NAS v0.20

The following namespaces are adopted as-is from the pro-league corpus with no Alter-G modification. Alter-G M1 scope does not populate all of them (noted below).

| Namespace | requires_node | Extraction recipe | Alter-G M1 status | Why |
|---|---|---|---|---|
| `world` | true | singleton existence check: `test -f world/setting.md` (no plural ids — exactly one world per career; see machine-readable section below) | **in-use** | One setting per career; state (power map, ordinary life) is read at commission and by character-voice agents. |
| `char` | true | `ls world/cast/*.md \| xargs -n1 basename \| sed 's/\.md$//' \| grep -v '^_'` (basename minus `.md`, excluding scaffold files — leading `_`; see machine-readable section below) | **in-use** | Every protagonist/recurring character has a dossier; state (arc, history, voiceprint) is read by character-voice and ledger agents. |
| `fact` | true | `fact_[a-z0-9_]+` | **deferred to M2+** | Facts carry modality (MODAL-1) and canonisation records (OBS-1). M1 scope does not create fact nodes; facts are stated inline in canon/truth. M2 will promote facts to nodes as they accumulate. |
| `faction` | true | `faction_[a-z0-9_]+` | **out of scope** | Per nas-requirements.md §3.3: M1 has no faction state; M8+ may add. Withheld from M1 namespace registry. |
| `val` | true | `val_[a-z0-9_]+` | **out of scope** | NAS structural concern (agent valences); Alter-G M1 espionage track does not model valences or multi-agent constraints. Withheld from M1 namespace registry. |
| `setup` | true | `setup_[a-z0-9_]+` | **out of scope** | NAS structural concern (scenario setups, payoff windows); Alter-G M1 runs operations, not scenario setups. Withheld from M1 namespace registry. |
| `theme` | true | `theme_[a-z0-9_]+` | **out of scope** | NAS structural concern (contested questions); Alter-G M1 does not model themes. Withheld from M1 namespace registry. |
| `loc` | false | `loc_[a-z0-9_]+` or literal location labels | **deferred to M2+** | Location labels may appear in setting descriptions; no fold reads location state in M1. Deferred; withheld from active registry. |
| `rv` | false | `rv_[a-z0-9_]+` or inline reader value labels | **deferred to M2+** | Reader values declared inline in beats; no persistent reader-state object in M1. Deferred; withheld from active registry. |

---

## Alter-G M1-specific namespaces

Alter-G adds four namespaces not present in NAS v0.20 to model its single-player espionage career state (verified against `vendor/nas/nas-manifest.yaml` @ v0.20, the `id_namespaces:` top-level key — it declares nine namespaces: `world`, `faction`, `char`, `fact`, `val`, `setup`, `theme`, `loc`, `rv`. None of `op`, `sitting`, `thread`, `node` appear there).

| Namespace | requires_node | Extraction recipe | Why |
|---|---|---|---|
| `op` | true | defined ids: `ls -d ops/*/ \| xargs -n1 basename` (folder name = the op id, zero-padded); referenced ids elsewhere: `grep -rhoE '\bop[ _][0-9]+\b' cover.md world/cast/*.md sessions/*.md \| grep -oE '[0-9]+' \| sort -u` (see machine-readable section below) | Every operation creates a folder (ops/NNN/) with truth.md, canon.md, transcript.md. Ledger, verifier, and character-voice agents read op-level state. |
| `sitting` | true | `ls sessions/*.md \| xargs -n1 basename \| sed 's/\.md$//' \| grep -v '^_'` (filename minus `.md`, excluding scaffold files — leading `_`; see machine-readable section below) | Every session creates a file (sessions/NNN.md) with standing state. World-clock, ledger, and session-start agents read sitting state. Distinct from "op NNN" — a single op may span multiple sittings. |
| `thread` | true | `awk '/^## Threads/,/^## Resolved threads/' world/board.md \| grep -E '^### ' \| sed 's/^### //'` (heading text between `## Threads` and `## Resolved threads`; see machine-readable section below) | Standing board tracks 4–6 active threads, each with independent clock and state. Ledger and world-clock read thread state; player options draw from thread outcomes. No player-visible id; internal reference. |
| `node` | true | `awk '/^## Nodes/,/^## Activated nodes/' world/dormant.md \| grep -E '^### ' \| sed 's/^### //'` (heading text between `## Nodes` and `## Activated nodes`; see machine-readable section below) | Dormant nodes carry triggers, signal budget, and slow clocks. World-clock reads node state and fires activations. No player-visible id; internal reference. |

---

## Namespace set for M1 referential-integrity check

The following namespaces are active in M1 and subject to GRAPH-11 set-difference validation (task 10, `hooks/check-referential-integrity.sh`):

**In-tree (defined in Alter-G state):**
- `op` (requires_node: true)
- `sitting` (requires_node: true)
- `char` (requires_node: true)
- `world` (requires_node: true)
- `thread` (requires_node: true)
- `node` (requires_node: true)

**Adopted from NAS v0.20:**
- (none in active M1 set; `fact`, `loc`, `rv` deferred; `faction`, `val`, `setup`, `theme` out of scope)

---

## Extraction recipes — machine-readable reference

Use these recipes in bash scripts for deterministic set-difference checks (task 10). Each
recipe is a **structural anchor** — folder name, filename, or heading position — not a
token regex: none of the six M1-active namespaces below are referenced by an `<ns>_`
prefixed token anywhere in real Alter-G content (see "Why structural, not token, patterns"
in Adoption notes). Paths are relative to the Alter-G state tree root (CLAUDE.md's
`alter-g/` tree: `cover.md`, `world/`, `ops/NNN/`, `sessions/`).

```bash
# op — defined ids: folder names under ops/
ls -d ops/*/ | xargs -n1 basename

# op — referenced ids: digit ids following "op" in real state files only
# (never run against templates/ or skills/ — those are scaffolding/prose, not state)
grep -rhoE '\bop[ _][0-9]+\b' cover.md world/cast/*.md sessions/*.md | grep -oE '[0-9]+' | sort -u

# sitting — defined ids: filenames under sessions/, excluding scaffold files (leading `_`)
ls sessions/*.md | xargs -n1 basename | sed 's/\.md$//' | grep -v '^_'

# char — defined ids: filenames under world/cast/, excluding the _dossier.md scaffold
ls world/cast/*.md | xargs -n1 basename | sed 's/\.md$//' | grep -v '^_'

# world — singleton existence check (requires_node: true, but exactly one instance per
# career — there is no plural id set to enumerate)
test -f world/setting.md && echo world:present || echo world:MISSING

# thread — defined ids: headings between "## Threads" and "## Resolved threads"
awk '/^## Threads/,/^## Resolved threads/' world/board.md | grep -E '^### ' | sed 's/^### //'

# node — defined ids: headings between "## Nodes" and "## Activated nodes"
awk '/^## Nodes/,/^## Activated nodes/' world/dormant.md | grep -E '^### ' | sed 's/^### //'
```

**Verified against this repo (2026-08-11).** No `alter-g/` state tree exists yet — Alter-G
M1 has not run its first sitting — so every recipe above returns empty against the real
tree by design: **zero instances until first play, recipes structurally correct.** Run
against the `templates/` scaffolding instead to prove each recipe mechanically extracts the
right thing:

| Namespace | Recipe run against | Output | Reading |
|---|---|---|---|
| `op` (defined) | `templates/ops/` | *(empty)* | `templates/ops/` does exist, but as a flat scaffold — `canon.md`, `transcript.md`, `truth.md` directly inside it, matching the contents of a single `ops/NNN/` folder, not a set of numbered subfolders. The defined-id recipe enumerates subdirectory names (`ls -d ops/*/`); with no `NNN` subfolder present there is nothing to enumerate, so it correctly returns empty (`ls -d templates/ops/*/` → `No such file or directory`). Op folders themselves are still created at play, never scaffolded as numbered instances. |
| `op` (referenced) | `skills/alter-g/SKILL.md`, blowback-queue worked example (illustrative prose, not state) | `op 2`, `op 5` | Confirms the referenced-id half of the recipe is not vacuous — it matches real digit usage when present. Excluded from the real recipe's search scope on purpose (prose, not state). |
| `sitting` (defined) | `templates/sessions/` | *(empty)* | Correct — the only file present is the `_sitting.md` scaffold, excluded by the leading-`_` filter. |
| `char` (defined) | `templates/world/cast/` | *(empty)* | Correct — the only file present is the `_dossier.md` scaffold, excluded by the leading-`_` filter. |
| `world` | `templates/world/setting.md` | `world:present` | Recipe correctly reports the scaffold as present; the real tree (`world/setting.md`) reports `MISSING` until commission. |
| `thread` | `templates/world/board.md` | `<thread name>` ×2 | Extracts both placeholder headings under `## Threads` verbatim. |
| `node` | `templates/world/dormant.md` | `<node name>` ×2 | Extracts both placeholder headings under `## Nodes` verbatim. |

**Known false-positive risk:**
- `op` referenced-id recipe: a stray `op <digit>` substring inside free prose in a real
  state file could be misread as a reference. Mitigated by restricting the search to
  `cover.md`, `world/cast/*.md`, and `sessions/*.md` only — never `*.md` under `skills/` or
  `templates/`.
- `thread`/`node` heading recipes: a stray `### ` line added inside the `awk` range for a
  purpose other than naming a thread/node would be misread as an id. No such case exists in
  the current template structure; task 10 should assert the count against the section's
  known field list (`what`/`clock`/`cost to pull`/`state` for threads; `state`/`slow
  clock`/`triggers`/`signal budget`/`signals spent` for nodes) if this needs hardening.
- `world` singleton check: none — file existence has no false-positive mode.
- `sitting`/`char` filename recipes: none, given the `_`-prefix scaffold convention is held
  consistently across `templates/`.

For task 10, search only within `world/`, `ops/`, `sessions/`, `cover.md` under the Alter-G
state tree — never `templates/` or `skills/`, which hold scaffolding and prose, not live
state.

---

## Adoption notes

- **Why not a `beat` namespace?** Beats are sequenced within a sitting file; they carry no persistent state read across sittings or ops. Each beat is ephemeral — referenced in transcript.md and canon.md only within its sitting's scope. No namespace needed.
- **Why char/world/op but not sitting as a primary "entity" type?** Sittings are sessions — subordinate to ops. A sitting references its op (op NNN) and standing/private board state (threads, dormant nodes). Sittings are binding ledger checkpoints, not autonomous entities.
- **Why thread/node rather than board_thread / dormant_node?** Board state is part of the world, not the thread id. Dormant state is part of the world, not the node id. Namespaces follow the entity, not the container.
- **Why structural anchors, not `<ns>_` token patterns?** NAS's own namespaces (`fact_`, `val_`, etc.) are referenced as literal tokens scattered through free-form graph prose (NAS.md §7.5), so a token regex is the right tool there. Alter-G's M1 namespaces are never referenced by an `<ns>_`-prefixed token in real content — ids live as folder names (`op`), filenames (`sitting`, `char`), heading text under a fixed section (`thread`, `node`), or a singleton file's existence (`world`). A token regex against real Alter-G files therefore returns zero matches by construction — the defect the M1 Wave 2 review caught (2026-08-11, verified via `grep -rE "char_[a-z0-9_]+|world_[a-z0-9_]+|thread_[a-z0-9_]+|node_[a-z0-9_]+|sitting[_ ][0-9]+"` over `templates/` and `skills/`: zero matches). The recipes above extract from the actual structural anchor instead.

---

**Dossier version:** 1.1 — extraction recipes replaced with structural anchors after M1 Wave 2 review found the v1.0 token-regex patterns matched zero real content; namespace count and NAS.md line citation corrected against verified sources.  
**Authority:** Task 9, M1 Wave 2, per seam-note-2026-08-11-drop-3-decisions.md §2 (GRAPH-11 adoption)  
**Next step:** Task 10 (implement `hooks/check-referential-integrity.sh`)
