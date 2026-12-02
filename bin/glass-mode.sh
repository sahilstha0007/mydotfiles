#!/usr/bin/env bash
set -euo pipefail
# ponytail: first hypr socket wins; if multiple Hyprland instances, match against WAYLAND_DISPLAY.
for d in "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"/hypr/*/; do
  HYPRLAND_INSTANCE_SIGNATURE=${d%/}; HYPRLAND_INSTANCE_SIGNATURE=${HYPRLAND_INSTANCE_SIGNATURE##*/}; break
done
export HYPRLAND_INSTANCE_SIGNATURE
notify() {
  noctalia msg osd-show eye "Glass: $1" >/dev/null 2>&1 || true
}

require_hyprglass() {
  if ! hyprctl -j hyprglass status >/dev/null 2>&1; then
    notify "plugin unloaded (fast mode)"
    return 1
  fi
}

apply() {
  local mode="$1"
  require_hyprglass || return 0
  hyprctl eval 'hl.plugin.hyprglass.config({ default_preset = "'"$mode"'" })' >/dev/null
  set_shell true
  hyprctl eval 'hl.plugin.hyprglass.layer("noctalia-bar-main", { preset = "'"$mode"'", mask_mode = "auto" })' >/dev/null
  hyprctl eval 'hl.plugin.hyprglass.layer("noctalia-dock", { preset = "'"$mode"'", mask_mode = "auto", mask_feather = 0.45, popups = { enabled = true, preset = "'"$mode"'" } })' >/dev/null
  local ns
  for ns in noctalia-panel noctalia-attached-panel noctalia-notification noctalia-overview-launcher; do
    hyprctl eval 'hl.plugin.hyprglass.layer("'"$ns"'", { preset = "'"$mode"'", mask_mode = "contour", mask_threshold = 0.15 })' >/dev/null
  done
  hyprctl eval 'hl.plugin.hyprglass.layer("noctalia-osd", { preset = "'"$mode"'", mask_mode = "auto" })' >/dev/null
  hyprctl eval 'hl.plugin.hyprglass.layer("noctalia-window-switcher", { preset = "'"$mode"'", mask_mode = "auto" })' >/dev/null
  notify "$mode"
}

set_apps() {
  local state="$1"
  local value addr
  require_hyprglass || return 0
  if [ "$state" = true ]; then
    value='0.92 0.92 1.0'
    kitty @ set-background-opacity 0.88 >/dev/null 2>&1 || true
  else
    value='1 1 1'
    kitty @ set-background-opacity 1 >/dev/null 2>&1 || true
  fi
  # ponytail: Kitty-only; if other apps self-manage transparency, drive their native toggle here.
  hyprctl eval "hl.plugin.hyprglass.config({ enabled = $state })" >/dev/null
  for addr in $(hyprctl -j clients 2>/dev/null | jq -r '.[].address'); do
    hyprctl dispatch "hl.dsp.window.set_prop({ prop = \"opacity\", value = \"$value\", window = \"address:$addr\" })" >/dev/null 2>&1 || true
  done
  notify "apps $state"
}

set_shell() {
  local state="$1"
  require_hyprglass || return 0
  hyprctl eval "hl.plugin.hyprglass.config({ layers = { enabled = $state } })" >/dev/null
  if [ "$state" = true ]; then
    noctalia msg config-set shell.panel.transparency_mode "'glass'" >/dev/null
    noctalia msg config-set bar.main.compositor_blur true >/dev/null
    noctalia msg config-set dock.compositor_blur true >/dev/null
    noctalia msg config-set bar.main.background_opacity 0.42 >/dev/null
    noctalia msg config-set dock.background_opacity 0.72 >/dev/null
  else
    noctalia msg config-set shell.panel.transparency_mode "'solid'" >/dev/null
    noctalia msg config-set bar.main.compositor_blur false >/dev/null
    noctalia msg config-set dock.compositor_blur false >/dev/null
    noctalia msg config-set bar.main.background_opacity 1.0 >/dev/null
    noctalia msg config-set dock.background_opacity 1.0 >/dev/null
  fi
  notify "shell $state"
}

list() {
  local s win shell current
  s=$(hyprctl -j hyprglass status 2>/dev/null || printf '{}')
  win=$(printf '%s\n' "$s" | jq -r '.features.windows.enabled // false')
  shell=$(printf '%s\n' "$s" | jq -r '.features.layers.enabled // false')
  current=$(hyprctl getoption plugin:hyprglass:default_preset 2>/dev/null | sed -n '1s/^str: //p')

  row() {
    if [ "$current" = "$1" ]; then
      printf '* %s\n' "$2"
    else
      printf '  %s\n' "$2"
    fi
  }
  state_row() {
    if [ "$2" = "$1" ]; then
      printf '* %s\n' "$3"
    else
      printf '  %s\n' "$3"
    fi
  }

  row liquid 'Liquid Glass'
  row matte 'Matte Frosted'
  row lens 'Morphed Lens'
  state_row "$win" true 'App Glass On'
  state_row "$win" false 'App Glass Off'
  state_row "$shell" true 'Shell Glass On'
  state_row "$shell" false 'Shell Glass Off'
}

case "${1:-}" in
  --list)
    list
    ;;
  '')
    list | rofi -dmenu -p 'Glass mode'
    ;;
  *App*On*)
    set_apps true
    ;;
  *App*Off*)
    set_apps false
    ;;
  *Shell*On*)
    set_shell true
    ;;
  *Shell*Off*)
    set_shell false
    ;;
  *Liquid*)
    apply liquid
    ;;
  *Matte*)
    apply matte
    ;;
  *Lens*)
    apply lens
    ;;
  *On*)
    set_shell true
    ;;
  *Off*)
    set_shell false
    ;;
esac
exit 0
