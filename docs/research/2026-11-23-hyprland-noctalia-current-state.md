---
date: 2026-11-23
verified: 2026-11-23 20:40
status: current-state
tags: [desktop, hyprland, noctalia, arch, setup]
source: live system inspection + prior audit
---

# Hyprland + Noctalia — current state (2026-11-23)

"Nactalia" = Noctalia v5 on Hyprland. Session start after reboot is the `Hyprland + Noctalia` SDDM entry (`NOCTALIA_SESSION=1`). Hyprland 0.57.2, Noctalia 5.6.0, portal-hyprland 1.5.0. Display eDP-1 1920x1080@60, scale 1, VRR off.

## Live stack

- `~/.config/hypr-noctalia/hyprland.conf` — Lua compositor config; `~/.config/noctalia/config.toml` — shell overrides. Both validated (`config ok`, `noctalia config validate` valid).
- `~/.config/hypr/hyprland.conf` is a symlink to the Noctalia config so the stock SDDM entry has a working fallback.
- waybar/swaync/walker/elephant units are masked; `hyprpolkitagent` and `hypridle` run.
- Noctalia window switcher: `style="icons"`, `mru=true`, `colorize_icons=false`, captions/count/app icons on, all outputs, all workspaces. Super+Tab overview + Super+Shift+Tab reverse. 95 binds / 95 unique / **0 duplicates**.
- CPU: `amd-pstate-epp`, governor `powersave`, profile `balanced`, EPP `balance_performance`; frequency scaled 1.11 GHz → 3.45 GHz under load. Working.

## Keymap highlights

- Launcher Super+D / Super+Space / Super+Ctrl+Return; clipboard Super+V; calculator key removed (still available via `/calc` in launcher); control center Super+Shift+C; session Super+Ctrl+P; DND Super+Shift+N.
- Lock Super+L / Super+Ctrl+L (verified via `loginctl lock-session`: `locked=true`, Noctalia lock screen shown).
- Scratchpad Super+S toggle, Super+Shift+S move (normal tiled move; pink border marker via dynamic props).
- Eye care Super+Ctrl+H (Noctalia launcher `/eye` provider); brightness widget right-click opens the same menu.
- Screenshots: Super+Print / Alt+F full, Alt+S region, Ctrl+F window, Super+A annotate, Super+Alt+A OCR. Saved to `~/Pictures/screenshots`.
- Wallpaper Super+W / Shift+W / Ctrl+W; night light Super+Shift+H; emoji Super+Ctrl+E; theme Super+Shift+M; bar Super+Ctrl+B; dock Super+Ctrl+D; window overview Super+Tab / Super+Shift+Tab.
- Window rules: zen opacity, pavucontrol float/center, PiP float/pin, special-workspace border, GTK portal dialogs, nm-connection-editor, `dotfiles-floating`. Verified nm-connection-editor floats at 800x700. 4-finger pinch fullscreen; 3-finger swipe preserved.
- Rofi now uses one global themed config at `~/.config/rofi/config.rasi` (Noctalia palette); the broken ML4W symlink was moved to `~/.config/rofi.ml4w-dangling-*`. Parse check clean.

## Eye care

Rofi-free themed Noctalia launcher provider (`[shell.launcher.dmenu.entry.eyecare]`, prefix `eye`) runs `~/mydotfiles/bin/eye-care.sh` (live path `~/.local/bin/eye-care.sh` is a symlink). Modes: Night light (Noctalia gamma force toggle), Blue-light filter (hyprshade 2600K), Grayscale (`~/.config/hypr/shaders/grayscale.glsl`), Dim (40%), Reset all. Brightness before Dim is saved and restored on any other mode or reset.

## Stability / A-B

- `jailbreak.service` and `/usr/local/bin/arch-performance.sh` were deleted by the user. It only ran failing `ryzenadj` PCI writes; it never affected amd-pstate.
- Baseline (service present, but ryzenadj already failed to init): stress plateau 85.5–85.6 °C. After deletion + reboot: 90.5–91.2 °C — not a valid cap comparison; difference is noise.
- Coredump baseline: 3 pre-login crashes (21:27/21:32, hyprpolkitagent ×2 + portal-hyprland). Zero new crashes across implementation, reboot, stress test, and lock test.
- Lock-before-sleep is handled by Noctalia (`lockscreen.enabled=true`, `lockscreen.lock_before_suspend=true`); no hypridle suspend listener. Suspend/lid test not run.

## Backups

- Timestamped configs in `~/.config/hypr-noctalia/` and `~/.config/noctalia/` (`*.p0bak-*`, `*.p1*`, `*.overview-*`, `*.special-*`, `*.shots-*`, `*.launcher-*`, etc.).
- `~/mydotfiles` holds the tracked setup: `.config/hypr-noctalia/{hyprland.conf,hypridle.conf,isolate-ml4w.sh,session/*}`, `.config/hypr/{hyprland.conf symlink,shaders/grayscale.glsl}`, `.config/noctalia/config.toml`, `.config/rofi/config.rasi`, `bin/eye-care.sh`, `bin/ocr-region.sh`. `install.sh --doctor` passes. Committed locally in: `da1e542`, `50fe7e8`, `234428a`, `b59bc0e`, `0dc09b2`, `8a252b7`, `b40a42f`, `f1fa765`. Nothing pushed.
- `~/.config/backups/noctalia-2026-11-22/` and the 45 MB archive remain.

