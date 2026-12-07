# Stage 07 — imports

This branch is stage 07 of Treant's performance run on this project: On a module tree most of this work is already done by modularize, so only a small refinement survives the build gate. It is built on `treant/06-merge; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

3,907 import clauses in 172 files, 629 reverted (−3,598 / +373).

| | |
|---|---|
| operation | `imports` |
| edits | 3,907 import clauses in 172 files, 629 reverted (−3,598 / +373) |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 06 (`treant/06-merge`) | 79.673 | — | -5.79% |
| stage 07 (`treant/07-imports`) | 79.673T | **-0.01%** | **-5.79%** |

Import loading 6.8757T; elaboration 72.797T. Per-module peak RSS over the modules common to every stage: mean 3.81 GiB, p50 3.78 GiB, p99 4.34 GiB, max 7.75 GiB, aggregate 3,059 GiB. Build disk 6.44 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/06-merge..treant/07-imports` — see the commit.

## Where this sits

Previous stage: `treant/06-merge`. Next stage: `treant/08-dead_modules`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
