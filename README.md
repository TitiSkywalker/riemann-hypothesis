# Stage 4 — modularize

This branch is stage 4 of Treant's performance run on this project: turns `Lib` and `New` into `module` files, repairing the proofs the module system breaks. It is built on `03-speedup_trials`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

801 files, 1 repair edit; 801 proofsInPublic stripped, 66 added back.

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `03-speedup_trials` | 82.69T | — | — |
| stage 4 (`treant/04-modularize`) | 81.38T | **−1.59%** | **−3.78%** |

Peak RSS mean / p99 / max: 3.83 / 4.36 / 7.74 GiB. Build disk: 7.02 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `03-speedup_trials`. Next stage: `05-privatize`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
