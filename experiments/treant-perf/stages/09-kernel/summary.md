# treant optimize

- project: `/data/liguchan/Lean/Treant/local/rh-e2e2/base`
- work dir: `/data/liguchan/Lean/Treant/local/rh-e2e2/work-base-perf`
- treant-rs 0.1.0, config 19777a2f3ade

| # | step | outcome | files | lines −/+ | builds | wall | summary | patch |
|---|---|---|---|---|---|---|---|---|
| 1 | kernel | ok | 1 | −1/+2 | 2 | 3986s | 57 slow kernel checks in 18 modules, 0 projection lemmas, 2 other defeq statements, 1 fixed (-210647 kernel heartbeats); 1 kernel fixes in 1 modules | [01-kernel/changes.patch](01-kernel/changes.patch) |

1/1 steps run, 0 failed.
Apply the patches in order with `git apply` on the original project to reproduce the result.
