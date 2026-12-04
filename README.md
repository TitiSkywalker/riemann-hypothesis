# Stage 05 — speedup_trials

This branch is stage 05 of Treant's performance run on this project: it makes single-tactic edits and keeps each one only if its file gets measurably cheaper. It is built on `treant/04-merge`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

Of 78,170 candidate edits, 1,259 were kept in 522 files and none were restored: 1,025 `simp` arguments that do not change the goal, 164 `simpa` terms written directly, 42 `grind` → `tauto`, 28 `nlinarith` → `linarith`.
Each candidate was compiled and then measured on its own file; 72,812 were screened out before that, and one file hit its per-file budget with 2 candidates skipped.

| | |
|---|---|
| operation | `speedup_trials` |
| edits | 522 files, 1,259 edits (1,025 drop-simp-arg, 164 simpa-term, 42 grind-tauto, 28 nlinarith-linarith) |
| kept, reverted | kept 1,259, restored 0 |
| builds | 3 (pre-check plus one gate round), green |

## Effect

The touched set is those 522 modules, more than half the project, so the step's own share is close to the whole-tree share.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/04`, the 522 touched modules | 5.9673e13 | — | — |
| `treant/05`, the same 522 modules | 5.8448e13 | −2.05% | — |
| whole project | 8.2789e13 | −1.46% (imports +0.00%, elaboration −1.62%) | −2.11% |

The large drops are all tactic-level: `New.Determinant.Exchange.OneSquare` 239.6G → 84.9G (−64.6%), `Lib.Shimura.ThetaModuli.FamilyFromPoints` 308.8G → 202.3G (−34.5%), `Lib.ClassField.Global.AlbertBrauerHasseNoether` 163.4G → 75.2G (−54.0%), `Lib.Shimura.ThetaNormality.RiemannRelation` 201.5G → 127.0G (−36.9%), `Lib.LocalGL.Green.LabelCharacters` 138.0G → 80.0G (−42.0%).

## Verification

- Gate: pre-check compiled all 522 files with 0 restored, then one `lake build` round; 3 builds, green; the rebuild after the step is green, 9,852 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/04-merge..treant/05-speedup_trials -- src`: 522 files, 1,256 insertions, 1,360 deletions. `-- src` leaves out the README that each branch carries.

Largest files by changed lines (each edit is one tactic argument, so no file is large):

- `Lib/Adelic/Landherr.lean` +14/−14
- `New/Determinant/AuxiliaryForms/Turns.lean` +12/−13
- `New/Appendix/DiscreteSeries/Localization.lean` +9/−10
- `New/Determinant/Exchange/ExplicitMatching.lean` +8/−10

## Where this sits

Previous stage: `treant/04-merge`. Next stage: `treant/06-imports`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
