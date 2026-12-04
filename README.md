# Stage 11 — merge

This branch is stage 11 of Treant's performance run on this project: it folds one wrapper module that the `module` conversion left thin into the module it wraps. It is built on `treant/10-modularize`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

The single wrapper the second pass found was merged: `Lib.Analytic.DirichletTheta` into `Lib.Analytic.PolyaVinogradov`, with 1 import site redirected.
This is the wrapper stage 04 deferred; after the conversion it is thin enough to fold, and the second pass finds nothing else to merge.

| | |
|---|---|
| operation | `merge` |
| edits | 3 files, 1 of 1 wrappers (1 module deleted) |
| kept, reverted | kept 1, reverted 0 |
| builds | 3, green |

## Effect

The touched set is the wrapper, its absorber and one redirected import; the wrapper counts as zero afterwards.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/10`, the 3 touched modules | 145.22G | — | — |
| `treant/11`, the same set (deleted wrapper as zero) | 136.32G | −6.12% | — |
| whole project | 7.9705e13 | −0.01% (imports −0.12%, elaboration +0.00%) | −5.76% |

`DirichletTheta` cost 46.7G on its own; `PolyaVinogradov` goes 24.1G → 61.9G, so the wrapper's contents cost 37.8G inside the absorber and the net is −8.9G, plus the header.

## Verification

- Gate: 3 builds, 0 reverted, green; the rebuild after the step is green, 9,850 jobs.
- Statement guard and axioms: byte-equal to base over the twelve-stage prefix, which ends at stage 12: `experiments/treant-perf/meas/guard_base_perf_mod12.txt` and `axioms_base_perf_mod12.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/10-modularize..treant/11-merge -- src`: 3 files, 544 insertions, 605 deletions. `-- src` leaves out the README that each branch carries.

- deleted `src/Lib/Analytic/DirichletTheta.lean`
- `Lib/Analytic/PolyaVinogradov.lean` absorbs it
- `Lib/Analytic/QuadraticTwist.lean` has its import redirected

## Where this sits

Previous stage: `treant/10-modularize`. Next stage: `treant/12-imports`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
