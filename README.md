# Stage 07 — dead_modules

This branch is stage 07 of Treant's performance run on this project: it runs the dead-module pass again, now that the import edits have orphaned modules. It is built on `treant/06-imports`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

One module of 802 fell out of reach and was deleted: `New.Spanning.RemainingTerms.Denominators`, 2,402 bytes and 49 lines.
It is reachable from no library root once stage 06 gave every file its exact imports, which is why the first dead-module pass could not see it.

| | |
|---|---|
| operation | `dead_modules` |
| edits | 1 file, 1 of 802 modules |
| kept, reverted | kept 1, reverted 0 |
| builds | 2, green |

## Effect

The touched set is the deleted module alone, so its cost is now zero; the whole-project share is the import header that is no longer loaded.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/06`, the 1 touched module | 10.46G | — | — |
| `treant/07`, the same module | gone | −100% | — |
| whole project | 8.2769e13 | −0.01% (imports −0.13%, elaboration +0.00%) | −2.14% |

## Verification

- Gate: 1 build in the step, 0 restored; with the rebuild that is 2 builds, green, 9,851 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/06-imports..treant/07-dead_modules -- src`: 1 file, 0 insertions, 49 deletions. `-- src` leaves out the README that each branch carries.

- deleted `src/New/Spanning/RemainingTerms/Denominators.lean`

## Where this sits

Previous stage: `treant/06-imports`. Next stage: `treant/08-instances`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
