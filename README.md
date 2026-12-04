# Stage 04 — merge

This branch is stage 04 of Treant's performance run on this project: it folds thin wrapper modules into the module they wrap. It is built on `treant/03-dead_theorems`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

Two of three planned wrappers were merged, with 10 import sites redirected: `Lib.Adelic.QuotientMeasure.Basic` into `Lib.General.Measure.IdempotentKernel`, and `Lib.ClassField.GaloisCohomology.ContinuousCocycles` into `Lib.ClassField.Places.GaloisDefs`.
The third, `Lib.Analytic.DirichletTheta`, was reverted in gate round 1 and is left for stage 11, which folds it into `Lib.Analytic.PolyaVinogradov` instead.

| | |
|---|---|
| operation | `merge` |
| edits | 14 files, 2 of 3 wrappers (2 modules deleted) |
| kept, reverted | kept 2, reverted 1 (`Lib.Analytic.DirichletTheta`) |
| builds | 4 (2 merge rounds), green |

## Effect

The touched set is the 14 modules; the two deleted wrappers count as zero afterwards, and their contents' cost now sits in the absorber.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/03`, the 14 touched modules | 572.75G | — | — |
| `treant/04`, the same 14 modules | 551.89G | −3.64% | — |
| whole project | 8.4014e13 | −0.03% (imports −0.26%, elaboration −0.00%) | −0.67% |

Most of the wrapper cost moves rather than disappears: `QuotientMeasure.Basic` 61.5G and `ContinuousCocycles` 58.3G are gone, while `IdempotentKernel` goes 15.5G → 67.0G and `GaloisDefs` 22.1G → 69.7G. The net is −20.9G, plus the two import headers no longer loaded.

## Verification

- Gate: 4 builds over 2 rounds, 1 wrapper reverted, green; the rebuild after the step is green, 9,852 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/03-dead_theorems..treant/04-merge -- src`: 14 files, 1,596 insertions, 1,590 deletions. `-- src` leaves out the README that each branch carries.

- deleted `Lib/Adelic/QuotientMeasure/Basic.lean` (−855 lines)
- deleted `Lib/ClassField/GaloisCohomology/ContinuousCocycles.lean` (−725 lines)
- the absorbers and 10 import lines carry the contents and the redirection

## Where this sits

Previous stage: `treant/03-dead_theorems`. Next stage: `treant/05-speedup_trials`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
