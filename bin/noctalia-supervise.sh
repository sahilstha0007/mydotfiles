#!/usr/bin/env bash
set -u

[ "${NOCTALIA_SESSION:-0}" = 1 ] || exit 0

sock="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/${WAYLAND_DISPLAY:-}"
crashes=0
window_start=$(date +%s)

while :; do
  [ -n "${WAYLAND_DISPLAY:-}" ] && [ -S "$sock" ] || exit 0

  if pgrep -x noctalia >/dev/null 2>&1; then
    sleep 2
    continue
  fi

  start_ts=$(date +%s)
  noctalia
  rc=$?

  # Clean exit or termination signal: stop supervising.
  if [ "$rc" -eq 0 ] || [ "$rc" -eq 129 ] || [ "$rc" -eq 130 ] || [ "$rc" -eq 143 ]; then
    exit 0
  fi

  now=$(date +%s)
  if [ $((now - window_start)) -gt 20 ]; then
    crashes=0
    window_start=$now
  fi
  crashes=$((crashes + 1))
  [ "$crashes" -ge 5 ] && exit "$rc"
  [ $((now - start_ts)) -ge 5 ] && crashes=0
  sleep 1
done
