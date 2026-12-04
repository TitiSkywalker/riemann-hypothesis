#!/bin/bash
# Usage: stage.sh <NN> <step>   -- run one performance-line step on work-base-perf, snapshot it, measure det_cost.
set -uo pipefail
export TMPDIR=/data/liguchan/tmp XDG_CACHE_HOME=/data/liguchan/.cache PIP_CACHE_DIR=/data/liguchan/.cache/pip
export LEAN_NUM_THREADS=256 RUST_LOG=info
E=/data/liguchan/Lean/Treant/local/rh-e2e2; cd $E
NN=$1; STEP=$2; W=work-base-perf; ST=stages-perf/$NN-$STEP; mkdir -p $ST
PY=/data/liguchan/miniconda/envs/normal/bin/python
/usr/bin/time -v ./treant-66b359d optimize --config optimize-base-perf.toml --copy-build -w 100% --step $STEP --report $ST/report-full.json > $ST/pipeline.log 2>&1 &
TP=$!; echo $TP > $ST/pid
$PY sampler.py $TP $ST/util.tsv $ST/pipeline.log 2>> $ST/sampler.err &
wait $TP; RC=$?; echo "treant rc=$RC" >> $ST/pipeline.log
if [ $RC -ne 0 ] && [ $RC -ne 1 ]; then echo "treant killed or crashed (rc=$RC): not recorded" >> $ST/pipeline.log; echo STAGE-DONE >> $ST/pipeline.log; exit 1; fi
cp -r $W/.lake/treant/pipeline/01-$STEP/. $ST/
cp $W/.lake/treant/pipeline/summary.md $ST/ 2>/dev/null
git -C $W checkout -q -B perf/$NN-$STEP
git -C $W add -A -- . ':!.lake' >/dev/null 2>&1
git -C $W -c user.name=rh-e2e2 -c user.email=rh-e2e2@localhost commit -q -m "stage $NN $STEP (treant-66b359d)" --allow-empty
git -C $W rev-parse --short HEAD > $ST/commit
if [ ! -s $ST/changes.patch ]; then echo "empty patch: det_cost skipped" >> $ST/pipeline.log; echo STAGE-DONE >> $ST/pipeline.log; exit 0; fi
(cd $W && lake build Lib New Main Challenge > $E/$ST/postbuild.log 2>&1; echo "postbuild rc=$?" >> $E/$ST/postbuild.log)
cd /data/liguchan/Lean/Treant
$PY -m scripts.det_cost run $E/$W $E/det/perf-$NN > $E/det/perf-$NN.out 2>&1
$PY -m scripts.det_cost run $E/$W $E/det/perf-$NN.head --header-only > $E/det/perf-$NN.head.out 2>&1
echo STAGE-DONE >> $E/$ST/pipeline.log
