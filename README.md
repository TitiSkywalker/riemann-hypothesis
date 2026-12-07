# Stage 05 — modularize

This branch is stage 05 of Treant's performance run on this project: Each file lists the modules it uses as `public import`s instead of importing its library's aggregate header; a file whose `variable` embeds a proof is shared, not copied into every consumer. It is built on `treant/04-speedup_trials; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

802 `Lib`/`New` files turned into `module` files, 53 repair edits in 28 files (−2,637 / +49,034).

| | |
|---|---|
| operation | `modularize` |
| edits | 802 `Lib`/`New` files turned into `module` files, 53 repair edits in 28 files (−2,637 / +49,034) |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 04 (`treant/04-speedup_trials`) | 79.689 | — | -5.78% |
| stage 05 (`treant/05-modularize`) | 79.689T | **-3.63%** | **-5.78%** |

Import loading 6.8901T; elaboration 72.799T. Per-module peak RSS over the modules common to every stage: mean 3.82 GiB, p50 3.78 GiB, p99 4.34 GiB, max 7.75 GiB, aggregate 3,063 GiB. Build disk 6.20 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/04-speedup_trials..treant/05-modularize` — see the commit.

## Where this sits

Previous stage: `treant/04-speedup_trials`. Next stage: `treant/06-merge`. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
