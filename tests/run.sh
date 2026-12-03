#!/bin/bash
# Runs the headless checks with a HyperXTalk IDE engine and writes
# snapshots to tests/out (light) and tests/out-dark.
#   HXT_ENGINE=/path/to/HyperXTalk tests/run.sh
cd "$(dirname "$0")/.."
ENGINE=${HXT_ENGINE:-$HOME/Developer/HyperXTalk/_build/mac/Release/HyperXTalk.app/Contents/MacOS/HyperXTalk}
for dark in 0 1; do
  out=tests/out; [ $dark = 1 ] && out=tests/out-dark
  mkdir -p "$out"
  DP_LIB="$PWD/hxtdatepicker.hyperxtalkscript" DP_OUT="$PWD/$out" DP_DARK=$dark \
    "$ENGINE" -ui "$PWD/tests/run-tests.hyperxtalkscript" &
  pid=$!
  # A script error can hang a -ui engine, so it is killed if it runs too long.
  ( sleep 60; kill -9 $pid 2>/dev/null && echo "timed out" ) &
  guard=$!
  wait $pid 2>/dev/null
  kill $guard 2>/dev/null; wait $guard 2>/dev/null
done
