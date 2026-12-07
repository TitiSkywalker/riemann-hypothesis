# Stage 09 — instances

This branch is stage 09 of Treant's performance run on this project: Each module's slow repeated typeclass searches are screened and the surviving shortcuts judged on the module's own instruction count; placement local, one batch build. It is built on `treant/08-dead_modules; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

12 local shortcut instances in 12 modules (+315 lines), every module traced.

| | |
|---|---|
| operation | `instances` |
| edits | 12 local shortcut instances in 12 modules (+315 lines), every module traced |

## Effect

Whole tree, one thread per module, `perf stat -e instructions:u`.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| stage 08 (`treant/08-dead_modules`) | 79.551 | — | -5.94% |
| stage 09 (`treant/09-instances`) | 79.551T | **-0.15%** | **-5.94%** |

Import loading 6.8757T; elaboration 72.675T. Per-module peak RSS over the modules common to every stage: mean 3.81 GiB, p50 3.78 GiB, p99 4.36 GiB, max 7.75 GiB, aggregate 3,058 GiB. Build disk 6.54 GB.

## Verification

The build gate is green and nothing was restored. The statement guard of `Main` and `Challenge` (the five kept theorems) is byte-identical to `686902ae1d`, and the axioms are unchanged. `Lib.Cohomology.LerayHirsch` fails synchronous elaboration in every tree including the base, and is excluded from every total.

## The diff

`git diff treant/08-dead_modules..treant/09-instances` — see the commit.

## Where this sits

Previous stage: `treant/08-dead_modules`. Next stage: none — this is the final tree of the run. Whole run: [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

[The project's own README](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).
