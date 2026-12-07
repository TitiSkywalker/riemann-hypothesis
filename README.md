# Stage 03 — dead_theorems

This branch is stage 03 of Treant's performance run on this project: Theorems and definitions nothing kept reaches are deleted; the whole drop is elaboration. It is built on `treant/02-dead_commands; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

356 dead theorems in 155 files (−5,075 / +0, 336 KB).

| | |
|---|---|
| operation | `dead_theorems` |
| edits | 356 dead theorems in 155 files (−5,075 / +0, 336 KB) |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 02 (`treant/02-dead_commands`) | 84.012 | — | -0.66% |
| stage 03 (`treant/03-dead_theorems`) | 84.012T | **-0.64%** | **-0.66%** |

Import loading 8.3242T; elaboration 75.688T. Per-module peak RSS over the modules common to every stage: mean 6.86 GiB, p50 6.79 GiB, p99 7.71 GiB, max 9.62 GiB, aggregate 5,499 GiB. Build disk 7.09 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/02-dead_commands..treant/03-dead_theorems` — see the commit.

## Where this sits

Previous stage: `treant/02-dead_commands`. Next stage: `treant/04-speedup_trials`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
