> **About these branches.** The `treant/NN-<step>` branches apply [Treant](https://github.com/TitiSkywalker/Treant)'s performance pipeline to this project, one stage per branch, each on top of the one before. They start from `686902ae1d` (the 806-file version, before the community's optimizations). This branch, `treant/12-imports`, is the final state. The theorems, their statements and their axioms are unchanged. Everything below the line is the project's original README.

# Treant performance run (2026-12-02)

## Result
The final tree costs **5.74% fewer instructions** to elaborate than `686902ae1d`, measured over the whole project.

| tree | total | imports | elaboration |
|---|---|---|---|
| `686902ae1d` (base) | 8.4577e13 | 8.3473e12 | 7.6229e13 |
| after stage 09 (no `module` conversion) | 8.2610e13 (−2.33%) | | |
| **final, `treant/12-imports`** | **7.9723e13 (−5.74%)** | 6.8875e12 (−17.49%) | 7.2835e13 (−4.45%) |

**How it is measured.** Each module is re-elaborated on one thread with synchronous elaboration (`lean -j1 -DElab.async=false` plus the lakefile options), against the tree's own oleans, and counted with `perf stat -e instructions:u`. The imports column is a run of the header alone; elaboration is the total minus the header. Repeat runs agree within ±0.02%. `Lib.Cohomology.LerayHirsch` is left out of every row, because it fails under synchronous elaboration in every tree, base included. The final row is a from-scratch build of the round-trip tree.

## Stages
Each row is measured against the stage before it. The cumulative column is measured against base.

| branch | step | what changed | diff | Δ total (imports / elab) | cumulative |
|---|---|---|---|---|---|
| `treant/01-dead_modules` | dead_modules | nothing (every module is reachable) | — | 0 | 0.00% |
| `treant/02-dead_commands` | dead_commands | 1 inert command | 1 file, −2 | 0 | 0.00% |
| `treant/03-dead_theorems` | dead_theorems | 356 unused theorems and definitions (336 KB) | 155 files, −5,075 | −0.64% (+0.01 / −0.71) | −0.64% |
| `treant/04-merge` | merge | 2 of 3 thin wrapper modules folded in | 14 files | −0.03% (−0.26 / −0.00) | −0.67% |
| `treant/05-speedup_trials` | speedup_trials | 1,259 single-tactic edits in 522 files (1,025 dropped `simp` arguments, 164 `simpa`→term, 42 `grind`→`tauto`, 28 `nlinarith`→`linarith`) | 522 files, +1,256 / −1,360 | −1.46% (+0.00 / −1.62) | −2.11% |
| `treant/06-imports` | imports | 372 import edits in 88 files | 82 files | −0.01% (−0.10 / −0.00) | −2.13% |
| `treant/07-dead_modules` | dead_modules | `New.Spanning.RemainingTerms.Denominators` deleted | 1 file, −49 | −0.01% (−0.13 / +0.00) | −2.14% |
| `treant/08-instances` | instances | 2 shortcut instances | 2 files, +6 | −0.05% (+0.01 / −0.05) | −2.18% |
| `treant/09-kernel` | kernel | 1 slow `rfl` → `by ext <;> rfl` | 1 file | −0.17% (+0.00 / −0.19) | −2.35% |
| `treant/10-modularize` | modularize | `Lib` and `New` turned into `module` files; 50 automatic repair edits in 28 files | 799 files, +49,483 / −2,880 | **−3.49%** (−17.24 / −1.95) | −5.75% |
| `treant/11-merge` | merge | 1 wrapper module folded in | 3 files | −0.01% (−0.12 / ±0) | −5.76% |
| `treant/12-imports` | imports | 4,187 import edits in 173 files | 173 files, +661 / −3,736 | −0.00% (+0.01 / −0.00) | −5.76% |

Stage-by-stage numbers are measured on each stage's work tree. The final row of the Result table is the round-trip tree built from scratch, which accounts for the 0.02-point difference.

### Instances (stage 08)
| shortcut | module | module cost |
|---|---|---|
| `StarAddMonoid (LocProd T)` | SiegelTopBound | 283.3G → 261.1G (−7.8%) |
| `CoeT (GL ι ℂ_[p]) P (Matrix …)` | HodgeTateJumps | 236.0G → 224.1G (−5.0%) |

### Kernel (stage 09)
In `New.Spanning.Unfolding.BesselFormula`, `(unitSignEquiv n u : GL n ℂ) = u := rfl` became `by ext <;> rfl`. Its kernel check dropped from 210,662 heartbeats to 15, and the module went from 221.9G to 86.7G instructions.

### Modularize (stage 10)
- **Repairs.** All 798 files of `Lib` and `New` became `module` files. 28 files needed proof repairs, all found automatically by comparing each file with its non-module version:
  - `backward.proofsInPublic`: 12
  - `exact by`: 11
  - `import all`: 10
  - autoParam binder: 9
  - field case: 2
  - implicit argument: 2
  - 1 each: the non-module proof term, a module dependency, a definition lemma, an instance budget.
- **Cost rule.** One file got `backward.proofsInPublic` because, as a module, it cost far more than as a plain file.
- **Privatization.** Only 1 declaration was made private.
- **Effect.** Import loading fell 17.2%, elaboration 1.95%.

## Per module (base → final)
785 modules got cheaper and 14 more expensive. 4 modules are gone: 3 folded into others by merge, 1 deleted as dead.

| largest drops | base | final | change |
|---|---|---|---|
| New.Determinant.Exchange.OneSquare | 239.4G | 83.0G | −65.3% |
| Lib.GaloisRep.TaylorWiles | 359.8G | 211.7G | −41.2% |
| New.OneLift.ComparisonOperator.GluingMaps | 620.5G | 482.4G | −22.3% |
| New.Spanning.Unfolding.BesselFormula | 221.9G | 84.4G | −62.0% |
| Lib.Shimura.ThetaModuli.FamilyFromPoints | 308.7G | 193.6G | −37.3% |
| Lib.ClassField.Global.AlbertBrauerHasseNoether | 163.3G | 73.2G | −55.2% |
| Lib.GaloisRep.BaseChange.CommutingHeckeFamilies | 197.3G | 115.5G | −41.5% |
| Lib.Shimura.ThetaNormality.RiemannRelation | 201.2G | 124.3G | −38.2% |
| Lib.ClassField.HeckeCharacter.SplittingCharacters | 77.1G | 14.4G | −81.3% |
| Lib.LocalGL.Green.LabelCharacters | 138.1G | 77.8G | −43.7% |

| largest rises | base | final | change |
|---|---|---|---|
| Lib.General.Measure.IdempotentKernel | 15.5G | 65.2G | +320.1% (absorbed `QuotientMeasure.Basic` by merge) |
| Lib.ClassField.Places.GaloisDefs | 22.1G | 67.0G | +203.2% (absorbed `ContinuousCocycles` by merge) |
| New.OneLift.HeckeValues.TwistedValueHeights | 325.8G | 367.2G | +12.7% |
| Lib.Analytic.PolyaVinogradov | 26.7G | 61.9G | +132.4% (absorbed `DirichletTheta` by merge) |
| Lib.LocalGL.Green.HallAlgebra | 383.9G | 395.5G | +3.0% |
| Lib.PadicHodge.Characters | 272.0G | 275.7G | +1.4% |

The three largest rises are modules that absorbed a merged wrapper, so their cost includes the wrapper's.

## Full build
A from-scratch `lake build Lib New Main Challenge` of the project's own modules, with Mathlib already built, counted with `perf stat -e instructions:u`. These counts include Lake and parallel elaboration, so they are context only; the per-module counts above are the measure.

| tree | modules built | instructions:u |
|---|---|---|
| base | 800 | 8.7117e13 |
| after stage 09 | 797 | 8.5186e13 (−2.22%) |
| **final** | 796 | **8.2924e13 (−4.81%)** |

## Verification
- **Round trip.** The 12 stage patches, applied in order to a fresh clone of `686902ae1d`, give exactly this tree.
- **Build.** A from-scratch `lake build Lib New Main Challenge` is green.
- **`sorry`.** The only `sorry` warnings are the 5 in `Challenge.lean`, the same as base.
- **Statements.** The statement guard of `Main` and `Challenge` (the five theorems' statements) is byte-equal to base.
- **Axioms.** `[propext, Classical.choice, Quot.sound]`, the same as base.
- **Size.** 804 → 800 files; 23,956 → 23,601 declarations. Lines go from 477,144 to 515,640, because `module` files list their Mathlib imports one by one.

## Not in this run
- **proof_mutation and the other proof-rewriting steps.** They belong to Treant's rewrite line, not the performance line.
- **For comparison:** the community's first optimization commit from the same start, C35, measures +0.01% on the same toolchain. Their later main is on Lean v4.37, so instruction counts can't be compared directly.

---

> **About this repository.** The `main` branch of this repository is a copy of the readable
> edition (`grh/`) of https://github.com/lsernau/grh-lean at commit
> 72fead102f663d5c7a407964a13dc0cf9d977207, moved to the repository root, with build cache
> configuration added (see `CACHE.md`). The text below is the authors' README for that edition;
> its link to `../grh-compact` refers to the compact edition, which is on branch `grh-lean` of this
> repository. The earlier work in this repository, based on Levent Alpöge's proof, is on branch
> `alpoge`.
>
> To use the shared build cache, run `lake exe cache get`, then `lake build`; the second command
> should build nothing. The cached files come from a build of this third-party proof, which has
> not been verified; the cache only provides build outputs and checks nothing about the proof.

# The Generalized Riemann Hypothesis for Dirichlet L-functions, in Lean 4

Research artifact. Not maintained and not accepting contributions.

The proof is Levent Alpöge's, with Claude.
The Lean text and the documents in this project were written by Claude (AI).

This project holds a Lean 4 proof of the Riemann Hypothesis. It also proves the Generalized Riemann Hypothesis for Dirichlet L-functions. The proof builds on Mathlib. It uses only the axioms `propext`, `Classical.choice` and `Quot.sound`.

This project is a shorter rewriting of Levent Alpöge's Lean proof (see <https://alpo.ge/remark.pdf>). It follows that proof's method; many steps are proved by other arguments, and parts of it, mostly background material, were ported from there and then rewritten.

This is the readable edition, about 300,000 lines of code. A compact edition, about 76,000 lines, is in [../grh-compact](../grh-compact/); some of its steps use other arguments.

## Theorems
`src/Statements.lean` states the theorems in Mathlib's terms. `src/Main.lean` proves five theorems:
- `riemannHypothesis`: Mathlib's `RiemannHypothesis`.
- `riemannZeta_eq_zero_re`: every zero s ≠ 1 of ζ other than −2, −4, … has real part 1/2 (s = 1 is the pole).
- `LFunction_ne_zero_of_half_lt_re`: L(s, χ) ≠ 0 for re s > 1/2, except at s = 1 for the principal character of each modulus (the pole).
- `LFunction_eq_zero_re`: every zero of L(s, χ) with 0 < re s < 1 has real part 1/2.
- `LFunction_eq_zero_re_of_isPrimitive`: the special case of primitive χ.

All moduli N ≥ 1 and all characters are covered, primitive or not. The last three theorems say nothing about zeros with re s ≤ 0. To trust the result, read `src/Statements.lean`, which imports only Mathlib, the five statements in `src/Main.lean`, and the list of axioms, and build or replay the files. All other definitions occur only inside the proof.

## Build
The build needs Lean v4.35.0, set in `lean-toolchain`. It needs Mathlib at commit 56a005855ea17e0b0958f73ec801ae140b0a1679, set in `lake-manifest.json`. Run `lake exe cache get`, then `lake build`. If the cache is missing, Lake builds Mathlib from source (about 85 minutes on 12 cores). A build takes one to two hours on 12 cores; allow 24 GB of memory. The build prints some linter and deprecation warnings. To list the axioms, run `lake env lean scripts/PrintAxioms.lean`. The first of its five results is `'riemannHypothesis' depends on axioms: [propext, Classical.choice, Quot.sound]`. To replay a compiled module through the kernel, run `lake env leanchecker <module>`.

## Checks
Every file in `src` compiles with the pinned Lean and Mathlib, without errors or `sorry`. The first theorem has Mathlib's type `RiemannHypothesis`, the other four have the types fixed in `src/Statements.lean`, and all five depend only on the three axioms above. An export of the five theorems with all they depend on, Mathlib included (`lake env leanexport Main -- riemannHypothesis riemannZeta_eq_zero_re LFunction_ne_zero_of_half_lt_re LFunction_eq_zero_re LFunction_eq_zero_re_of_isPrimitive`), is accepted by the independent checkers nanoda, con-leche and con-ron. These checks show that Lean accepts the proof of the stated theorems. Several hundred of the more than 20,000 declarations are not used by the five theorems: they state results for their own sake, or serve automation.

`Challenge.lean` states the five theorems with `sorry` in place of proofs, and `comparator.json` sets up the tool [Comparator](https://github.com/leanprover/comparator), which compares them with `src/Main.lean` and checks the proofs again. Nothing imports `Challenge.lean`, and `lake build` does not build it. We ran Comparator v4.35.0 on this folder (Linux, with a stand-in for its sandbox and `ulimit -s unlimited`), and it accepted the proofs; allow 64 GB of memory and a few hours.

## Layout
About 300,000 lines of code; 433,000 non-blank lines with comments; 477,000 lines in all.
- `src/Lib` (495 files): background results, classed as known in the literature, that Mathlib lacks, with the steps of their proofs. It imports nothing from `src/New`.
- `src/New` (306 files): the set-up and the steps of the argument, in folders that follow its order. The main inequality is in `src/New/Reduction/MainInequality.lean`, the theorem in half-plane form in `src/New/Reduction/OneSidedBound.lean`.
- `src/Lib/Speed.lean` holds the main settings that apply to the whole development (instance priorities, `simp` lemmas taken out of the default set, one added `simp` lemma). With the file emptied, everything still compiled on Lean 4.33.1. `GUIDE.md` explains them.
- `GUIDE.md`: start here. It gives the reading order, a glossary, sizes and conventions. `CONTENTS.md`: every file with its title. `INDEX.md`: the results, with sources or related work and files.
- `REFERENCES.md` lists the citations and says which were compared with their sources.

## Acknowledgements
We thank the colleagues at Anthropic whose direction and suggestions shaped this rewriting.

## License
Apache 2.0; see `LICENSE`, `NOTICE` and `ATTRIBUTION.md`. The project depends on Mathlib (Apache 2.0), which it does not include; some declarations are adapted from it.
