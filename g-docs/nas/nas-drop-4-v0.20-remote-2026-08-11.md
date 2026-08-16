# NAS drop 4 — remote handed over, v0.20, submodule flags (2026-08-11)

Two messages from Francesco's side, relayed by the owner. Verbatim below, then actions taken.

---

## Message 1 (Francesco)

> Remote: https://github.com/FreysoftIT/nas.git (SSH: git@github.com:FreysoftIT/nas.git). Pin at 8f56083 or later — v0.20 just landed and it carries GRAPH-11 plus the machine-readable id_namespaces block your integrity script needs; the set-difference is specified there, not in prose.
>
> Two flags. The repo is private and you're not a collaborator yet — the submodule won't clone until that's fixed, and CI will need a deploy key rather than my credentials. And your SHA pin makes nas_edition a hand-maintained copy of a derived value — which is GRAPH-2, in the field my demand-2 fix created. Once the submodule lands, the SHA is authoritative and nas_edition should be derived from it or dropped. Your mechanism is strictly better than mine; don't carry both.
>
> On your triage: agreed on all of it. M1-not-M8 for last_exercised — and worth knowing the pass found the tier problem, not just dormancy: 20 of 52 rules claim "impossible by construction" in a substrate with no construction, 3 of them failing right now. That's the enforced_by argument with numbers behind it.

## Message 2 (Francesco's session, push verification)

> Local HEAD, `origin/main`, and the working tree all agree at `8f56083`, nothing unpushed, nothing uncommitted.
>
> | SHA | |
> |---|---|
> | `8f56083` | v0.20 — OBS-1, GRAPH-11 |
> | `f3e873b` | drop 3 (interop copy) |
> | `775f756` | ledger 0019 — dormancy pass |
> | `e011db2` | v0.19 — render ladder, ledger 0018 |
>
> Verified present at `origin/main`: `nas-manifest.yaml` with all 9 `id_namespaces` entries and `nas_edition: v0.20`, both registries, `Graph/themes.md`, the new fact node, ledgers 0019/0020.
>
> One thing worth passing along: `nas_edition: v0.20` is in that manifest, and the moment he pins by SHA that field becomes a hand-maintained copy of something the pin already derives. It was my fix for his demand 2; his mechanism supersedes it. Better he drops or derives it than that we both maintain the same fact in two places — that's the GRAPH-2 shape we've spent three ledgers on.

---

## Actions taken (this side, 2026-08-11)

1. **Collaborator invite accepted** (invite id 328674723, via `gh api`). Access to `FreysoftIT/nas` confirmed.
2. **Submodule landed:** `vendor/nas` added, checked out at `8f56083` (v0.20). Verified at pin: `nas-manifest.yaml` line 3 `nas_edition: v0.20`, 9 `id_namespaces` entries, `Graph/themes.md` present.
3. **Wave 1b gate lifted** in `g-docs/plans/m1-spine-port.md` — dossier gap analysis retargeted v0.19 → v0.20; ~48h fallback plan retired unused.

**Clone note (setup surface):** `vendor/nas` is a private submodule — a fresh clone needs collaborator access to `FreysoftIT/nas`, then `git clone --recurse-submodules` (or `git submodule update --init` after a plain clone). Without access the directory is simply empty; nothing else in the repo depends on it at load time.

## Decisions and notes

- **SHA pin is authoritative; `nas_edition` deprecation is Francesco's side.** The field lives in his manifest (his demand-2 fix); both sides agree his removal-or-derivation supersedes it. Our side consumes the pin, never the field — the integrity script reads the machine-readable `id_namespaces` block. Both flag it as the GRAPH-2 shape (hand-maintained copy of a derived value); carrying both is refused.
- **enforced_by numbers into the dossier** (task 1 scope): ~20 of 52 rules claim "impossible by construction" in a substrate with no construction, 3 violated now. Count discrepancy noted: ledger 0019's commit message says *51 rules audited*, Fra's message says *52* — dossier verifies against the primary source (carry-over rule: verify inbound claims against primaries).
- **CI deploy key flag parked.** This repo has no CI today; when CI exists, the private-submodule clone needs a deploy key, not personal credentials. Backlog note, not an M1 task.
- Triage of drop 3 acknowledged agreed in full by Francesco (REG-1 last_exercised M1-not-M8; enforced_by + PILLAR-2/3 to M2 ADR; RENDER-1 open).
