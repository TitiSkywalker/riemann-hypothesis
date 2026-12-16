# treant optimize

- project: `/data/liguchan/Lean/work/rh-perf-final`
- work dir: `/data/liguchan/Lean/Treant/local/rh_rewrite_work`
- treant-rs 0.1.0, config f882aafe47b7

| # | step | outcome | files | lines −/+ | builds | wall | summary | patch |
|---|---|---|---|---|---|---|---|---|
| 1 | library_dups | ok | 13 | −18/+16 | 4 | 859s | 18640 candidates: hit 132, miss 1257, trivial 537, timeout 16624, skipped 90; hits: specialized 54, iff_direction 7, permuted 8, side_goal 51, instance 12; quality 2, more general 111, glue 28, hom wrappers 5, needing an import 0; 16624/18550 timeouts: raise --probe-heartbeats (now 5000) or use --probe-escalate; /data/liguchan/Lean/Treant/local/rh_rewrite_work/.lake/treant/library_dups/hits.jsonl; 132 hits: deleted 0, re-proved 13, rejected 51, restored 0, skipped 68; /data/liguchan/Lean/Treant/local/rh_rewrite_work/.lake/treant/library_dups/replaced.jsonl | [01-library_dups/changes.patch](01-library_dups/changes.patch) |
| 2 | alias_merge | ok | 17 | −137/+50 | 2 | 824s | 17/803 files shrunk, code chars 13809319 -> 13806900 (0 restored by the build) | [02-alias_merge/changes.patch](02-alias_merge/changes.patch) |
| 3 | collapse | ok | 568 | −56646/+43761 | 2 | 5384s | 568/803 files shrunk, code chars 13806900 -> 13730722 (0 restored by the build) | [03-collapse/changes.patch](03-collapse/changes.patch) |
| 4 | have_elim | ok | 770 | −65963/+38605 | 2 | 2959s | 770/803 files shrunk, code chars 13730722 -> 13485299 (0 restored by the build) | [04-have_elim/changes.patch](04-have_elim/changes.patch) |
| 5 | local_rewrites | ok | 142 | −366/+147 | 2 | 4809s | 142/803 files shrunk, code chars 13485299 -> 13478833 (0 restored by the build) | [05-local_rewrites/changes.patch](05-local_rewrites/changes.patch) |
| 6 | proof_rules | ok | 268 | −2473/+2286 | 7 | 1247s | 268 files rewritten (3106 theorems changed, 9 files restored) | [06-proof_rules/changes.patch](06-proof_rules/changes.patch) |
| 7 | text_rules | ok | 685 | −74696/+75099 | 2 | 6986s | 685/803 files shrunk, code chars 13476072 -> 12927284 (0 restored by the build) | [07-text_rules/changes.patch](07-text_rules/changes.patch) |
| 8 | proof_mutation | ok | 530 | −3619/+3878 | 4 | 2829s | 4559 targets, 530 files changed, 1 restored; kept by operator: rw→simp only: 422, have→have by apply: 157, exact→apply: 227, nlinarith→nlinarith only: 47; candidates: /data/liguchan/Lean/Treant/local/rh_rewrite_work/.lake/treant/proof_mutation/candidates.jsonl | [08-proof_mutation/changes.patch](08-proof_mutation/changes.patch) |

8/8 steps run, 0 failed.
Apply the patches in order with `git apply` on the original project to reproduce the result.
