# Stage 08 — instances

This branch is stage 08 of Treant's performance run on this project: it adds shortcut instances for typeclass searches that are repeated and slow. It is built on `treant/07-dead_modules`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

81 candidate shortcuts were tried over 2 rounds on the 22 modules the profiler traced, and 2 were accepted: `StarAddMonoid (LocProd T)` in `New.Spanning.MainTerm.SiegelTopBound` and `CoeT (GL ι ℂ_[p]) P (Matrix …)` in `Lib.PadicHodge.Crystalline.HodgeTateJumps`.
A shortcut is a concrete instance in front of the search's answer; it is kept only if its module gets cheaper. The other 79 were rejected: the goal does not elaborate at the declaration, no search succeeds, the shortcut cannot be placed or synthesized, or the gain is too small.

| | |
|---|---|
| operation | `instances` |
| edits | 2 files, 2 shortcut instances |
| kept, reverted | kept 2, rejected 79 candidates |
| builds | 4 (2 rounds), green |

## Effect

The touched set is the two modules; −6.85% on them is −0.05% of the project, because together they are about 6% of its instructions.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/07`, the 2 touched modules | 511.31G | — | — |
| `treant/08`, the same 2 modules | 476.29G | −6.85% | — |
| whole project | 8.2730e13 | −0.05% (imports +0.01%, elaboration −0.05%) | −2.18% |

| module | previous | this stage | change |
|---|---|---|---|
| `New.Spanning.MainTerm.SiegelTopBound` | 277.5G | 254.9G | −8.2% |
| `Lib.PadicHodge.Crystalline.HodgeTateJumps` | 233.8G | 221.4G | −5.3% |

## Verification

- Gate: 4 builds over 2 rounds, green; the rebuild after the step is green, 9,851 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/07-dead_modules..treant/08-instances -- src`: 2 files, 6 insertions, 0 deletions. `-- src` leaves out the README that each branch carries.

- `Lib/PadicHodge/Crystalline/HodgeTateJumps.lean` +3 (`instShortcutCoeTMatrixCloseda8fcf7`)
- `New/Spanning/MainTerm/SiegelTopBound.lean` +3 (`instShortcutStarAddMonoidLocProdClosed6c5104`)

## Where this sits

Previous stage: `treant/07-dead_modules`. Next stage: `treant/09-kernel`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
