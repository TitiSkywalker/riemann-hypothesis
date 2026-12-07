# Stage 08 — dead_modules (second pass)

This branch is stage 08 of Treant's performance run on this project: Nothing was orphaned by the import edits; the tree is byte-identical to stage 07. It is built on `treant/07-imports; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

0 of 803 modules deleted (the tree is unchanged).

| | |
|---|---|
| operation | `dead_modules (second pass)` |
| edits | 0 of 803 modules deleted (the tree is unchanged) |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 07 (`treant/07-imports`) | 79.673 | — | -5.79% |
| stage 08 (`treant/08-dead_modules`) | 79.673T | **+0.00%** | **-5.79%** |

Import loading 6.8757T; elaboration 72.797T. Per-module peak RSS over the modules common to every stage: mean 3.81 GiB, p50 3.78 GiB, p99 4.34 GiB, max 7.75 GiB, aggregate 3,059 GiB. Build disk 6.44 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/07-imports..treant/08-dead_modules` — see the commit.

## Where this sits

Previous stage: `treant/07-imports`. Next stage: `treant/09-instances`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
