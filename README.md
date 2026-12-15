# Stage 7 — imports

This branch is stage 7 of Treant's performance run on this project: gives each file the exact set of imported modules it uses. It is built on `06-merge`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

314 edits in 82 files (605 reverted).

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `06-merge` | 81.36T | — | — |
| stage 7 (`treant/07-imports`) | 81.34T | **−0.03%** | **−3.82%** |

Peak RSS mean / p99 / max: 3.83 / 4.36 / 7.76 GiB. Build disk: 7.02 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `06-merge`. Next stage: `08-dead_modules`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
