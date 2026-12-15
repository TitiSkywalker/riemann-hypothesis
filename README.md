# Treant performance run: how this tree was optimized

> Treant is an optimizer for Lean projects. This fork holds its 2026-12-15 performance run on this project, one stage per branch (`treant/01-dead_commands` … `treant/09-instances`), starting from `686902ae1d`, the 806-file version before the community's clean-up. Every number is instructions retired by Lean's own elaboration, measured module by module, so it does not depend on machine load.

## Result

**The optimized tree needs 3.82% fewer instructions and 44.3% less mean peak RSS to elaborate than `686902ae1d`, with the same root statements and base axioms; build disk drops by 6.9%.**

| tree | instructions | peak RSS mean | peak RSS p99 | peak RSS max | build disk |
|---|---|---|---|---|---|
| `686902ae1d` (base) | 84.57T | 6.87 GiB | 7.69 GiB | 9.63 GiB | 7.54 GB |
| **final (`treant/09-instances`)** | **81.34T (−3.82%)** | **3.83 GiB (−44.3%)** | **4.36 GiB (−43.3%)** | **7.76 GiB (−19.4%)** | **7.02 GB (−6.9%)** |

Peak RSS is the largest peak resident set of a single module; aggregated RSS is the sum of every module's peak, each compiled alone. The memory drop is the `module` conversion: an ordinary file that imports Mathlib also loads Mathlib's private parts; a `module` file loads only the public ones.

**How it is measured.** Each module is re-elaborated alone, on one thread, with synchronous elaboration (`lean -j1 -DElab.async=false` plus the lakefile options) against the tree's own compiled files, under `perf stat -e instructions:u`; peak RSS is that run's kernel-reported maximum (`wait4`). `Lib.Cohomology.LerayHirsch` fails under synchronous elaboration in every tree, base included, and is excluded everywhere.

## What was optimized

Nine operations ran, in the new pipeline order:

```
dead_commands → dead_theorems → speedup_trials → modularize → privatize
→ merge → imports → dead_modules → instances
```

| operation | what it does | edits | instructions | peak RSS mean | p99 | max | build disk |
|---|---|---|---|---|---|---|---|
| dead_commands | deletes inert commands (`#check`, …) | 1 command | 84.56T (−0.01%) | 6.86 GiB | 7.72 GiB | 9.63 GiB | 7.10 GB |
| dead_theorems | deletes theorems and definitions nothing kept reaches | 356 declarations in 155 files | 84.01T (−0.65%) | 6.86 GiB | 7.71 GiB | 9.62 GiB | 7.09 GB |
| speedup_trials | drops `simp` arguments that do not change the goal, `simpa` → term, `nlinarith` → `linarith`, kept only if the file gets measurably cheaper | 1,403 edits in 542 files | 82.69T (−1.57%) | 6.85 GiB | 7.63 GiB | 9.62 GiB | 7.08 GB |
| modularize | turns `Lib` and `New` into `module` files, repairing the proofs the module system breaks | 801 files, 1 repair edit; 801 stripped, 66 kept back | 81.38T (−1.59%) | 3.83 GiB | 4.36 GiB | 7.74 GiB | 7.02 GB |
| privatize | marks declarations private when no other module uses them; build-gated, kept declarations excluded | 2 marks in 1 file | 81.38T (+0.00%) | 3.84 GiB | 4.36 GiB | 7.73 GiB | 7.02 GB |
| merge | folds thin wrapper modules into what they wrap | 3 wrappers, 17 files | 81.36T (−0.02%) | 3.84 GiB | 4.36 GiB | 7.74 GiB | 7.02 GB |
| imports | gives each file the exact set of imported modules it uses | 314 edits in 82 files (605 reverted) | 81.34T (−0.03%) | 3.83 GiB | 4.36 GiB | 7.76 GiB | 7.02 GB |
| dead_modules (second pass) | deletes what the import edits orphaned | 0 of 801 modules | 81.34T (+0.00%) | 3.83 GiB | 4.36 GiB | 7.76 GiB | 7.02 GB |
| instances | adds shortcut instances for slow, repeated typeclass searches | 0 accepted (31 statements, 6 judged) | 81.34T (+0.00%) | 3.83 GiB | 4.36 GiB | 7.76 GiB | 7.02 GB |
| **whole tree, after stage 09** |  |  | **81.34T (−3.82%)** | **3.83 GiB (−44.3%)** | **4.36 GiB (−43.3%)** | **7.76 GiB (−19.4%)** | **7.02 GB (−6.9%)** |

## Per module

801 modules are common to both trees; the largest drops are `New.Determinant.Exchange.OneSquare` (239.4G → 84.8G, −64.6%), `Lib.ClassField.Global.AlbertBrauerHasseNoether` (163.3G → 73.9G, −54.8%), `New.Spanning.Unfolding.BesselFormula` (221.9G → 106.2G, −52.1%), `Lib.GaloisRep.BaseChange.CommutingHeckeFamilies` (197.3G → 114.6G, −41.9%), `Lib.GaloisRep.TaylorWiles` (359.8G → 213.7G, −40.6%) and `Lib.Shimura.ThetaModuli.FamilyFromPoints` (308.7G → 197.0G, −36.2%). The largest rises are `Lib.General.Measure.IdempotentKernel` (15.5G → 65.8G, +324.4%), `Lib.ClassField.Places.GaloisDefs` (22.1G → 68.3G, +208.8%), `Lib.Analytic.PolyaVinogradov` (26.6G → 63.4G, +137.9%), `New.OneLift.HeckeValues.TwistedValueHeights` (325.8G → 370.5G, +13.7%) and `Lib.LocalGL.Green.HallAlgebra` (383.9G → 404.2G, +5.3%).

## Verification

- **Build gate.** Every stage's build gate is green; final `lake build` is green.
- **Statement guard.** The statements of the five theorems in `Main` and `Challenge` are byte-equal to base.
- **Axioms.** `[propext, Classical.choice, Quot.sound]`, unchanged.
- **`sorry`.** Five warnings, all in `Challenge.lean`, exactly as in base.

## Per-stage detail

Performance branches: `treant/01-dead_commands`, `treant/02-dead_theorems`, `treant/03-speedup_trials`, `treant/04-modularize`, `treant/05-privatize`, `treant/06-merge`, `treant/07-imports`, `treant/08-dead_modules`, `treant/09-instances`. Each branch has its own stage README.

The experiment artifacts are under `experiments/treant-perf/`.

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md).

## License

This fork is licensed under the Apache License, Version 2.0 (see [LICENSE](LICENSE)), the license of the upstream project. The modifications made in this fork are Copyright 2026 Guchan Li and are released under the same license; [NOTICE](NOTICE) keeps the upstream copyright and attribution notices and describes the modifications.
