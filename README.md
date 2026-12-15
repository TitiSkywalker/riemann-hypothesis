# Stage 3 — speedup_trials

This branch is stage 3 of Treant's performance run on this project: drops `simp` arguments that do not change the goal, `simpa` → term, `nlinarith` → `linarith`, kept only if the file gets measurably cheaper. It is built on `02-dead_theorems`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

1,403 edits in 542 files.

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `02-dead_theorems` | 84.01T | — | — |
| stage 3 (`treant/03-speedup_trials`) | 82.69T | **−1.57%** | **−2.22%** |

Peak RSS mean / p99 / max: 6.85 / 7.63 / 9.62 GiB. Build disk: 7.08 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `02-dead_theorems`. Next stage: `04-modularize`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
