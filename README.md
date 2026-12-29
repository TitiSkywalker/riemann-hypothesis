# Stage 04 modularization

This tree was rebuilt from `d547ab97e9` (stage 03) using Treant with `proofs_in_public = "all"`.
Statements was converted to a public module. Two explicit implementation imports in OrbitSize resolve a remaining conversion error.

The Lake build passed. All 804 measured modules completed successfully with asynchronous elaboration and one Lean thread per module.

| Metric | Result |
|---|---:|
| User instructions | 81,734,938,831,300 |
| Peak RSS per module, mean | 3.84 GiB |
| Peak RSS per module, p99 | 4.37 GiB |
| Build disk (Lean library and IR) | 6.59 GiB |
