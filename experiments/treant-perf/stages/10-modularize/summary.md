# treant optimize

- project: `/data/liguchan/Lean/Treant/local/rh-e2e2/perf09-tree`
- work dir: `/data/liguchan/Lean/Treant/local/rh-e2e2/work-base-perf-mod`
- treant-rs 0.1.0, config 7289e048b194

| # | step | outcome | files | lines −/+ | builds | wall | summary | patch |
|---|---|---|---|---|---|---|---|---|
| 1 | modularize:Lib,New | ok | 799 | −2880/+49483 | 12 | 8700s | 798 files of Lib, New turned into modules, 50 repair edits in 28 files, proofs in public for cost in 1 files, lake build: green | [01-modularize-Lib,New/changes.patch](01-modularize-Lib,New/changes.patch) |

1/1 steps run, 0 failed.
Apply the patches in order with `git apply` on the original project to reproduce the result.
