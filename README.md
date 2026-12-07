# Stage 06 — merge

This branch is stage 06 of Treant's performance run on this project: The folded code is elaborated by its hosts, so the common-module cost rises slightly while the tree total falls. It is built on `treant/05-modularize; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

1 wrapper module folded into what it wraps (3 files, −605 / +544).

| | |
|---|---|
| operation | `merge` |
| edits | 1 wrapper module folded into what it wraps (3 files, −605 / +544) |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 05 (`treant/05-modularize`) | 79.679 | — | -5.79% |
| stage 06 (`treant/06-merge`) | 79.679T | **-0.01%** | **-5.79%** |

Import loading 6.8815T; elaboration 72.797T. Per-module peak RSS over the modules common to every stage: mean 3.82 GiB, p50 3.78 GiB, p99 4.35 GiB, max 7.75 GiB, aggregate 3,062 GiB. Build disk 6.20 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/05-modularize..treant/06-merge` — see the commit.

## Where this sits

Previous stage: `treant/05-modularize`. Next stage: `treant/07-imports`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
