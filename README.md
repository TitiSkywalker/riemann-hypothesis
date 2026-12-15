# Stage 9 — instances

This branch is stage 9 of Treant's performance run on this project: adds shortcut instances for slow, repeated typeclass searches. It is built on `08-dead_modules`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

0 shortcuts (31 statements, 6 judged).

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `08-dead_modules` | 81.34T | — | — |
| stage 9 (`treant/09-instances`) | 81.34T | **0** | **−3.82%** |

Peak RSS mean / p99 / max: 3.83 / 4.36 / 7.76 GiB. Build disk: 7.02 GB.

## Verification

The build gate is green. The statement guard of the five theorems in `Main` and `Challenge` is byte-identical to base and the axioms are unchanged.

## Where this sits

Previous stage: `08-dead_modules`. Next stage: `none (final)`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
