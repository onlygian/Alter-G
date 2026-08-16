# Alter-G → NAS — answer to the seam proposal

**From:** Gian · **For:** Francesco · **Date:** 2026-08-10
**Re:** your seam proposal of today. Answer is yes, with one constraint and two demands. Written to be argued with, same as yours.

---

## The short version

**Beside, not underneath — accepted.** The language-server framing is right, and the delete-NAS test is now literally our acceptance criterion for the integration milestone: Alter-G must run identically with NAS removed.

All three structural items: **yes**. One of them needs a constraint written down before it's a yes, not after. Details below.

And so you know the ground: before answering, we verified the proposal against the repo you sent — spec version, rule register, the three items' actual definitions, the scope-manifest mechanism, the ledger's defect tally. It held up. The two places where it didn't hold *exactly* are flagged below, because your own ledger convinced me that unflagged drift is how this kind of collaboration dies.

---

## Your four questions

### 1. The three structural items — any of them wrong?

**Deltas-only (SCENE-3):** yes, trivially — our ADR-001 already rules it in. Canon entries are delta-shaped lines, world/cover fact-fields are derived views patched from the sitting's delta record, a verifier agent owns the fold. Nothing to negotiate.

**Views record their query (GRAPH-4):** yes. This one earns its place on our side independently of NAS: our round-2 finding S2 — a dossier/canon contradiction that survived two full sittings — is exactly the class your three-way split diagnoses (real conflict / different question / claim-hardened-into-fact). We're adopting the four-dimension query header (selection / scope / time anchor / audience) into our templates now, in M1, before the shapes freeze. One note: your proposal glosses the second dimension as "whose knowledge"; the spec says **scope (whose record)**. We'll cite the register, not the gloss — see the drift demand below.

**Two-place modality (MODAL-1):** yes — **with the invariant-6 constraint**, which you asked about directly, so here it is:

> Our invariant 6 is a physical firewall: the component that voices a character reads only that character's dossier and is structurally unable to read `truth.md`. A doubled asset's dossier holds their cover as sincere truth. The deception **is** the gap between canonical modality (`saw`) and the holder's read (`is`) — which means that gap must be computable only on the truth side. If read-modality records ever materialize in the dossier itself, the deception leaks into exactly the file the character-voice component reads, and the firewall is dead.

The good news: your own two-place design already agrees. In your graph, per-observer `read_modality` lives in the **node's** scopes list — graph-side, not in any observer's own file. Mapped to us: canonical modality goes on statements in `truth.md`, per-holder readings go in `truth.md`'s cast-truth section, dossiers change **nothing**. The fairness check you describe — every `saw`-read-as-`is` must have at least one reachable attesting thread — runs at our ledger agent's existing cadence, truth-side. That's "no thread, no lie" made mechanical, and we want it.

So: accepted as one enum on `truth.md` statements plus one field per cast-truth line. Zero fields on dossiers. If any future NAS revision moves read-modality into observer-held files, that's the line we won't cross.

### 2. Where's the line?

At three. Everything else advisory, through the scope manifest, and we'll populate `rules_excluded` honestly with reasons.

Two demands attached — both are things your own repo taught us:

**Demand 1 — a worked exclusion example.** The scope-manifest mechanism is specified, but neither manifest in the repo you sent actually populates `rules_excluded` — both are empty lists. Before the joint ADR, we want one worked example of a real exclusion with a real reason, so we're adopting a demonstrated mechanism, not a schema comment. Alter-G will likely be your first real consumer of it; let's make sure it works before we both depend on it.

**Demand 2 — register citations, never paraphrases, and live edition checks.** Your ledger documents SOFTWARE.md silently lagging the spec by four versions. The repo you sent does it again in miniature: `nas-manifest.yaml` declares `nas_edition: v0.15` against a v0.17 spec. No blame — your ledger caught the first one, we caught the second, that's the system working. But it sets our seam rule: every cross-project document cites rule IDs from the register directly (`NAS.md` §14.2), and `nas_edition` gets re-verified at every exchange, never trusted from a summary document. Including this one.

### 3. Timing

Don't stop refining. Concretely, on our roadmap as of today:

- **M1 (now):** we write `nas-requirements.md` — what Alter-G's spine demands of any NAS-shaped substrate, the invariant-6 constraint above, and a gap analysis against v0.17. That's our side of the contract, drafted first, so the negotiation starts from our demands rather than around your draft. You'll get it when it exists.
- **M2:** the joint ADR — the seam contract, negotiated from that dossier plus your proposal. Pinned `nas_edition`. Document-only, no build.
- **M8 (post-M2, our discretion):** the build — projection adapter, manifest, findings intake, joint engine test. Renamed on our roadmap from "NAS Convergence" to "NAS Seam", because your proposal is right and the old name encoded the embedding we both just rejected.

Nothing of yours gates anything of ours, per your own framing. But the contract lands early precisely so M3–M7 build on agreed shapes and M8 shrinks to an adapter.

### 4. The adapter — who writes it?

We do. Your argument is correct and it's also already our architecture: ADR-001's verifier owns the patch seam between the delta record and the derived views, so the projection adapter is a natural extension of a component we already own. Our file shapes, our cadence, our call on when it updates. If NAS moves and we're not ready, we don't move — which is the whole point.

What would help: when we send the requirements dossier, mark anything in it that's already divergent from where v0.18 is heading. Cheaper to hear it then than at the ADR.

---

## What you get, plainly

You said you're the one with something to prove — fine, here's the proving ground. Once M1 ships, our sittings emit harvestable deltas from a playtested engine with a real player: the first evidence NAS has that isn't your own corpus. Our round-2 playtest already produced twelve findings against our own machinery in two sittings; expect the same treatment of yours. Given your panel scored the system 5.1/10 before the evidence loop existed, external sittings-data seems like the thing most worth having.

One more, since your §"How to say no" invites framing pushback: the honest-cost section undersells your position. You wrote that beside-NAS degrades structural guarantees to found-afterwards, "the same grade the ledger agent already gives." True — but our verifier runs *at sitting close, before state is committed*, not after publication. Found-at-the-gate is a better grade than found-afterwards. If the projection lands before the close ritual finishes, your findings arrive while the sitting is still open to correction. Worth designing the adapter cadence around; noted for the joint ADR.

— G.
