# Stage 06 — imports

This branch is stage 06 of Treant's performance run on this project: it gives each file exactly the imported modules it uses. It is built on `treant/05-speedup_trials`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

372 import edits were made across 88 files and none were reverted; the resulting tree differs in 82 files.
Each edit adds a module whose declarations the file actually names, and removes or keeps imports by exact need rather than by what the transitive headers happened to provide.

| | |
|---|---|
| operation | `imports` |
| edits | 372 import edits, 82 files changed |
| kept, reverted | kept 372, reverted 0 |
| builds | 3, green |

## Effect

The touched set is those 82 modules; the gain is almost entirely in the import headers.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/05`, the 82 touched modules | 6.7167e12 | — | — |
| `treant/06`, the same 82 modules | 6.7117e12 | −0.074% | — |
| whole project | 8.2778e13 | −0.01% (imports −0.10%, elaboration −0.00%) | −2.13% |

## Verification

- Gate: 3 builds, 0 reverted, green; the rebuild after the step is green, 9,852 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/05-speedup_trials..treant/06-imports -- src`: 82 files, 303 insertions, 57 deletions. `-- src` leaves out the README that each branch carries.

- `src/Statements.lean` +57/−1
- `src/New/Main.lean` +16/−1
- `New/OneLift/HeckeValues/CentralAction.lean` +9/−2
- `Lib/ClassField/LocalDuality/CrystallineDuality.lean` +9/−1

The insertions outnumber the deletions because a file that named its needs directly imports more modules than it did through a broad header.

## Where this sits

Previous stage: `treant/05-speedup_trials`. Next stage: `treant/07-dead_modules`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
