# Stage 1 — dead_commands

This branch is stage 1 of Treant's performance run on this project: deletes inert commands (`#check`, `example`, …). It is built on the base commit `686902ae1d`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

1 command.

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `base (686902ae1d)` | 84.57T | — | — |
| stage 1 (`treant/01-dead_commands`) | 84.56T | **−0.01%** | **−0.01%** |

Peak RSS mean / p99 / max: 6.86 / 7.72 / 9.63 GiB. Build disk: 7.10 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `base (686902ae1d)`. Next stage: `02-dead_theorems`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
