#!/bin/bash
# Usage: run_pipeline.sh <target base|latest> [binary] [extra args...]   (CONFIG overrides optimize-<target>.toml)
export TMPDIR=/data/liguchan/tmp XDG_CACHE_HOME=/data/liguchan/.cache PIP_CACHE_DIR=/data/liguchan/.cache/pip
export LEAN_NUM_THREADS=256 RUST_LOG=info
cd /data/liguchan/Lean/Treant/local/rh-e2e2
T=$1; shift; BIN=${1:-./treant-579b005}; shift || true
exec /usr/bin/time -v "$BIN" optimize --config ${CONFIG:-optimize-$T.toml} --copy-build -w 100% --report report-$T.json "$@"
