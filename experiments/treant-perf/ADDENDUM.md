# RH base performance run: addendum, stages 10 modularize, 11 merge, 12 imports (2026-12-02)

Stage `10-modularize` runs on top of the finished performance run (`perf/01`…`perf/09`, −2.33%).

- **Binary.** `treant-2fb62dd` (dev HEAD 2fb62dd, built from a clean `git archive` in `src-2fb62dd`, `CARGO_TARGET_DIR=treant-rs/target-rh-e2e2-mod`).
- **Config.** `optimize-base-perf-mod.toml`, the same as `optimize-base-perf.toml` plus `[step.modularize] libraries = ["Lib", "New"]`. The imports key `oracle` is removed (2fb62dd rejects it; irrelevant to this step).
- **Run.** `--step modularize --copy-build -w 128` (`stage10.sh`). Project `perf09-tree` is a clone at `perf/09-kernel` plus its build; work dir `work-base-perf-mod`, branch `perf/10-modularize` (97daa59672). Artifacts are in `stages-perf/10-modularize/`.

## Result
- **Step.** `modularize:Lib,New` ok: 798 files turned into modules, 50 repair edits in 28 files (proofs in public 12, exact by 11, import all 10, autoParam binder 9, field case 2, implicit argument 2, plus 1 each of twin proof term, module dependency, definition lemma and instance budget), and the cost rule (proofsInPublic) in 1 file. Build green; 8700 s wall on a loaded machine, max RSS 52.8 GB.
- **Privatization.** After the dead-code stages, only 1 declaration was made private, against 245 on raw base (rh10). The gain is the module system's import and elaboration savings, not privatization.

## Verification
- **Round trip.** All ten stage patches applied to a fresh clone of 686902ae1d: ROUNDTRIP IDENTICAL (`meas/base_perf_mod_roundtrip.txt`).
- **From-scratch build.** Built `final-perf-mod/tree` (`scripts/e2e/build.sh`, Lib New Main Challenge): rc=0, 9851 jobs (`meas/base_perf_mod_final_build.*`).
- **Statement guard and axioms.** Both equal base (`meas/guard_base_perf_mod.txt`, `meas/axioms_base_perf_mod.txt`).
- **sorry.** 5 warnings, the same as base, all in Challenge; `Challenge.lean` is the only source file with `sorry`.
- **Size.** 801 files, 518,776 lines (base 804 / 477,144). Lines grow because modules now list precise Mathlib imports.

## Deterministic cost
Whole tree, LerayHirsch excluded (`fulltotal.py`, `det/perf-10*.tsv`):

| tree | total | imports | elaboration |
|---|---|---|---|
| base | 8.4577e13 | 8.3473e12 | 7.6229e13 |
| perf/09 (previous final) | 8.2592e13 (−2.35%) | −0.46% | −2.55% |
| **perf/10 modularize** | **7.9713e13 (−5.75%)** | 6.8766e12 (−17.62%) | 7.2837e13 (−4.45%) |
| modularize alone on base (rh10) | 8.1517e13 (−3.62%) | −17.25% | −2.13% |

**perf/10 vs perf/09: −3.49%** (imports −17.24%, elaboration −1.95%). 784 modules fall and 16 rise; the risers add up to +8.2e10.
- **Fallers:** TaylorWiles −1.45e11 (−40.7%), GluingMaps −1.00e11, CommutingHeckeFamilies −7.9e10, FockSections −4.4e10.
- **Risers:** `New.OneLift.HeckeValues.TwistedValueHeights` +4.3e10 (+13.4%, no repair edit), `Lib.LocalGL.Green.HallAlgebra` +1.5e10 (+3.8%, proofs in public), `Climbing` +6.8e9 (instance budget). This is the same pattern as rh10.

The gains stack almost additively: −2.35% from the dead-code and proof stages, −3.62% from modularize on base, −5.75% together.

**New total for the RH base performance run: −5.75%** (before: −2.33% on the round-trip tree, −2.35% on the perf/09 work tree).

## Stages 11 merge, 12 imports (on perf/10, binary treant-c36c112)
- **Binary.** `treant-c36c112`, dev HEAD with fulldeps and libdup2 merged, built from a clean `git archive` in `src-c36c112`.
- **Config.** `optimize-base-perf-mod2.toml`: imports `oracle = true`, `keep_order = true`, `keep_downstream = ["Lib.Speed"]`.
- **Run.** `stage2.sh <NN> <step>` (`--step`, `-w 128`, then commit, the rebuild after the step, and det_cost).

| stage | outcome | branch | det cost vs previous | vs base |
|---|---|---|---|---|
| 11 merge | ok: 1/1 wrapper modules merged, 3 files; rebuild green | `perf/11-merge` d591f15eea | −0.01% (imports −0.12%) | −5.76% |
| 12 imports | ok: 4187 import edits in 173 files (624 reverted); rebuild green | `perf/12-imports` f2c5a7b6b8 | −0.0006% (imports +0.01%, elaboration −0.00%) | −5.76% |

Neither stage pays off after modularize. Modularize already cut the import headers by 17%. Merge found one wrapper, and the imports edits come out a wash: thousands of edits, net −5e8 instructions.

## Final verification (all 12 stage patches)
- **Round trip.** All 12 patches applied to a fresh clone of 686902ae1d: ROUNDTRIP IDENTICAL (`meas/base_perf_mod12_roundtrip.txt`).
- **From-scratch build.** `final-perf-mod12/tree`, Lib New Main Challenge: rc=0, 9850 jobs (`meas/base_perf_mod12_final_build.*`).
- **Statement guard and axioms.** Both equal base (`meas/{guard,axioms}_base_perf_mod12.txt`).
- **sorry.** 5 warnings, all in Challenge.lean, the only source file with `sorry`.
- **Size.** 800 files, 515,640 lines (base 804 / 477,144).
- **Det cost of the round-trip tree** (`det/base_perf_mod12_final*`): total 7.9723e13, **−5.74% vs base**. Imports 6.8875e12 (−17.49%), elaboration 7.2835e13 (−4.45%). The work tree measured −5.76%; the 0.02-point gap matches the earlier one between perf/09 (−2.35%) and base_perf_final (−2.33%).

**Final total for the RH base performance run (stages 01-12): −5.74%** on the from-scratch round-trip tree, against −2.33% before modularize.
