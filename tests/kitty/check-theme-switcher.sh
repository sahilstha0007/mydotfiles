#!/bin/sh
# Checks theme-switcher.sh against throwaway config trees:
#   1. kanagawa -> kitty include AND tmux palette line both rewritten
#   2. tokyo-night -> kitty only (no tmux palette), tmux line untouched
#   3. bogus theme -> exit 1, nothing rewritten
#   4. the shared state file is written for btop/lazygit consumers
#   5. btop-themed resolves the config from that state, with a fallback
set -eu
SW="$HOME/.config/kitty/scripts/theme-switcher.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/kitty/themes" "$tmp/tmux" "$tmp/bin" "$tmp/btop"
printf 'include /old/themes/apple-glass.conf\n' > "$tmp/kitty/custom.conf"
for t in apple-glass kanagawa tokyo-night; do : > "$tmp/kitty/themes/$t.conf"; done
printf 'source-file -q /old/colors-apple-glass.conf\n' > "$tmp/tmux/tmux.conf"
for t in apple-glass kanagawa; do : > "$tmp/tmux/colors-$t.conf"; done
: > "$tmp/btop/btop-apple-glass.conf"
: > "$tmp/btop/btop-kanagawa.conf"
: > "$tmp/btop/btop.conf"
printf '#!/bin/sh\necho "$@"\n' > "$tmp/bin/btop"
chmod +x "$tmp/bin/btop"

run() { env -u TMUX -u KITTY_LISTEN_ON TERMINAL_THEME_STATE="$tmp/state" KITTY_CUSTOM_CONF="$tmp/kitty/custom.conf" TMUX_CONFIG_DIR="$tmp/tmux" sh "$SW" "$1"; }

out=$(run kanagawa)
grep -q "themes/kanagawa.conf$" "$tmp/kitty/custom.conf" || { echo "FAIL kitty include"; exit 1; }
grep -q "colors-kanagawa.conf$" "$tmp/tmux/tmux.conf" || { echo "FAIL tmux palette"; exit 1; }
case "$out" in *kitty+tmux*) ;; *) echo "FAIL surfaces msg: $out"; exit 1 ;; esac
[ "$(cat "$tmp/state")" = kanagawa ] || { echo "FAIL state not written"; exit 1; }

out=$(run tokyo-night)
grep -q "themes/tokyo-night.conf$" "$tmp/kitty/custom.conf" || { echo "FAIL kitty tokyo"; exit 1; }
grep -q "colors-kanagawa.conf$" "$tmp/tmux/tmux.conf" || { echo "FAIL tmux should be untouched"; exit 1; }
case "$out" in *"kitty only"*) ;; *) echo "FAIL tokyo msg: $out"; exit 1 ;; esac
[ "$(cat "$tmp/state")" = tokyo-night ] || { echo "FAIL state tokyo"; exit 1; }

cp "$tmp/kitty/custom.conf" "$tmp/before"
if run does-not-exist >/dev/null 2>&1; then echo "FAIL bogus theme should exit 1"; exit 1; fi
cmp -s "$tmp/before" "$tmp/kitty/custom.conf" || { echo "FAIL bogus theme rewrote config"; exit 1; }

# btop-themed: state kanagawa -> kanagawa config; unknown theme -> fallback.
mkdir -p "$tmp/home/.config"
cp -R "$tmp/btop" "$tmp/home/.config/btop"
printf 'kanagawa\n' > "$tmp/state"
btop_themed="$HOME/.local/bin/btop-themed"
got=$(HOME="$tmp/home" TERMINAL_THEME_STATE="$tmp/state" PATH="$tmp/bin:$PATH" sh "$btop_themed" 2>/dev/null || true)
case "$got" in *btop-kanagawa.conf) ;; *) echo "FAIL btop-themed kanagawa: $got"; exit 1 ;; esac
printf 'does-not-exist\n' > "$tmp/state"
got=$(HOME="$tmp/home" TERMINAL_THEME_STATE="$tmp/state" PATH="$tmp/bin:$PATH" sh "$btop_themed" 2>/dev/null || true)
case "$got" in *btop-apple-glass.conf) ;; *) echo "FAIL btop-themed fallback: $got"; exit 1 ;; esac

echo "theme-switcher: all checks passed"
