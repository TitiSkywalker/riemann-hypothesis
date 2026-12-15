# Stage 2 — dead_theorems

This branch is stage 2 of Treant's performance run on this project: deletes theorems and definitions nothing kept reaches. It is built on `01-dead_commands`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

356 declarations in 155 files.

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `01-dead_commands` | 84.56T | — | — |
| stage 2 (`treant/02-dead_theorems`) | 84.01T | **−0.65%** | **−0.66%** |

Peak RSS mean / p99 / max: 6.86 / 7.71 / 9.62 GiB. Build disk: 7.09 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `01-dead_commands`. Next stage: `03-speedup_trials`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
