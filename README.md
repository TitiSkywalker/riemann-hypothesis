# Proof rewrite run on the final performance tree

This branch is the proof-rewrite result on top of the final performance run,
`treant/09-instances` (81.34T instructions, 476,428 lines, 29.85 MB). It applies
the current Treant rewrite pipeline. It is a size/readability pass; instruction
and peak-RSS costs were not re-measured for this tree.

`simp_hoist` is retired and is not part of this pipeline. `dead_haves` is folded
into `proof_rules`. `proof_rules` uses its stable `rules` engine in this run.

## Result

| tree | lines | source size |
|---|---|---|
| `treant/09-instances` (start) | 476,428 | 29.85 MB |
| **this branch** | **436,352 (−8.41%)** | **28.20 MB (−5.51%)** |

The final tree builds green (`lake build`, 9,849 jobs). Every pipeline step's
own build gate is green.

## Pipeline

The new pipeline (8 steps, 25,897 s) was run on a copy of `treant/09-instances`
with `line = "rewrite"`. Each step's patch and report are under
[`experiments/treant-rewrite/`](experiments/treant-rewrite/); `summary.md` there
is the run summary.

| # | step | files | lines −/+ | wall |
|---|---|---|---:|---:|
| 1 | library_dups | 13 | 18 / 16 | 859 s |
| 2 | alias_merge | 17 | 137 / 50 | 824 s |
| 3 | collapse | 568 | 56,646 / 43,761 | 5,384 s |
| 4 | have_elim | 770 | 65,963 / 38,605 | 2,959 s |
| 5 | local_rewrites | 142 | 366 / 147 | 4,809 s |
| 6 | proof_rules | 268 | 2,473 / 2,286 | 1,247 s |
| 7 | text_rules | 685 | 74,696 / 75,099 | 6,986 s |
| 8 | proof_mutation | 530 | 3,619 / 3,878 | 2,829 s |

`text_rules` finished 685 files with nothing restored by the build gate;
`proof_rules` restored 9 files and `proof_mutation` restored 1 candidate.
`proof_mutation` kept 4,559 targets in 530 files: `rw→simp only` 422,
`have→have by apply` 157, `exact→apply` 227, `nlinarith→nlinarith only` 47.

## Verification

- **Build.** All eight stages passed their gates; the final tree builds green
  (`lake build`, 9,849 jobs).
- **Statements and axioms.** For the five kept theorems in `Main` and
  `Statements`, `#check` output and `#print axioms` output on the final tree are
  identical to the start tree. All five depend on
  `[propext, Classical.choice, Quot.sound]`.
- **Scope.** 799 of the 803 files changed; no file was added or removed; no
  import line was added, removed or changed.

## Reproduce

The run's summary, per-step reports and patches, and the top-level report are in
`experiments/treant-rewrite/`. The operations were run on a copy of
`treant/09-instances`; apply the patches in order to reproduce the tree:

```
for p in experiments/treant-rewrite/0*/changes.patch.gz; do gzip -dc "$p" | git apply --whitespace=nowarn; done
```

## Where this sits

This run is **not a stage of the performance run** and does not extend its
instruction result: the final performance tree (`treant/09-instances`) keeps its
81.34T (−3.82%) result unchanged. `treant/10-rewrite` is an independent rewrite
experiment that takes that final tree as its input.
