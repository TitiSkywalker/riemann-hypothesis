# Stage 01 — dead_modules

This branch is stage 01 of Treant's performance run on this project: it deletes the modules that nothing kept reaches. It is built on `686902ae1d`, the project before the community's own clean-up; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

The step read the import graph of all 806 files, built the reachability set from the libraries' roots, and found every one of the 804 modules reachable.
One build (52 s) confirmed it; nothing was edited, so this branch is an empty commit on base.

| | |
|---|---|
| operation | `dead_modules` |
| edits | 0 files, 0 of 804 modules |
| kept, reverted | kept 0, reverted 0 (nothing was dead) |
| builds | 1, green |

## Effect

Nothing moved, as expected when no module leaves. The figure below drifts by 0.0007%, which is repeat-run noise (runs agree within ±0.02%).

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `686902ae1d` (base) | 8.4577e13 | — | — |
| `treant/01-dead_modules` | 8.4576e13 | −0.0007% (noise) | 0.00% |

Unit: instructions retired by elaboration, whole project, `Lib.Cohomology.LerayHirsch` excluded.

## Verification

- Gate: 1 build, green; the rebuild after the step is green, 9,854 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), artifacts `meas/guard_base_perf.txt` and `meas/axioms_base_perf.txt` under `experiments/treant-perf/` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, the only source file with `sorry`, exactly as in base.

## The diff

`git diff 686902ae1d..treant/01-dead_modules -- src`: 0 files, 0 insertions, 0 deletions. `-- src` leaves out the README that each branch carries.

## Where this sits

Previous stage: `686902ae1d` (base). Next stage: `treant/02-dead_commands`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
