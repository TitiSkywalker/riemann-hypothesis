# Stage 02 — dead_commands

This branch is stage 02 of Treant's performance run on this project: it deletes commands that do nothing. It is built on `treant/01-dead_modules`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

One inert command was found and removed: `to_additive_name_hint Quot AddQuot` in `Lib/Adelic/QuotientMeasure/Basic.lean`, two lines.
It registers a name hint that no later declaration uses, so removing it cannot change elaboration or check anything.

| | |
|---|---|
| operation | `dead_commands` |
| edits | 1 file, 1 command |
| kept, reverted | kept 1, reverted 0 |
| builds | 3, green |

## Effect

The touched module is the one file, and it costs the same before and after: a name hint is a command, and it registers nothing that elaboration checks.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/01-dead_modules`, 1 touched module | 63.149G | — | — |
| `treant/02-dead_commands`, same module | 63.148G | −0.002% (noise) | — |
| whole project | 8.4577e13 | +0.0007% (noise) | 0.00% |

Unit: instructions retired by elaboration; G = 1e9 instructions; `Lib.Cohomology.LerayHirsch` excluded.

## Verification

- Gate: 3 builds, green; the rebuild after the step is green, 9,854 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/01-dead_modules..treant/02-dead_commands -- src`: 1 file, 0 insertions, 2 deletions. `-- src` leaves out the README that each branch carries.

## Where this sits

Previous stage: `treant/01-dead_modules`. Next stage: `treant/03-dead_theorems`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
