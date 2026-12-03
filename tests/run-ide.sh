#!/bin/bash
# Starts a development IDE (an engine under a HyperXTalk checkout's _build,
# with the date picker in its packaged_extensions) and has it make and
# inspect the controls as the Tools palette and inspector would.
cd "$(dirname "$0")/.."
ENGINE=${HXT_ENGINE:-$HOME/Developer/HyperXTalk/_build/mac/Release/HyperXTalk.app/Contents/MacOS/HyperXTalk}
mkdir -p tests/out
LOG="$PWD/tests/out/ide.log"
rm -f "$LOG"
DP_IDELOG="$LOG" "$ENGINE" "$PWD/tests/ide-test.hyperxtalkscript" > /dev/null 2>&1 &
pid=$!
for i in $(seq 1 150); do
  grep -q "^done" "$LOG" 2>/dev/null && break
  sleep 1
done
sleep 1
kill $pid 2>/dev/null
cat "$LOG" 2>/dev/null || echo "no log: the IDE did not get as far as the test"