## Customization pass (2026-11-23 evening)

- Bar: added nightlight + screenshot widgets; `peek = true` on sysmon/volume/brightness/battery/tray; bar restored visible after earlier toggle test.
- Theme: builtin Tokyo-Night now matches live GUI state; `shell_mode = "dark"`; `shell.font_family = "Fira Sans"`.
- Launcher: opens on All, `show_app_actions = true`, `category_icons_only = true`; `/eye` provider preserved.
- Control Center Home: hidden weather/calendar/screen-time tabs; shortcuts Wi-Fi, Bluetooth, night light, dark mode, DND, power profile.
- Low heat: plugin `auto_update = "none"`; sysmon polling CPU/RAM/network 10 s, disk 30 s, GPU 0; Noctalia CPU 0.5% before/after.
- Compositor: `noctalia-no-anim` layer rule for all Noctalia surfaces.
- Window switcher: icons + MRU + reverse overview bind.

Final verification at 20:40: `config ok`, `noctalia config validate` valid, 95 binds / 95 unique / 0 duplicates, no new coredumps (still the 3 pre-login baseline), jailbreak absent, amd-pstate-epp active, dotfiles doctor OK.

## Open

- 2-day coredump watch; AC/battery measurement plan from the decision note.
- Suspend/lid test only after user confirms work is saved.
- Night-light visual warmth needs an on-screen check by the user (gamma isn't captured by `grim`).
- Research report: `~/noctalia-deep-research-2026-11-23.md`.
- Multi-agent analysis winner (2026-11-23 21:05): GUI state precedence trap. `~/.local/state/noctalia/settings.toml` had `offline_mode = false` overriding the hand-written `config.toml` value, so network/HTTP calls were still enabled. Removed the GUI override (backup `settings.toml.precedence-20261123-210537`); `noctalia msg config-get shell.offline_mode` now returns `true`. Theme duplicates in GUI state match config and were left alone.

## UI pass — final state (2026-11-24)

Every value below was read out of the live `config.toml` / `hyprland.conf` when this section was written. It replaces the intermediate Peach-era notes and the short-lived "animations removed" step, both of which are no longer true.

### Theme — Tokyo Night everywhere

- **Shell**: `theme.source = "builtin"`, `theme.builtin = "Tokyo-Night"`. The custom `Peach` palette is retired — the file and its backups stay in `palettes/`, nothing loads it.
- **Compositor**: rounding 14, gaps 8 in / 16 out, active border `—`, inactive `—`, shadow `rgba(16161e66)`, blur size 6 with 2 passes.
- **Terminals**: kitty includes `~/.config/kitty/themes/tokyo-night.conf` (the Peach include is gone); `foot.ini` carries the same Tokyo ANSI block.
- **GTK**: WhiteSur-Dark-solid with `Sweet-cursors`. The old config asked for `Bibata-Modern-Ice`, which was never installed, so the cursor had been silently falling back.

### Bar — full anatomy

| Property | Value |
|---|---|
| position | `top` (inherited from `[bar.default]`) |
| thickness | 32 px |
| margin_edge | 6 px (floats off the screen edge) |
| margin_ends | `8%` |
| radius | 16 on all four corners |
| border | `outline_variant` at 1.0 px |
| background_opacity | 0.55 over compositor blur |
| shadow / contact_shadow | on / on |
| panel_overlap | 1 px |
| padding / widget_spacing | 12 / 5 |
| capsule_thickness | 0.72 (fraction of bar height) |
| hover_highlight | on |
| font_weight | 600 |
| smart auto-hide | on (pointer auto_hide off, reserve-while-visible on) |

Lanes:

- `start` = `['group:g0', 'workspaces']`
- `center` = `['clock']`
- `end` = `['media', 'group:g1', 'group:g3']`

Capsule groups (styling cascades from the bar, overridden per group):

| Group | Members | Fill | Foreground | Radius | Border | Padding |
|---|---|---|---|---|---|---|
| `g0` | arch, launcher | `surface_container_high` | `primary` | 12 | `outline_variant` | 5.0 |
| `g1` | network, bluetooth, volume, brightness, battery | `surface_container_high` | `primary` | 16 | `primary` | 6.0 |
| `g3` | tray, notifications, privacy, control-center, session | `surface_container` | `on_surface_variant` | 12 | `outline_variant` | 5.0 |

Per-widget icon accents inside the system pill: network `primary` · bluetooth `secondary` · volume `primary` · brightness `tertiary` · battery `primary`. Green (`tertiary`) appears once, as the brightness marker.

### Workspaces

- `style = "focus_hint"` — inactive workspaces are dots, the focused one is an expanded pill.
- Labels off (`show_labels = false`) and no app icon inside the active pill (`show_icons = false`), matching the reference video.
- `active_pill_size = 2.4`, `inactive_pill_size = 1.0`, `pill_scale = 0.85`.
- Colours: focused `primary`, occupied `secondary`, empty `outline_variant`, urgent `error`.

### Clock, media, tray

- **Clock** (center lane): `format = "{:%a %d %b  %H:%M}"`, capsule fill `surface_container_highest`, outline `secondary`, radius 14, padding 8, text `on_surface`.
- **Media**: `album_art_only = on`, `art_size = 18` px, `hide_when_no_media = on`, `title_scroll = "on_hover"`. Left-click opens the Media tab, right-click toggles play/pause.
- **Tray**: `drawer = on`, `glyph_position = "before"`, `drawer_columns = 3`, `drawer_item_size = 20`, `hide_passive = on`. An empty tray hides itself, so the chevron only appears once an SNI app registers.
- **Peek**: `network, bluetooth, volume, brightness, battery, tray` show their glyph only and slide the value out on hover, which is what keeps the bar free of long status strings.

### Animations — smooth and fast

- Compositor: a single `smooth` curve (0.05,0.9) → (0.1,1.0), leaf speeds 7–10, `popin 97%`, `slidefade 8%`. No loops, no border-angle transitions, no fade-on-everything.
- Shell: `shell.animation.enabled = on`, `speed = 1.6`. `lockscreen.transition = []`.

### Panels, OSD, notifications, launcher

- `shell.panel.transparency_mode = "soft"` with `list_item_background = on` — `glass` let terminal text bleed through launcher and clipboard rows.
- `shell.corner_radius_scale = 1.15`, `settings_window_translucent = on`, panel `border_color = "primary"`.
- Control center: `placement = "—"`, `position = "—"`.
- Notifications 380 px wide, max 4 visible; OSD at `bottom_center`; launcher width 820 px.

### Dock

- `enabled = on` — written explicitly, because a `[dock]` table without it made reload fall back to disabled, which is why the dock never rendered before.
- `position = "bottom"`, `icon_size = 44`, `radius = 18`, `border_width = 1.0`, `margin_edge = 8` (floats), `magnification_scale = 1.35`, `active_scale = 1.05`, `launcher_position = "start"`.
- Pinned: `kitty`, `brave-browser`, `org.gnome.Nautilus`, `firefox`.
- `smart_auto_hide = on`, `auto_hide = off`, `reserve_space = off`.

### Smart auto-hide

Both surfaces follow the active workspace: visible on an empty workspace, hidden as soon as a window is there. The bar releases its reserved gap while hidden (`auto_hide_reserve_space = true`) and peeks briefly on workspace switch. Captures therefore need `noctalia msg config-set bar.main.smart_auto_hide false` first, then set it back to `true`.

### ML4W cleanup

- 14 dangling `~/.config` symlinks from the deleted setup were moved (not deleted) to `~/.config/ml4w-leftovers-<ts>/`.
- Real `gtk-3.0/settings.ini`, `gtk-4.0/settings.ini` and `xsettingsd/xsettingsd.conf` were recreated (WhiteSur-Dark-solid, Fira Sans 11); they are live-only, not tracked.

### Verification (2026-11-24)

`noctalia config validate` clean (zero warnings); `hyprctl configerrors` empty; `noctalia msg` confirms `widget.workspaces.style = focus_hint`, `show_icons = false`, `widget.media.album_art_only = true`, `bar.main.smart_auto_hide = true`; shell alive (PID 5419); `config.toml` byte-identical to `~/mydotfiles/.config/noctalia/config.toml` and still owned `sahil:sahil`. Visual checks via `grim` crops: `/tmp/bar7.jpg` (full bar), `/tmp/bar7-left.jpg` (dots + active pill), `/tmp/bar6-right.jpg` (media art + system + action clusters).

Backups: `~/.config/noctalia/config.toml.{uipass,barlook,cleanbar,cleanbar2,cleanbar3,dockfix,smart,tokyo,barcustom,lau}-*`, `~/.config/hypr-noctalia/hyprland.conf.{look,anim}-*`, `~/.config/ml4w-leftovers-*`.

### Gotchas worth remembering

- **State precedence**: `~/.local/state/noctalia/settings.toml` beats `config.toml` for keys the GUI has touched. `widget.workspaces.style` was stuck on `minimal` after a hand edit and only moved with `noctalia msg config-set`. Always mirror a change into `config.toml` *and* push it through IPC.
- **Dock**: a `[dock]` table without `enabled` silently means disabled.
- **Borders**: two-colour gradient strings are rejected by the Lua config layer (`invalid color`); use a solid colour.
- **Validator renames**: `outline` → `outline_variant`; `circular_album_art` does not exist in 5.6.0.
- **`hyprctl layers`** returns nothing on 0.57.2, so layer diagnostics come from captures.

### Not verified / open

- Lock screen: no password available in this session, so it was not exercised.
- Gamma / night-light warmth cannot be captured by `grim`.
- Weather glyph beside the clock is intentionally absent: `[widget.weather]` needs a `[weather]` location first.
- Tray chevron only shows while a StatusNotifierItem app is running.
