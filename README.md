# Treant performance run: how this tree was optimized

> Treant is an optimizer for Lean projects. This fork holds its result on this project, one stage per branch (`treant/01`…`treant/09`), starting from `686902ae1d`, the 806-file version before the community's clean-up. Every number is instructions retired by Lean's own elaboration, measured module by module, so it does not depend on machine load.

## Result

**The optimized tree needs 5.94% fewer instructions and 44.5% less aggregated RSS to elaborate than `686902ae1d`, with the same root statements and base axioms; the build disk drops by 13.3%.**

| tree | instructions | peak RSS mean | peak RSS p99 | peak RSS max | build disk |
|---|---|---|---|---|---|
| `686902ae1d` (base) | 84.57T | 6.87 GiB | 7.69 GiB | 9.63 GiB | 7.54 GB |
| **final (`treant/09-instances`)** | **79.55T (−5.94%)** | **3.81 GiB (−44.5%)** | **4.36 GiB (−43.3%)** | **7.75 GiB (−19.5%)** | **6.54 GB (−13.3%)** |

Peak RSS is the largest peak resident set of a single module; aggregated RSS is the sum of every module's peak, each compiled alone. Import loading falls 17.49% and elaboration 4.45%. The memory drop is the `module` conversion: an ordinary file that imports Mathlib also loads Mathlib's private parts (3.45 GiB); a `module` file loads only the public ones (1.69 GiB).

**How it is measured.** Each module is re-elaborated alone, on one thread, with synchronous elaboration (`lean -j1 -DElab.async=false` plus the lakefile options) against the tree's own compiled files, under `perf stat -e instructions:u`; peak RSS is that run's kernel-reported maximum (`wait4`), and the aggregated figure sums it over modules. The import column of the measurement repeats the run on the header alone. Repeat runs agree within ±0.02%. `Lib.Cohomology.LerayHirsch` fails under synchronous elaboration in every tree, base included, and is excluded everywhere.

## What was optimized

Nine operations, in the order they ran. Instructions are that step's own share of the whole-project cost.

| operation | what it does | edits | instructions | peak RSS mean | peak RSS p99 | peak RSS max | build disk |
|---|---|---|---|---|---|---|---|
| dead_modules | deletes modules no kept file reaches | 0 of 804 modules | 84.56T (−0.02%) | 6.86 GiB | 7.64 GiB | 9.63 GiB | 7.10 GB |
| dead_commands | deletes inert commands (`#check`, …) | 1 command | 84.56T (+0.00%) | 6.86 GiB | 7.72 GiB | 9.63 GiB | 7.10 GB |
| dead_theorems | deletes theorems and definitions nothing kept reaches | 356 declarations in 155 files | 84.01T (−0.64%) | 6.86 GiB | 7.71 GiB | 9.62 GiB | 7.09 GB |
| speedup_trials | drops `simp` arguments that do not change the goal, `simpa` → term, `nlinarith` → `linarith`, kept only if the file gets measurably cheaper | 1,403 edits in 542 files | 82.69T (−1.57%) | 6.85 GiB | 7.63 GiB | 9.62 GiB | 7.08 GB |
| modularize | turns `Lib` and `New` into `module` files, repairing the proofs the module system breaks | 802 files, 53 repairs in 28 | 79.69T (−3.63%) | 3.82 GiB | 4.34 GiB | 7.75 GiB | 6.20 GB |
| merge | folds thin wrapper modules into what they wrap | 1 wrapper | 79.68T (−0.01%) | 3.82 GiB | 4.35 GiB | 7.75 GiB | 6.20 GB |
| imports | gives each file the exact set of imported modules it uses | 3,907 edits in 172 files (629 reverted) | 79.67T (−0.01%) | 3.81 GiB | 4.34 GiB | 7.75 GiB | 6.44 GB |
| dead_modules (second pass) | deletes what the import edits orphaned | 0 of 803 modules | 79.67T (+0.00%) | 3.81 GiB | 4.34 GiB | 7.75 GiB | 6.44 GB |
| instances | adds shortcut instances for slow, repeated typeclass searches | 12 shortcuts in 12 modules (every module traced) | 79.55T (−0.15%) | 3.81 GiB | 4.36 GiB | 7.75 GiB | 6.54 GB |
| **whole tree, after stage 09** |  |  | **79.55T (−5.94%)** | **3.81 GiB (−44.5%)** | **4.36 GiB (−43.3%)** | **7.75 GiB (−19.5%)** | **6.54 GB (−13.3%)** |

