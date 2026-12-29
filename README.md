# Treant performance — 05-privatize

This run uses modularization with `proofs_in_public = "all"`. Each row covers all measured modules after the stage passed its Lake build.

| Stage | Modules | User instructions | Mean peak RSS (GiB) | p99 peak RSS (GiB) | Build (GiB) |
|---|---:|---:|---:|---:|---:|
| 04-modularize | 804 | 81,733,767,738,957 | 3.785 | 4.314 | 6.60 |
| 05-privatize | 804 | 81,733,740,501,685 | 3.819 | 4.362 | 6.59 |

Measurements use `det_cost --async`, one Lean thread per module, and `perf instructions:u`. RSS is the peak for each module. Disk includes the allocated Lean library and IR build directories, including linked artifacts.
