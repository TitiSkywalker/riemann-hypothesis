# Stage 09 — kernel

This branch is stage 09 of Treant's performance run on this project: it replaces a proof that the kernel checks slowly with one that checks quickly. It is built on `treant/08-instances`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

The step found 57 slow kernel checks in 18 modules, 0 projection lemmas and 2 other defeq statements, and fixed 1 of them: in `New.Spanning.Unfolding.BesselFormula`, `(unitSignEquiv n u : GL n ℂ) = u := rfl` became `by ext <;> rfl`.
The `rfl` makes the kernel unfold the whole matrix isomorphism, 210,662 heartbeats; the extensional proof checks in 15. Of the 57, this is the one the step could fix; 0 were projection lemmas and 2 were other defeq statements.

| | |
|---|---|
| operation | `kernel` |
| edits | 1 file, 1 proof |
| kept, reverted | kept 1, reverted 0 |
| builds | 2, green |

## Effect

The touched set is the one module, which is also where the whole saving sits.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/08`, the 1 touched module | 221.87G | — | — |
| `treant/09`, the same module | 86.74G | −60.9% | — |
| whole project | 8.2592e13 | −0.17% (imports +0.00%, elaboration −0.19%) | −2.35% |

## Verification

- Gate: 2 builds, green; the rebuild after the step is green, 9,851 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix, which ends here (stages 01–09): `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/08-instances..treant/09-kernel -- src`: 1 file, 2 insertions, 1 deletion. `-- src` leaves out the README that each branch carries.

- `src/New/Spanning/Unfolding/BesselFormula.lean`, `coe_unitSignEquiv`: `:= rfl` → `:= by ext <;> rfl`

## Where this sits

Previous stage: `treant/08-instances`. Next stage: `treant/10-modularize`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
