# Stage 5 — privatize

This branch is stage 5 of Treant's performance run on this project: marks declarations private when no other module uses them; build-gated, kept declarations excluded. It is built on `04-modularize`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

2 marks in 1 file.

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `04-modularize` | 81.38T | — | — |
| stage 5 (`treant/05-privatize`) | 81.38T | **+0.00%** | **−3.78%** |

Peak RSS mean / p99 / max: 3.84 / 4.36 / 7.73 GiB. Build disk: 7.02 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `04-modularize`. Next stage: `06-merge`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
