#!/bin/sh
# Checks theme-switcher.sh against throwaway config trees:
#   1. kanagawa -> kitty include AND tmux palette line both rewritten
#   2. tokyo-night -> kitty only (no tmux palette), tmux line untouched
#   3. bogus theme -> exit 1, nothing rewritten
set -eu
SW="$HOME/.config/kitty/scripts/theme-switcher.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/kitty/themes" "$tmp/tmux"
printf 'include /old/themes/apple-glass.conf\n' > "$tmp/kitty/custom.conf"
for t in apple-glass kanagawa tokyo-night; do : > "$tmp/kitty/themes/$t.conf"; done
printf 'source-file -q /old/colors-apple-glass.conf\n' > "$tmp/tmux/tmux.conf"
for t in apple-glass kanagawa; do : > "$tmp/tmux/colors-$t.conf"; done

run() { env -u TMUX -u KITTY_LISTEN_ON KITTY_CUSTOM_CONF="$tmp/kitty/custom.conf" TMUX_CONFIG_DIR="$tmp/tmux" sh "$SW" "$1"; }

out=$(run kanagawa)
grep -q "themes/kanagawa.conf$" "$tmp/kitty/custom.conf" || { echo "FAIL kitty include"; exit 1; }
grep -q "colors-kanagawa.conf$" "$tmp/tmux/tmux.conf" || { echo "FAIL tmux palette"; exit 1; }
case "$out" in *kitty+tmux*) ;; *) echo "FAIL surfaces msg: $out"; exit 1 ;; esac

out=$(run tokyo-night)
grep -q "themes/tokyo-night.conf$" "$tmp/kitty/custom.conf" || { echo "FAIL kitty tokyo"; exit 1; }
grep -q "colors-kanagawa.conf$" "$tmp/tmux/tmux.conf" || { echo "FAIL tmux should be untouched"; exit 1; }
case "$out" in *"kitty only"*) ;; *) echo "FAIL tokyo msg: $out"; exit 1 ;; esac

cp "$tmp/kitty/custom.conf" "$tmp/before"
if run does-not-exist >/dev/null 2>&1; then echo "FAIL bogus theme should exit 1"; exit 1; fi
cmp -s "$tmp/before" "$tmp/kitty/custom.conf" || { echo "FAIL bogus theme rewrote config"; exit 1; }

echo "theme-switcher: all checks passed"
