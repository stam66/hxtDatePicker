#!/bin/bash
# Opens the demo in a real window of a HyperXTalk IDE engine, has it click
# its own controls and prints what happened. Snapshots go to tests/out.
cd "$(dirname "$0")/.."
ENGINE=${HXT_ENGINE:-$HOME/Developer/HyperXTalk/_build/mac/Release/HyperXTalk.app/Contents/MacOS/HyperXTalk}
mkdir -p tests/out
LOG="$PWD/tests/out/window.log"
rm -f "$LOG"
DP_SELFTEST="$LOG" "$ENGINE" "$PWD/demo.hyperxtalkscript" > /dev/null 2>&1 &
pid=$!
for i in $(seq 1 120); do
  grep -q "^done" "$LOG" 2>/dev/null && break
  sleep 1
done
sleep 1
kill $pid 2>/dev/null
cat "$LOG" 2>/dev/null || echo "no log: the engine did not get as far as the test"
