# Stage 01 — dead_modules

This branch is stage 01 of Treant's performance run on this project: Every module of the project is reachable from the roots, so the step had nothing to delete and its patch is empty. It is built on the project at `686902ae1d`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

0 of 804 modules deleted (the tree is unchanged).

| | |
|---|---|
| operation | `dead_modules` |
| edits | 0 of 804 modules deleted (the tree is unchanged) |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|

| stage 01 (`treant/01-dead_modules`) | 84.555T | **-0.02%** | **-0.02%** |

Import loading 8.3241T; elaboration 76.231T. Per-module peak RSS over the modules common to every stage: mean 6.86 GiB, p50 6.79 GiB, p99 7.64 GiB, max 9.63 GiB, aggregate 5,498 GiB. Build disk 7.10 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff main..treant/01-dead_modules` — see the commit.

## Where this sits

Previous stage: the base `686902ae1d`. Next stage: `treant/02-dead_commands`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
