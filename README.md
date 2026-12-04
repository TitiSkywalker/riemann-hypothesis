# Stage 12 — imports

This branch is stage 12 of Treant's performance run on this project, the final stage: it re-plans the imports over `module` files, where an import can also be private. It is built on `treant/11-merge`; the whole run is [the default branch's README](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md).

## What changed

4,187 import edits in 173 files, of which 3,563 were kept and 624 reverted. One file was reverted wholesale, `Lib/General/NumberTheory/EmbeddingsAndDifferent.lean`, after an error that could not be attributed to one edit: `Invalid simp theorem 'rootDiscr': Expected a definition with an exposed body`.
The edits re-plan every header for the module system: `public import` where a name crosses the module boundary, private where it does not.

| | |
|---|---|
| operation | `imports` |
| edits | 173 files, 4,187 import edits |
| kept, reverted | kept 3,563, reverted 624 (1 file reverted at once) |
| builds | 7, green |

## Effect

The touched set is those 173 modules; the whole project moves by less than a thousandth of a percent, so this stage is a wash.

| tree | instructions | vs previous stage | cumulative |
|---|---|---|---|
| `treant/11`, the 173 touched modules | 1.6269e13 | — | — |
| `treant/12`, the same 173 modules | 1.6269e13 | −0.004% | — |
| whole project | 7.9705e13 | −0.0006% (imports +0.01%, elaboration −0.00%) | −5.76% |

Modularize already cut the import headers by 17.2%; re-planning them adds almost nothing. The final whole-run figure on the from-scratch round-trip tree is −5.74% (8.4577e13 → 7.9723e13), with import loading −17.49% and elaboration −4.45%; memory and disk are in the whole-run README on `main`.

## Verification

- Gate: 7 builds, 1 file reverted, green; the rebuild after the step is green, 9,850 jobs.
- Statement guard and axioms: byte-equal to base over the full twelve-stage prefix (`meas/guard_base_perf_mod12.txt`, `meas/axioms_base_perf_mod12.txt` under `experiments/treant-perf/` on `main`).
- `sorry`: 5 warnings, all in `Challenge.lean`, as in base.
- Round trip: the twelve stage patches applied to a fresh clone of `686902ae1d` reproduce this tree exactly (`meas/base_perf_mod12_roundtrip.txt`); the from-scratch build is green, 9,850 jobs.

## The diff

`git diff treant/11-merge..treant/12-imports -- src`: 173 files, 661 insertions, 3,736 deletions. `-- src` leaves out the README that each branch carries.

Largest by deletions: `New/UpperBound/ElementaryDivisors/PieriCone.lean` −270, `New/UpperBound/ElementaryDivisors/InvariantAverage.lean` −253, `New/Appendix/DiscreteSeries/MinorSecondOrder.lean` −232, `New/Spanning/SecondMoment/PositiveType.lean` −193.

## Where this sits

This is the final stage; there is no next branch. Previous stage: `treant/11-merge`. Whole run: [README on `main`](https://github.com/TitiSkywalker/riemann-hypothesis/blob/main/README.md), which holds the final result, memory and disk.

## The project's README

The project's original README is [here](https://github.com/leanprover-community/riemann-hypothesis/blob/main/README.md) (the text these branches replace).
