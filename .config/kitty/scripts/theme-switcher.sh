#!/bin/sh
# Theme switcher for the terminal stack: kitty palette include + tmux palette
# source line, kept in lockstep. Interactive via fzf; pass a theme name to
# apply it directly (also what the tests use).
#
# A theme switches only the surfaces that have a file for it: tokyo-night
# exists for kitty only, so tmux keeps its current palette and the script
# says so. Reloading happens only in a live session (kitty socket / TMUX set).
set -u

kitty_conf="${KITTY_CUSTOM_CONF:-$HOME/.config/kitty/custom.conf}"
tmux_dir="${TMUX_CONFIG_DIR:-$HOME/.config/tmux}"
kitty_themes="$(dirname "$kitty_conf")/themes"

list_themes() {
  find "$kitty_themes" -maxdepth 1 -name '*.conf' 2>/dev/null | sed 's|.*/||; s|\.conf$||' | sort
}

# Write paths back $HOME-relative (kitty) / tilde (tmux) so the dotfiles stay
# portable: the original include lines used $HOME and ~, and a switcher run
# must not quietly bake this machine's absolute path into the repo.
_home_rel() {
  case "$1" in
    "$HOME"/*) printf '%s%s' "$2" "${1#"$HOME"}" ;;
    *) printf '%s' "$1" ;;
  esac
}

apply_kitty() {
  sed -i "s|^include .*themes/.*\.conf$|include $(_home_rel "$kitty_themes/$1.conf" \$HOME)|" "$kitty_conf"
}

apply_tmux() {
  [ -f "$tmux_dir/colors-$1.conf" ] || return 1
  sed -i "s|^source-file -q .*colors-.*\.conf$|source-file -q $(_home_rel "$tmux_dir/colors-$1.conf" '~')|" "$tmux_dir/tmux.conf"
}

reload() {
  [ -n "${KITTY_LISTEN_ON:-}" ] && kitty @ load-config >/dev/null 2>&1
  [ -n "${TMUX:-}" ] && tmux source-file "$tmux_dir/tmux.conf" >/dev/null 2>&1
  return 0
}

theme="${1:-}"
if [ -z "$theme" ]; then
  theme=$(list_themes | fzf --no-sort --exact -i --reverse --prompt='Theme ❯ ' \
    --preview "bat --color=always --style=plain $kitty_themes/{}.conf" \
    --preview-window=right:60%) || exit 0
fi

[ -f "$kitty_themes/$theme.conf" ] || { echo "theme-switcher: unknown theme: $theme" >&2; exit 1; }

apply_kitty "$theme"
if apply_tmux "$theme"; then
  surfaces="kitty+tmux"
else
  surfaces="kitty only (no tmux palette for $theme)"
fi
# Shared state for the other consumers: btop-themed resolves its config from
# this, and .zshrc picks the matching lazygit theme.
state="${TERMINAL_THEME_STATE:-$HOME/.cache/terminal-theme}"
printf '%s\n' "$theme" > "$state" 2>/dev/null || true
reload
echo "theme: $theme -> $surfaces (btop/lazygit follow in new shells)"
