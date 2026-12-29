# Treant performance — 09-instances

This run uses modularization with `proofs_in_public = "all"`. Each row covers all measured modules after the stage passed its Lake build.

| Stage | Modules | User instructions | Mean peak RSS (GiB) | p99 peak RSS (GiB) | Build (GiB) |
|---|---:|---:|---:|---:|---:|
| 04-modularize | 804 | 81,733,767,738,957 | 3.785 | 4.314 | 6.60 |
| 05-privatize | 804 | 81,733,740,501,685 | 3.819 | 4.362 | 6.59 |
| 06-merge | 801 | 81,714,904,836,400 | 3.821 | 4.347 | 6.59 |
| 07-imports | 801 | 81,709,547,193,901 | 3.839 | 4.375 | 6.59 |
| 08-dead_modules | 801 | 81,708,533,289,244 | 3.787 | 4.361 | 6.59 |
| 09-instances | 801 | 81,554,812,925,659 | 3.830 | 4.370 | 6.59 |

Measurements use `det_cost --async`, one Lean thread per module, and `perf instructions:u`. RSS is the peak for each module. Disk includes the allocated Lean library and IR build directories, including linked artifacts.
