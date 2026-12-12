#!/usr/bin/env bash
# Static-palette gate: prove the Kitty coding profile resolves its colors from
# a committed static theme, with no wallpaper-derived include.
set -euo pipefail

SELF_PATH=$(readlink -f -- "${BASH_SOURCE[0]}")
REPO_ROOT=$(cd -- "$(dirname -- "$SELF_PATH")/../.." && pwd -P)
KITTY_DIR="${DOTFILES_KITTY_DIR:-$REPO_ROOT/.config/kitty}"

KITTY_CONF="$KITTY_DIR/kitty.conf"
CUSTOM_CONF="$KITTY_DIR/custom.conf"
# Don't pin one palette: the switcher rotates themes/*.conf, and this gate is
# about the include path being static (never wallpaper-derived).
THEME_NAME=$(sed -nE 's|^include[[:space:]].*/themes/([^/]+)\.conf$|\1|p' "$CUSTOM_CONF" | head -1)
THEME="$KITTY_DIR/themes/${THEME_NAME:-apple-glass}.conf"

for f in "$KITTY_CONF" "$CUSTOM_CONF" "$THEME"; do
  [ -f "$f" ] || { echo "FAIL: missing $f" >&2; exit 1; }
done

# kitty.conf -> custom.conf -> themes/<active>.conf is the only palette path.
grep -qE '^include[[:space:]].*custom\.conf' "$KITTY_CONF" || {
  echo "FAIL: kitty.conf does not include custom.conf" >&2
  exit 1
}
[ -n "$THEME_NAME" ] || {
  echo "FAIL: custom.conf does not include a themes/*.conf palette" >&2
  exit 1
}

# The static design must not pull in a wallpaper-derived palette at startup.
if grep -qE '^[[:space:]]*include[[:space:]].*colors-matugen' "$KITTY_CONF" "$CUSTOM_CONF"; then
  echo "FAIL: wallpaper-derived palette include reintroduced" >&2
  exit 1
fi

# Valid color0-15 (plus base fg/bg) in the committed theme.
for key in background foreground; do
  grep -qE "^${key}[[:space:]]+#[0-9a-fA-F]{6}" "$THEME" || {
    echo "FAIL: themes/${THEME_NAME:-apple-glass}.conf missing/invalid $key" >&2
    exit 1
  }
done
for i in $(seq 0 15); do
  grep -qE "^color${i}[[:space:]]+#[0-9a-fA-F]{6}" "$THEME" || {
    echo "FAIL: themes/${THEME_NAME:-apple-glass}.conf missing/invalid color$i" >&2
    exit 1
  }
done

echo "PASS: static ${THEME_NAME:-apple-glass} palette (color0-15 + fg/bg) resolves via kitty.conf -> custom.conf"
