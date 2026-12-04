# Stage 10 — modularize

This branch is stage 10 of Treant's performance run on this project: it turns the library into `module` files and repairs the proofs the module system breaks. It is built on `treant/09-kernel`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

799 files became `module` files: the 798 of `Lib` and `New`, plus `src/Statements.lean`; their imports are now written one by one and marked `public`.
50 repair edits in 28 files were needed, all found automatically by comparing each file with its non-module version: `backward.proofsInPublic` 12, `exact by` 11, `import all` 10, autoParam binder 9, field case 2, implicit argument 2, and one each of twin proof term, module dependency, definition lemma and instance budget. One file also got `backward.proofsInPublic` by the cost rule, because as a module it cost far more than as a plain file.

| | |
|---|---|
| operation | `modularize` |
| edits | 799 files, 50 repair edits in 28 files |
| kept, reverted | kept 50 repairs, reverted 0 |
| builds | 12, green |

## Effect

The touched set is the 799 modules, essentially the whole project, so the step's own share equals the whole-tree share.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/09`, the 799 touched modules | 8.2716e13 | — | — |
| `treant/10`, the same 799 modules | 7.9827e13 | −3.49% | — |
| whole project | 7.9713e13 | −3.49% (imports −17.24%, elaboration −1.95%) | −5.75% |

The gain is the header: an ordinary file that imports Mathlib also loads Mathlib's private parts, a `module` file loads only the public ones, so import loading falls 17.2%. Elaboration falls 1.95% as well.

| largest drops | previous | this stage | change |
|---|---|---|---|
| `Lib.GaloisRep.TaylorWiles` | 357.0G | 211.6G | −40.7% |
| `New.OneLift.ComparisonOperator.GluingMaps` | 582.1G | 482.4G | −17.1% |
| `Lib.GaloisRep.BaseChange.CommutingHeckeFamilies` | 194.6G | 115.6G | −40.6% |
| `Lib.Weil.MixedModel.FockSections` | 139.7G | 95.8G | −31.4% |

Three modules rise: `New.OneLift.HeckeValues.TwistedValueHeights` +13.4% (no repair edit; costlier as a module), `Lib.LocalGL.Green.HallAlgebra` +3.8% (proofs in public), `New.Spanning.Unfolding.Climbing` +3.6% (instance budget).

## Verification

- Gate: 12 builds, `lake build` green.
- Build: the from-scratch build of the ten-stage prefix is green, rc=0, 9,851 jobs (`experiments/treant-perf/meas/base_perf_mod_final_build.*` on `main`).
- Statement guard and axioms: byte-equal to base over the ten-stage prefix, which ends here: `meas/guard_base_perf_mod.txt` and `meas/axioms_base_perf_mod.txt` on `main`.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.
- Round trip: the ten stage patches applied to a fresh clone of `686902ae1d` reproduce this tree exactly (`meas/base_perf_mod_roundtrip.txt`).

## The diff

`git diff treant/09-kernel..treant/10-modularize -- src`: 799 files, 49,483 insertions, 2,880 deletions. `-- src` leaves out the README that each branch carries.

The insertions are the module lines and 45,313 `public import` lines. Largest files by insertions: `New/Determinant/Exchange/NegativeIndices.lean` +422/−1, `New/OneLift/FalseLifts/HyperbolicPlaneStep.lean` +410/−6, `New/UpperBound/Objects/AuxiliaryPair.lean` +403/−7, `New/UpperBound/Seesaw/AdmissibleCombinations.lean` +366/−4.

## Where this sits

Previous stage: `treant/09-kernel`. Next stage: `treant/11-merge`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
