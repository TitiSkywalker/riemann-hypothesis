# treant optimize

- project: `/data/liguchan/Lean/Treant/local/rh-e2e2/base`
- work dir: `/data/liguchan/Lean/Treant/local/rh-e2e2/work-base-perf`
- treant-rs 0.1.0, config d6919ebb72a5

| # | step | outcome | files | lines −/+ | builds | wall | summary | patch |
|---|---|---|---|---|---|---|---|---|
| 1 | speedup_trials | ok | 522 | −1360/+1256 | 3 | 6878s | 78170 candidates, 72812 screened out, 78170 tried, 1259 kept in 522 files (0 restored); by operator: drop-simp-arg: 74350 tried/4049 compiled/1025 kept, grind-tauto: 1392 tried/120 compiled/42 kept, nlinarith-linarith: 232 tried/29 compiled/28 kept, simpa-term: 2196 tried/239 compiled/164 kept; 1 files over the per-file budget (2 candidates skipped); /data/liguchan/Lean/Treant/local/rh-e2e2/work-base-perf/.lake/treant/speedup/kept.jsonl | [01-speedup_trials/changes.patch](01-speedup_trials/changes.patch) |

1/1 steps run, 0 failed.
Apply the patches in order with `git apply` on the original project to reproduce the result.
