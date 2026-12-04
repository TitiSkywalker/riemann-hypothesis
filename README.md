# Treant performance run: how this tree was optimized

> **What this is.** Treant is an optimizer for Lean projects. This fork holds its result on this project, one branch per optimization step, each on top of the one before, starting from `686902ae1d` (the 806-file version, before the community's clean-up). Every number below is instructions retired by Lean's own elaboration, measured module by module, so it does not depend on machine load. The original README of the project is at the bottom.

## Result

**The optimized tree needs 5.74% fewer instructions to elaborate than `686902ae1d`, with the same theorems, the same statements and the same axioms.**

| tree | total | import loading | elaboration |
|---|---|---|---|
| `686902ae1d` (base) | 8.4577e13 | 8.3473e12 (9.9%) | 7.6229e13 |
| performance line without `module` conversion (9 steps) | 8.2610e13 (−2.33%) | | |
| **final (`treant/12-imports`)** | **7.9723e13 (−5.74%)** | 6.8875e12 (−17.49%) | 7.2835e13 (−4.45%) |

Memory and disk move the same way:

| | base | final | change |
|---|---|---|---|
| peak RSS per module, median | 6.71 GiB | **3.68 GiB** | −45% |
| peak RSS per module, p99 | 7.67 GiB | 4.22 GiB | −45% |
| peak RSS per module, sum | 5,439 GiB | 2,937 GiB | **−46.0%** |
| `.lake/build` of the project's own modules | 7.64 GB | 6.63 GB | −13.3% |

The memory drop is the `module` conversion: an ordinary file that imports Mathlib also loads Mathlib's private parts (3.45 GiB); a `module` file loads only the public ones (1.69 GiB). Almost a module's whole footprint is its imports, not its elaboration.

**How it is measured.** Each module is re-elaborated alone, on one thread, with synchronous elaboration (`lean -j1 -DElab.async=false` plus the lakefile options) against the tree's own compiled files, under `perf stat -e instructions:u`. The import column repeats that for the header alone; elaboration is the difference. Repeat runs agree within ±0.02%. `Lib.Cohomology.LerayHirsch` fails under synchronous elaboration in every tree, base included, so it is excluded everywhere. Memory is each `lean` run's peak RSS from the kernel's own accounting, read with `wait4`, so it too is load-independent.

## What was optimized

Ten operations, in the order they ran. The effect column is that step's own share of the whole-project cost.

| operation | what it does | edits | effect |
|---|---|---|---|
| `dead_modules` | deletes modules no kept file reaches | 0 of 804 | 0 |
| `dead_commands` | deletes inert commands (`#check`, …) | 1 command | 0 |
| `dead_theorems` | deletes theorems and definitions nothing kept reaches | 356 in 155 files | **−0.64%** |
| `merge` | folds thin wrapper modules into what they wrap | 2 of 3 wrappers | −0.03% |
| `speedup_trials` | drops `simp` arguments that do not change the goal, `simpa` → term, `grind` → `tauto`, `nlinarith` → `linarith`, each kept only if its file gets measurably cheaper | 1,259 edits in 522 files | **−1.46%** |
| `imports` | gives each file the exact set of imported modules it uses | 372 edits in 88 files | −0.01% |
| `dead_modules` (second pass) | deletes what the import edits orphaned | 1 module | −0.01% |
| `instances` | adds shortcut instances for slow, repeated typeclass searches | 2 shortcuts | −0.05% |
| `kernel` | re-proves a slowly checked `rfl` as `by ext <;> rfl` | 1 proof | −0.17% |
| `modularize` | turns `Lib` and `New` into `module` files, repairing the proofs the module system breaks | 798 files, 50 repairs | **−3.49%** |
| `merge` (second pass) | folds what the conversion left thin | 1 wrapper | −0.01% |
| `imports` (second pass) | re-plans over `module` files, where imports can also be private | 4,187 edits in 173 files | −0.0006% |

The two structural operations dominate: deleting unused theorems and definitions, and converting to `module` files. Tactic-level tuning (`speedup_trials`) is the third. Once `module` files are in place, re-running `merge` and `imports` adds almost nothing: the header work is already done.

Notable details of the two shortcuts, and of the kernel fix:

| where | shortcut or fix | module cost |
|---|---|---|
| `SiegelTopBound` | `StarAddMonoid (LocProd T)` | 283.3G → 261.1G (−7.8%) |
| `HodgeTateJumps` | `CoeT (GL ι ℂ_[p]) P (Matrix …)` | 236.0G → 224.1G (−5.0%) |
| `BesselFormula` | `(unitSignEquiv n u : GL n ℂ) = u := rfl` → `by ext <;> rfl` | 221.9G → 86.7G |

## Stages

Every stage is a branch, each one build-gated and statement-guarded before it was kept. Δ is against the stage before it.

| # | branch | operation | edits | Δ | cumulative |
|---|---|---|---|---|---|
| 01 | `treant/01-dead_modules` | dead_modules | 0 | 0 | 0.00% |
| 02 | `treant/02-dead_commands` | dead_commands | 1 command | +0.0007% (noise) | 0.00% |
| 03 | `treant/03-dead_theorems` | dead_theorems | 356 declarations, 155 files | −0.64% | −0.64% |
| 04 | `treant/04-merge` | merge | 2 of 3 wrappers | −0.03% | −0.67% |
| 05 | `treant/05-speedup_trials` | speedup_trials | 1,259 edits, 522 files | −1.46% | −2.11% |
| 06 | `treant/06-imports` | imports | 372 edits, 88 files | −0.01% | −2.13% |
| 07 | `treant/07-dead_modules` | dead_modules | 1 module | −0.01% | −2.14% |
| 08 | `treant/08-instances` | instances | 2 shortcuts | −0.05% | −2.18% |
| 09 | `treant/09-kernel` | kernel | 1 proof | −0.17% | −2.35% |
| 10 | `treant/10-modularize` | modularize | 798 files, 50 repairs | **−3.49%** | −5.75% |
| 11 | `treant/11-merge` | merge | 1 wrapper | −0.01% | −5.76% |
| 12 | `treant/12-imports` | imports | 4,187 edits, 173 files | −0.0006% | −5.76% |

The stage figures are measured on each stage's work tree; the 5.74% in the Result section is the same 12 patches replayed on a fresh clone and rebuilt from scratch, which accounts for the 0.02-point difference.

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
| `Lib.PadicHodge.Characters` | 272.0G | 275.7G | +1.4% | |

The three largest rises absorbed a merged wrapper, so their figure now includes the wrapper's cost.

## Verification

- **Round trip.** The 12 stage patches, applied in order to a fresh clone of `686902ae1d`, reproduce this tree exactly.
- **Build.** A from-scratch `lake build Lib New Main Challenge` is green, 9,850 jobs.
- **`sorry`.** Five warnings, all in `Challenge.lean`, exactly as in base.
- **Statements.** The statement guard of `Main` and `Challenge` is byte-equal to base.
- **Axioms.** `[propext, Classical.choice, Quot.sound]`, unchanged.
- **Size.** 804 → 800 files, 477,144 → 515,640 lines, 23,956 → 23,601 declarations. Lines grow because `module` files list their Mathlib imports one by one.

## Reproduce

Branches `treant/01`…`treant/12` here, one per step; each contains exactly what that step changed. The experiment artifacts (per-step patches, reports, measurement tables, configs) are under [`experiments/treant-perf/`](experiments/treant-perf/).

To re-measure a tree:

```
python3 experiments/treant-perf/det_cost.py run <tree> <out-prefix> -w 64   # instructions and peak RSS per module
python3 experiments/treant-perf/fulltotal.py <out-prefix>                # whole-project total, imports/elaboration split
```

## Not applied, and caveats

- **`proof_mutation` and the proof-rewriting line** (`library_dups`, `proof_rules`, `dead_haves`, …) are not part of this run: they change proofs for readability, not build cost. `proof_mutation` alone cost `Lib.PadicComparison.HodgeTate.GenericFibre` 240G → 506G on an earlier run, because it keeps the branch it profiled rather than measuring both.
- **15 modules got more expensive**, listed above; two are `module`-conversion effects and three absorbed a merged wrapper.
- **The community's own clean-up from the same start** (C35) is +0.01% on this same toolchain. The later community main is on a newer Lean (v4.37), where instruction counts are not comparable.
- **Memory figures for whole builds** depend on how many modules Lake runs at once; the per-module numbers above do not.

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text this fork's `a18a350c3e` carried).