Every stage was measured on its own rebuilt tree — instructions (full and header-only), per-module peak RSS and build disk — not only at checkpoints. The stage trees were reconstructed by reverse-applying the stage patches, each built green before measuring, and the numbers reproduce to within 0.04%. The base row's import figure reads about 0.3% high because import cost depends slightly on the tree's absolute path length and the base was built elsewhere.

The two structural operations dominate: deleting unused theorems and definitions, and converting to `module` files. Once `module` files are in place, re-running `merge` and `imports` adds almost nothing.

| where | shortcut or fix | module cost |
|---|---|---|
| `SiegelTopBound` | `StarAddMonoid (LocProd T)` | 283.3G → 261.1G (−7.8%) |
| `HodgeTateJumps` | `CoeT (GL ι ℂ_[p]) P (Matrix …)` | 236.0G → 224.1G (−5.0%) |
| `BesselFormula` | `(unitSignEquiv n u : GL n ℂ) = u := rfl` → `by ext <;> rfl` | 221.9G → 86.7G |

## Per module

785 modules got cheaper and 14 more expensive; 4 are gone (3 folded by merge, 1 deleted as dead).

| module | base | final | change |
|---|---|---|---|
| `New.Determinant.Exchange.OneSquare` | 239.4G | 83.0G | −65.3% |
| `Lib.ClassField.HeckeCharacter.SplittingCharacters` | 77.1G | 14.4G | −81.3% |
| `New.Spanning.Unfolding.BesselFormula` | 221.9G | 84.4G | −62.0% |
| `Lib.ClassField.Global.AlbertBrauerHasseNoether` | 163.3G | 73.2G | −55.2% |
| `Lib.LocalGL.Green.LabelCharacters` | 138.1G | 77.8G | −43.7% |
| `Lib.GaloisRep.TaylorWiles` | 359.8G | 211.7G | −41.2% |
| `Lib.GaloisRep.BaseChange.CommutingHeckeFamilies` | 197.3G | 115.5G | −41.5% |
| `Lib.Shimura.ThetaNormality.RiemannRelation` | 201.2G | 124.3G | −38.2% |
| `Lib.Shimura.ThetaModuli.FamilyFromPoints` | 308.7G | 193.6G | −37.3% |
| `New.OneLift.ComparisonOperator.GluingMaps` | 620.5G | 482.4G | −22.3% |

| module | base | final | change | why |
|---|---|---|---|---|
| `Lib.General.Measure.IdempotentKernel` | 15.5G | 65.2G | +320% | absorbed `QuotientMeasure.Basic` by merge |
| `Lib.ClassField.Places.GaloisDefs` | 22.1G | 67.0G | +203% | absorbed `ContinuousCocycles` by merge |
| `Lib.Analytic.PolyaVinogradov` | 26.7G | 61.9G | +132% | absorbed `DirichletTheta` by merge |
| `New.OneLift.HeckeValues.TwistedValueHeights` | 325.8G | 367.2G | +12.7% | no repair edit; costlier as a module |
| `Lib.LocalGL.Green.HallAlgebra` | 383.9G | 395.5G | +3.0% | proofs-in-public option |
| `Lib.PadicHodge.Characters` | 272.0G | 275.7G | +1.4% | — |

The three largest rises absorbed a merged wrapper, so their figure now includes the wrapper's cost.

## Verification

- **Round trip.** The 12 stage patches, applied in order to a fresh clone of `686902ae1d`, reproduce this tree exactly.
- **From-scratch build.** `lake build Lib New Main Challenge` is green, 9,850 jobs.
- **Statement guard.** The statements of the five theorems in `Main` and `Challenge` are byte-equal to base.
- **Axioms.** `[propext, Classical.choice, Quot.sound]`, unchanged.
- **`sorry`.** Five warnings, all in `Challenge.lean`, exactly as in base.
- **Size.** 804 → 800 files, 477,144 → 515,640 lines, 23,956 → 23,601 declarations. Lines grow because `module` files list their Mathlib imports one by one.

## Per-stage detail

Branches `treant/01`…`treant/12`, each with its own README: what it changed, its counts, its effect and the diff to its predecessor.

The experiment artifacts (per-step patches and reports, measurement tables, configs, scripts) are under `experiments/treant-perf/`.

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text this fork's `a18a350c3e` carried).

## License

This fork is licensed under the Apache License, Version 2.0 (see [LICENSE](LICENSE)), the license of the upstream project. The modifications made in this fork are Copyright 2026 Guchan Li and are released under the same license; [NOTICE](NOTICE) keeps the upstream copyright and attribution notices and describes the modifications.
