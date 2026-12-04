#!/bin/bash
# Stage 10: modularize alone on a copy of perf/09-kernel (project perf09-tree), binary treant-2fb62dd.
set -uo pipefail
export TMPDIR=/data/liguchan/tmp XDG_CACHE_HOME=/data/liguchan/.cache PIP_CACHE_DIR=/data/liguchan/.cache/pip
export LEAN_NUM_THREADS=128 RUST_LOG=info
E=/data/liguchan/Lean/Treant/local/rh-e2e2; cd $E; ST=stages-perf/10-modularize
PY=/data/liguchan/miniconda/envs/normal/bin/python
/usr/bin/time -v ./treant-2fb62dd optimize --config optimize-base-perf-mod.toml --copy-build -w 128 --step modularize --report $ST/report-full.json > $ST/pipeline.log 2>&1 &
TP=$!; echo $TP > $ST/pid
$PY sampler.py $TP $ST/util.tsv $ST/pipeline.log 2>> $ST/sampler.err &
wait $TP; echo "treant rc=$?" >> $ST/pipeline.log
cp -r work-base-perf-mod/.lake/treant/pipeline/01-modularize*/. $ST/ 2>/dev/null
cp work-base-perf-mod/.lake/treant/pipeline/summary.md $ST/ 2>/dev/null
echo STAGE-DONE >> $ST/pipeline.log
