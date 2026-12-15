# Stage 6 — merge

This branch is stage 6 of Treant's performance run on this project: folds thin wrapper modules into what they wrap. It is built on `05-privatize`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

3 wrappers, 17 files.

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `05-privatize` | 81.38T | — | — |
| stage 6 (`treant/06-merge`) | 81.36T | **−0.02%** | **−3.79%** |

Peak RSS mean / p99 / max: 3.84 / 4.36 / 7.74 GiB. Build disk: 7.02 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `05-privatize`. Next stage: `07-imports`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
