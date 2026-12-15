# Stage 8 — dead_modules

This branch is stage 8 of Treant's performance run on this project: deletes modules the import edits orphaned. It is built on `07-imports`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

0 of 801 modules.

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `07-imports` | 81.34T | — | — |
| stage 8 (`treant/08-dead_modules`) | 81.34T | **0** | **−3.82%** |

Peak RSS mean / p99 / max: 3.83 / 4.36 / 7.76 GiB. Build disk: 7.02 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `07-imports`. Next stage: `09-instances`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
