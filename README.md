# Stage 04 — speedup_trials

This branch is stage 04 of Treant's performance run on this project: Single small tactic edits, each compiled alone under `perf stat` and kept only if its file got measurably cheaper. It is built on `treant/03-dead_theorems; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

1,403 edits in 542 files (−1,512 / +1,398) of 78,170 candidates.

| | |
|---|---|
| operation | `speedup_trials` |
| edits | 1,403 edits in 542 files (−1,512 / +1,398) of 78,170 candidates |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 03 (`treant/03-dead_theorems`) | 82.693 | — | -2.22% |
| stage 04 (`treant/04-speedup_trials`) | 82.693T | **-1.57%** | **-2.22%** |

Import loading 8.3241T; elaboration 74.369T. Per-module peak RSS over the modules common to every stage: mean 6.85 GiB, p50 6.79 GiB, p99 7.63 GiB, max 9.62 GiB, aggregate 5,496 GiB. Build disk 7.08 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/03-dead_theorems..treant/04-speedup_trials` — see the commit.

## Where this sits

Previous stage: `treant/03-dead_theorems`. Next stage: `treant/05-modularize`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
