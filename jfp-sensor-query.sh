#!/usr/bin/env bash
# Bounded read-only wrapper for jfp-sensor subprocesses invoked by BarWidget.qml.
# Enforces hard OS-level byte/line caps and timeouts BEFORE stdout reaches
# Quickshell's StdioCollector / SplitParser so oversized output cannot exhaust
# desktop-shell memory.
set -uo pipefail

case "${1:-}" in
  status)
    # Hard cap: 64 KiB + 1 sentinel byte (BarWidget rejects > 65536 bytes).
    timeout 5 jfp-sensor status --json 2>/dev/null | head -c 65537
    ;;
  sense)
    # Hard cap: 256 KiB + 1 sentinel byte (BarWidget rejects > 262144 bytes).
    # `--seconds 30` queries the 30s lookback window; 35s outer deadline gives full headroom.
    timeout 35 jfp-sensor sense --seconds 30 --format json 2>/dev/null | head -c 262145
    ;;
  watch)
    # Hard cap: split any line exceeding 2048 bytes before SplitParser sees it.
    stdbuf -oL jfp-sensor watch --format text 2>/dev/null | stdbuf -oL fold -b -w 2048
    ;;
  *)
    exit 2
    ;;
esac
