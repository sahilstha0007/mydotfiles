#!/usr/bin/env bash
# Eye-care modes: exactly one active at a time.
#
# State handling: the first mode you pick snapshots what was already running
# (shader + hyprsunset). Reset or re-selecting the active mode restores that
# snapshot, so you always end up where you started.
#
# Dim uses a CTM (hyprsunset -i -g) rather than the backlight, so it works even
# at 0% hardware brightness. Night light / blue-light also go through hyprsunset
# because Hyprland exposes hyprland-ctm-control-v1, not zwlr_gamma_control, so
# Noctalia's own night light is a no-op here.
set -euo pipefail

state="$HOME/.local/state/eye-care"
mkdir -p "$state"
mode_file="$state/mode"
snap_dir="$state/snapshot"

current_mode() { cat "$mode_file" 2>/dev/null || echo none; }

sunset_cmdline() {
  local pid
  pid=$(pgrep -x hyprsunset | head -1) || return 0
  tr '\0' ' ' < "/proc/$pid/cmdline" 2>/dev/null || true
}

shader_name() { hyprshade current 2>/dev/null || true; }

# Save the pre-session state once. Idempotent: a second call is a no-op.
snapshot() {
  [ -d "$snap_dir" ] && return 0
  mkdir -p "$snap_dir"
  shader_name > "$snap_dir/shader"
  sunset_cmdline > "$snap_dir/sunset"
}

clear_effects() {
  pkill -x hyprsunset 2>/dev/null || true
  hyprshade off >/dev/null 2>&1 || true
}

restore_baseline() {
  clear_effects
  if [ -d "$snap_dir" ]; then
    local shader sunset
    shader=$(cat "$snap_dir/shader" 2>/dev/null || true)
    sunset=$(cat "$snap_dir/sunset" 2>/dev/null || true)
    if [ -n "$shader" ]; then
      hyprshade on "$shader" >/dev/null 2>&1 || true
    fi
    if [ -n "$sunset" ]; then
      read -r -a args <<< "$sunset"
      setsid "${args[@]}" >/dev/null 2>&1 </dev/null &
    fi
    rm -rf "$snap_dir"
  fi
  echo none > "$mode_file"
}

apply_mode() {
  case "$1" in
    nightlight) setsid hyprsunset -t 5000 -g 80 >/dev/null 2>&1 </dev/null & ;;
    bluefilter) setsid hyprsunset -t 4500 -g 90 >/dev/null 2>&1 </dev/null & ;;
    grayscale)  hyprshade on grayscale >/dev/null 2>&1 || true ;;
    dim)        setsid hyprsunset -i -g 60 >/dev/null 2>&1 </dev/null & ;;
  esac
}

mode_label() {
  case "$1" in
    nightlight) printf 'Night light' ;;
    bluefilter) printf 'Blue-light filter' ;;
    grayscale)  printf 'Grayscale' ;;
    dim)        printf 'Dim' ;;
    *)          printf 'Off' ;;
  esac
}

osd() {
  command -v noctalia >/dev/null 2>&1 || return 0
  noctalia msg osd-show nightlight "$1" >/dev/null 2>&1 || true
}

set_mode() {
  local mode="$1"
  if [ "$mode" = "$(current_mode)" ]; then
    osd "Off"
    restore_baseline
    return
  fi
  snapshot
  clear_effects
  apply_mode "$mode"
  echo "$mode" > "$mode_file"
  osd "$(mode_label "$mode")"
}

choice="${1:-}"
if [ -z "$choice" ]; then
  prompt="Eye care — $(current_mode)"
  opts=('Night light' 'Blue-light filter' 'Grayscale' 'Dim' 'Reset all')
  if command -v noctalia >/dev/null 2>&1; then
    choice=$(printf '%s\n' "${opts[@]}" | noctalia dmenu -p "$prompt" || true)
  else
    choice=$(printf '%s\n' "${opts[@]}" | rofi -dmenu -p "$prompt" || true)
  fi
fi

[ -z "$choice" ] && exit 0

case "$choice" in
  'Night light')       set_mode nightlight ;;
  'Blue-light filter') set_mode bluefilter ;;
  'Grayscale')         set_mode grayscale ;;
  'Dim')               set_mode dim ;;
  'Reset all')         clear_effects; restore_baseline; osd "Off" ;;
esac
