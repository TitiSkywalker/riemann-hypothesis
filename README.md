# Stage 03 — dead_theorems

This branch is stage 03 of Treant's performance run on this project: it deletes theorems and definitions that nothing kept reaches. It is built on `treant/02-dead_commands`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

356 declarations in 155 files are unreachable from `Main`, `Challenge` and the libraries' roots, and were deleted: 336,087 bytes of source, 5,075 lines.
Each is dead in the dependency forest, not merely unused in its own file, and the build after deletion is green, so nothing that was kept referred to them.

| | |
|---|---|
| operation | `dead_theorems` |
| edits | 155 files, 356 declarations (5,075 lines) |
| kept, reverted | kept 356, reverted 0 |
| builds | 3, green |

## Effect

The touched set is those 155 modules; the whole-project row is the same run over all 804 modules.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/02`, the 155 touched modules | 1.7386e13 | — | — |
| `treant/03`, the same 155 modules | 1.6844e13 | −3.12% | — |
| whole project | 8.4036e13 | −0.64% (imports +0.00%, elaboration −0.71%) | −0.64% |

The drop concentrates where the dead lemmas were expensive to elaborate: `Lib.ClassField.HeckeCharacter.SplittingCharacters` 77.2G → 16.2G (−79.0%), `New.OneLift.ComparisonOperator.GluingMaps` 620.5G → 582.5G, `Lib.PadicHodge.RadiusLemma` 170.1G → 146.2G.

## Verification

- Gate: 3 builds, 356/356 removed, none restored; the rebuild after the step is green, 9,854 jobs.
- Statement guard and axioms: byte-equal to base over the nine-stage prefix (stages 01–09), `experiments/treant-perf/meas/guard_base_perf.txt` and `axioms_base_perf.txt` on `main`; no per-stage guard is kept.
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.

## The diff

`git diff treant/02-dead_commands..treant/03-dead_theorems -- src`: 155 files, 0 insertions, 5,075 deletions. `-- src` leaves out the README that each branch carries.

- `New/Spanning/Unfolding/ReducedGroups.lean` −202
- `New/Spanning/RemainingTerms/Denominators.lean` −197
- `New/Spanning/RemainingTerms/LinkVectors.lean` −179
- `Lib/Adelic/Witt/IwasawaDecomposition.lean` −168
- `Lib/DiscreteSeries/Bruhat/FloorMeasures.lean` −127

## Where this sits

Previous stage: `treant/02-dead_commands`. Next stage: `treant/04-merge`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
