# Stage 02 — dead_commands

This branch is stage 02 of Treant's performance run on this project: One inert command (`#check`-style) outside the roots was removed; the change is at the measurement's noise floor. It is built on `treant/01-dead_modules; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

1 inert command in 1 file (−2 / +0 lines).

| | |
|---|---|
| operation | `dead_commands` |
| edits | 1 inert command in 1 file (−2 / +0 lines) |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 01 (`treant/01-dead_modules`) | 84.556 | — | -0.02% |
| stage 02 (`treant/02-dead_commands`) | 84.556T | **+0.00%** | **-0.02%** |

Import loading 8.3245T; elaboration 76.231T. Per-module peak RSS over the modules common to every stage: mean 6.86 GiB, p50 6.79 GiB, p99 7.72 GiB, max 9.63 GiB, aggregate 5,503 GiB. Build disk 7.10 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/01-dead_modules..treant/02-dead_commands` — see the commit.

## Where this sits

Previous stage: `treant/01-dead_modules`. Next stage: `treant/03-dead_theorems`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
