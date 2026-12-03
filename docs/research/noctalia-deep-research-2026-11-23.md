# Noctalia 5.6.0 Deep Research — consolidated report

**Date:** 2026-11-23
**Scope:** read-only synthesis of four agent research outputs + live-state note for this machine (Ryzen 7 5700U / Vega 8, Hyprland 0.57.2, Noctalia 5.6.0, low-heat priority).
**Output contract:** this is the only file written by this task. No installs, no sudo, no service changes.

---

## 1. Title + date + method

**Method (agent-reach platforms / backends actually used):**

| Backend | Used for | Status |
|---|---|---|
| **Exa** (`mcporter call exa.web_search_exa`) | page discovery; Reddit snippets (low-heat report only) | OK (one report: warn → verified working) |
| **Jina Reader** (`r.jina.ai/URL`) | official docs bodies, forum/article bodies, raw GitHub config files | OK; YouTube returned 401; Reddit direct reads 403 |
| **GitHub CLI** (`gh search repos`, `gh api`, code/tree search; authenticated, public data only) | repo metadata, READMEs, plugin manifests, issue text | OK |
| **V2EX public API** (`hot.json`, node/replies) + Exa index | one indexed thread | Partial — direct page behind CAPTCHA; one indexed thread ID returned empty from API |
| **Bilibili `bili-cli`** (`bili search` / `bili video`) | video titles, stats, descriptions | OK for search/metadata; comments empty, no subtitle tracks |
| **YouTube** (`yt-dlp` attempted; Jina for page metadata) | one showcase video | Partial — `yt-dlp` reached m3u8 but produced no subtitle file; chapters + visible comments only |
| **Reddit** | — | **UNAVAILABLE — no credentials; no login attempted.** Native backend off. Report 2 excluded Reddit entirely; report 4 quotes Reddit only from Exa's index, direct Jina 403. All Reddit items below are tagged `[INDEX/SNIPPET ONLY]`. |
| **Twitter/X** | — | **UNAVAILABLE — no credentials; no login attempted.** No data collected. |

Version check: `agent-reach check-update` (v1.6.1 advertised; not installed, per task constraints).

**Tag legend:** `[FACT]` = quoted doc/repo/API data or repo metadata · `[COMMUNITY OPINION]` = forum/social/video author opinion · `[INFERENCE]` = interpretation for this machine. Claims found only in a search index/snippet are additionally marked `[INDEX/SNIPPET ONLY]`.

---

## 2. Executive summary — 10 biggest takeaways

1. `[FACT]` Config precedence is the #1 trap: `~/.config/noctalia/*.toml` is merged alphabetically, but GUI-written `~/.local/state/noctalia/settings.toml` loads last and wins. — https://docs.noctalia.dev/noctalia/configuration/
2. `[FACT]` Hot reload is ~150 ms after write; `noctalia config validate` and `noctalia config export` are the supported check/export path. — https://docs.noctalia.dev/noctalia/configuration/
3. `[FACT]` There are explicit low-heat knobs: global `[shell.animation] enabled`, per-bar `compositor_blur`, and per-metric sysmon poll seconds where `0` means "never sampled, no wakeups". — https://docs.noctalia.dev/noctalia/configuration/shell/ · https://docs.noctalia.dev/noctalia/bar/ · https://docs.noctalia.dev/noctalia/services/system-monitor/
4. `[FACT]` The bar tray widget is the documented hot spot: a user measured 64 ms frame callbacks every 1.5 s from an SNI tooltip; issue still OPEN. — https://github.com/noctalia-dev/noctalia/issues/5292
5. `[FACT]` Plugins are inactive until enabled, but can run headless services for the whole session; source auto-update defaults to startup + every 6 hours. — https://docs.noctalia.dev/noctalia/plugins/
6. `[FACT]` v5.6.0 (released 2026-11-20) is a good baseline: startup no longer blocks on PipeWire, icon lookups use indexed theme dirs/GTK caches, child processes reaped via pidfd instead of 100 ms polling. — https://github.com/noctalia-dev/noctalia/releases/tag/v5.6.0
7. `[FACT]` Two heat-relevant bugs on this exact class of hardware: brightness-up after undock needs an explicit output (`eDP-1`), and libfprint thermal protection permanently disables fingerprint for that lock. — https://github.com/noctalia-dev/noctalia/issues/5499 · https://github.com/noctalia-dev/noctalia/issues/5377
8. `[COMMUNITY OPINION]` v5's C++/Quickshell-free rewrite is widely reported as lighter than v4/Quickshell shells, but one HN measurement put Noctalia at ~221 MB VRAM vs ashell ~2 MB / ironbar ~10 MB. — https://news.ycombinator.com/item?id=49942162
9. `[COMMUNITY OPINION]` Recurring praise: out-of-the-box completeness and aesthetics; recurring complaints: beta churn/property renames, no v4→v5 migration, opinionated plugin API, VPN widget still needs `nmcli`. — https://discuss.cachyos.org/t/.../34123 · https://byteiota.com/noctalia-5-wayland-desktop-shell-stable-cpp-rewrite
10. `[INFERENCE]` For this machine the highest-value, lowest-risk changes are one-line config edits (blur/animation off, `auto_update = "none"`, sysmon polling), not new plugins or new widgets; the `/eye` provider, IPC screenshots, and `icons`+MRU switcher already cover the "nice" parts.

---

## 3. Official docs findings (grouped; exact URLs + short quotes)

### Configuration stack — https://docs.noctalia.dev/noctalia/configuration/
- `[FACT]` "put your own configuration in `~/.config/noctalia/`"; GUI changes land in `~/.local/state/noctalia/settings.toml`.
- `[FACT]` "Noctalia reads every `*.toml` file in that folder, sorts them alphabetically, and merges them into one config."
- `[FACT]` Load order: "1. Built-in defaults 2. System-level defaults in `$XDG_CONFIG_DIRS/noctalia/` … 3. Your `*.toml` files … 4. GUI-managed overrides in … `settings.toml`".
- `[FACT]` "Because `settings.toml` loads last, it wins when it contains the same setting as your hand-written config layer."
- `[FACT]` "The including file wins" for `[include]`.
- `[FACT]` "A save is applied about 150 ms after the file is written"; removing a config file also reloads.
- `[FACT]` Commands: `noctalia config validate`, `noctalia config export > noctalia-config.toml`, `noctalia config export --credentials omit`.
- `[FACT]` Paths: config `~/.config/noctalia/config.toml`; state `~/.local/state/noctalia/settings.toml`; local plugins `~/.local/share/noctalia/plugins/`; plugin caches `~/.local/state/noctalia/plugins/sources/`; palettes `~/.config/noctalia/palettes/`.
- Global shell — https://docs.noctalia.dev/noctalia/configuration/shell/: `[FACT]` `[shell.animation] enabled = true; speed = 1.0`; `[hot_corners] enabled = false; delay_ms = 0`.
- `[INFERENCE]` Always edit `~/.config/noctalia/config.toml` here; treat `settings.toml` as GUI drift, not source of truth.

### Bar — https://docs.noctalia.dev/noctalia/bar/ · https://docs.noctalia.dev/noctalia/bar/widgets/ · https://docs.noctalia.dev/noctalia/bar/actions/
- `[FACT]` "Bars are defined as named subtables under `[bar.*]`. Each bar is spawned on every connected monitor".
- `[FACT]` Default lanes: `start = ["launcher","wallpaper","workspaces"]`, `center = ["clock"]`, `end = ["media","tray","notifications","clipboard","network","bluetooth","volume","brightness","battery","control-center","session"]`.
- `[FACT]` "`compositor_blur = true` publishes the bar's shape as a blur region… Set it to `false` to clear the bar's blur request".
- `[FACT]` "`click_through = true` … so clicks there reach the window underneath".
- `[FACT]` "Disabled widgets are not created and consume no resources"; `custom_label` and `show_glyph = false` work on all widgets including plugin widgets.
- `[FACT]` Plugin widget type: `type = "<author>/<plugin>:<entry>"`.
- `[FACT]` Actions: gestures `left|right|middle|back|forward|scroll_up|scroll_down|scroll_left|scroll_right`; "There are no modifier combinations such as `ctrl+left`"; forms `<IPC command>`, `exec <shell>`, `none`.
- `[FACT]` "Reach for `exec` only when nothing in that list covers what you want… `media toggle` is the right way to pause playback, not `exec playerctl play-pause`."
- `[FACT]` Noctalia-side answer to compositor animations: "Set `transition = []` to disable lock and unlock animations." (https://docs.noctalia.dev/noctalia/configuration/shell/)

### Launcher / IPC — https://docs.noctalia.dev/noctalia/launcher/ · https://docs.noctalia.dev/noctalia/ipc/
- `[FACT]` `noctalia dmenu` is "a stdin/stdout picker": `printf 'alpha\nbeta\ngamma\n' | noctalia dmenu -p "Pick"`; exit `0` on selection, `1` on Escape.
- `[FACT]` It "talks to the running Noctalia instance on the same `XDG_RUNTIME_DIR` and `WAYLAND_DISPLAY`".
- `[FACT]` Persistent providers: `[shell.launcher.dmenu.entry.<id>]` with `command`, `exec`, `prefix`, `provider_prefix`, `global`, `freeform`.
- `[FACT]` "`{selection}` … and `{query}` … are inserted already shell-quoted"; "Do not add your own quotes around `{selection}` or `{query}`".
- `[FACT]` "`exec` runs as a detached command; it does not automatically open a terminal."
- `[FACT]` "Dmenu and plugin provider prefixes … do not appear in the Settings UI."
- `[FACT]` All commands: `noctalia msg <command>`; discover with `noctalia msg --help`; config helpers `status`, `config-reload`, `config-get`, `config-set` (writes `settings.toml`), `config-validate` path via `noctalia config validate`.
- `[FACT]` Hooks example: `[hooks] started = "noctalia msg panel-toggle launcher"`.
- IPC category pages `[FACT]`: https://docs.noctalia.dev/noctalia/ipc/shell/ · https://docs.noctalia.dev/noctalia/ipc/surfaces/ · https://docs.noctalia.dev/noctalia/ipc/media-and-ui/ · https://docs.noctalia.dev/noctalia/ipc/plugins/ · https://docs.noctalia.dev/noctalia/ipc/system-controls/
- `[FACT]` Window switcher — https://docs.noctalia.dev/noctalia/ipc/shell/#window-switcher: `icons` "uses a stationary grid … without capturing previews"; `mru = true` orders by most recent use; motion "follow[s] `[shell.animation]`". **Already in use here.**

### Theming — https://docs.noctalia.dev/noctalia/theming/
- `[FACT]` `[theme] mode = "dark" | "light" | "auto"; shell_mode = "follow" | "dark" | "light" | "auto"; source = "builtin" | "wallpaper" | "community" | "custom"`.
- `[FACT]` "`auto` switches … using the shared sunrise/sunset schedule in `[location]` (same rules as Night Light)".
- `[FACT]` "`community` fetches from `https://api.noctalia.dev/palette/<name>`"; catalog refresh happens on every launch/config reload (per low-heat report).
- `[FACT]` Built-ins: "Ayu, Catppuccin, Dracula, Eldritch, Gruvbox, Kanagawa, Noctalia, Nord, Rosé Pine, Tokyo-Night".
- `[FACT]` Companion pages: https://docs.noctalia.dev/noctalia/theming/palette/ · https://docs.noctalia.dev/noctalia/theming/app-theming/ · https://docs.noctalia.dev/noctalia/theming/templates/
- `[FACT]` Templates use `<* *>` blocks and `{{ }}` expressions; matugen's `{% %}` is not interchangeable — https://docs.noctalia.dev/noctalia/theming/templates/.
- `[FACT]` "Templates and the GNOME `color-scheme` preference never follow `shell_mode`".
- `[INFERENCE]` For low heat prefer `builtin` or `custom` palette over `community`/`wallpaper` re-resolution.

### Plugins — https://docs.noctalia.dev/noctalia/plugins/ · https://docs.noctalia.dev/noctalia/plugins/official-plugins/ · https://docs.noctalia.dev/noctalia/plugins/development/
- `[FACT]` "Plugins extend Noctalia with bar widgets, desktop widgets, shell panels, control-center shortcuts, launcher providers, and headless background services".
- `[FACT]` Sources: `https://github.com/noctalia-dev/official-plugins` and `https://github.com/noctalia-dev/community-plugins`.
- `[FACT]` "Nothing is active until you enable it - installed ≠ enabled."
- `[FACT]` `noctalia msg plugins list|enable|disable|update`; `plugins source add my-repo git https://github.com/me/my-plugins`.
- `[FACT]` `[plugins].auto_update`: `"all"` (default, startup + every 6 h), `"official"`, `"none"`.
- `[FACT]` Settings live in `[plugin_settings."<author>/<plugin>"]`; API-incompatible plugins are badged and cannot be enabled.
- `[FACT]` IPC dispatch: `noctalia msg plugin <author/plugin:entry> <target> <event> [payload]`; targets `focused`, connector, `all`.
- `[FACT]` Catalog claim: "381 plugins from the team and the community." — https://noctalia.dev/plugins

### Screenshot — https://docs.noctalia.dev/noctalia/bar/widgets/screenshot/ · https://docs.noctalia.dev/noctalia/ipc/media-and-ui/#screenshots
- `[FACT]` Uses `wlr-screencopy`; "The widget is omitted from the bar when screencopy is unavailable."
- `[FACT]` Output policy is global under `[shell.screenshot]`, shared by widget and IPC; "At least one of `save_to_file`, `copy_to_clipboard`, or `pipe_to_command` must be enabled".
- `[FACT]` Commands: `screenshot-region`, `screenshot-fullscreen [pick|DP-2|all]`, `screenshot-window`, `screenshot-annotate`, `annotate`.
- `[FACT]` Formats `png` (default) / `jpeg` / `webp` / `jxl`, `quality` 1–100 default 90 — https://docs.noctalia.dev/noctalia/configuration/shell/
- **Already in use here:** IPC screenshots into `~/Pictures/screenshots`; no change recommended.

### Night light — https://docs.noctalia.dev/noctalia/services/night-light/
- `[FACT]` Uses Wayland `wlr-gamma-control`; works on Hyprland; "Follows the `[location]` schedule when enabled; use `force` to ignore the schedule."
- `[FACT]` `[nightlight] enabled = false; force = false; temperature_day = 6500; temperature_night = 4000`.
- `[FACT]` "Day and night are separated by a **one-hour fade** centered on sunrise and sunset"; "Only the schedule fades."
- `[FACT]` Disabling "releases gamma control, which restores the compositor's native output instantly".
- `[FACT]` Scheduled brightness: `enable_scheduled_brightness`, `scheduled_day_brightness = 1.0`, `scheduled_night_brightness = 0.5` — works without gamma control.
- **Already in use here:** `/eye` provider toggles gamma force; avoid duplicating.

### System monitor — https://docs.noctalia.dev/noctalia/services/system-monitor/ · https://docs.noctalia.dev/noctalia/v5.6.0/services/system-monitor/ · https://docs.noctalia.dev/noctalia/plugins/development/runtime-api/
- `[FACT]` Defaults `cpu_poll_seconds = 2.0`, `gpu_poll_seconds = 5.0`, `memory_poll_seconds = 2.0`, `network_poll_seconds = 3.0`, `disk_poll_seconds = 10.0`.
- `[FACT]` "setting a value to `0` disables that metric group entirely - it is never sampled and schedules no wakeups"; non-zero clamped to 1–120 s.
- `[FACT]` "GPU probes run while a native widget displays a GPU stat or a plugin explicitly requests GPU monitoring"; iGPU `gpu_vram` unavailable per low-heat report.
- `[FACT]` "If every metric is set to `0`, no history is recorded and the graphs stop updating."
- `[FACT]` Plugin API: "`systemStats()` more often than that returns the same sample again"; `cpuCores()` "costs one extra `/proc/stat` read per second for as long as the plugin stays loaded"; `gpu_poll_seconds = 0` disables all GPU probing.
- `[FACT]` Audio: "`spectrum_frame_rate` … Higher rates are smoother but use more CPU and GPU." — https://docs.noctalia.dev/noctalia/services/audio/

---

## 4. GitHub ecosystem

### Top repos (`gh search repos … --sort stars`; stars/last push = `[FACT]` metadata, "demonstrates" = `[INFERENCE]`)

| Repo URL | ★ | Last push | What it demonstrates |
|---|---:|---|---|
| https://github.com/noctalia-dev/noctalia | 12,196 | 2026-11-22 | Canonical v5 source of truth for config keys/widget behavior |
| https://github.com/goodroot/hyprwhspr | 1,288 | 2026-11-23 | External speech integration; dmenu/IPC-adjacent, not theming |
| https://github.com/noctalia-dev/noctalia-greeter | 640 | 2026-11-22 | Sync greeter wallpaper/palette/font with desktop |
| https://github.com/yappologistic/Sung | 439 | 2026-10-10 | Material 3 app theming outside the shell |
| https://github.com/devon-systems/hoenn | 250 | 2026-11-23 | Fully declarative Nix/Home Manager config + IPC binds + layer rules |
| https://github.com/noctalia-dev/legacy-v4-plugins | 222 | 2026-07-22 | v4→v5 migration reference |
| https://github.com/noctalia-dev/community-plugins | 174 | 2026-11-23 | Plugin-store distribution, one dir per `<author>/<plugin>` |
| https://github.com/CachyOS/cachyos-niri-noctalia | 130 | 2026-08-10 | Vendor baseline settings to fork |
| https://github.com/noctalia-dev/official-plugins | 103 | 2026-11-19 | Reference implementations of every plugin entry kind |
| https://github.com/yappologistic/Nala | 91 | 2026-09-16 | Third-party Qt app reacting to Noctalia palette changes |

Next tier `[FACT metadata]`: https://github.com/SerrpentDagger/feathers-and-flame (70★, 2026-11-21 — wallpaper-derived colors, `wlsunset` night light, hide superfluous `.desktop` entries); https://github.com/noclueatthis/niri-noctalia-dotfiles (46★, 2026-07-15, README states v4); https://github.com/demencia89/noctalia-shell-androidconnect-plugin (39★, 2026-06-06); https://github.com/Mic92/noctalia-plugins (7★, 2026-11-12).

### Concrete snippets worth adopting (raw URLs)

`[FACT]` Named bar + dead-zone scroll — https://raw.githubusercontent.com/EbadShelby/dotfiles/main/.config/noctalia/settings.toml
```toml
[bar.default]
position = "bottom"
start = ["launcher", "workspaces", "taskbar"]
end = ["tray", "printer", "notifications", "github", "temp", "ram", "network", "volume", "battery", "clock"]
[bar.default.dead_zone.actions]
scroll_down = "workspace-switch next"
scroll_up = "workspace-switch prev"
```
`[FACT]` Provider prefixes — same raw URL: `[shell.launcher.providers.emoji] global = false; prefix = "e"`; `[shell.launcher.providers.wallpaper] prefix = "w"`.
`[FACT]` `noctalia msg` Hyprland binds (their `hl.bind`/`hl.dsp.exec_cmd` helper API) — https://raw.githubusercontent.com/devon-systems/hoenn/master/nix/modules/hyprland/noctalia.lua
```lua
hl.bind("SUPER + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"), { description = "Take a Screenshot" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("noctalia msg media toggle"), { locked = true, ... })
```
`[FACT]` namespace regex for compositor interop — same raw URL:
```lua
match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" }, no_anim = true
```
`[INFERENCE]` the regex is the reusable gem; the `hl.*` calls are that repo's helper, not stock Hyprland syntax.

`[FACT]` Dmenu provider with `{selection}`/`{query}` — https://raw.githubusercontent.com/1995parham/dotfiles/main/hyprland/noctalia/
```toml
[shell.launcher.dmenu.entry.run]
label = "Run"; prefix = "run"; freeform = true; exec = "{query}"
[shell.launcher.dmenu.entry.ssh]
label = "SSH"; command = "~/.config/noctalia/scripts/ssh-hosts.sh"
exec = "alacritty --title '{selection}' -e zsh -c \"ssh '{selection}'\""
```
`[FACT]` Screenshot piped, no file — https://raw.githubusercontent.com/1995parham/dotfiles/main/hyprland/noctalia/
```toml
[shell.screenshot]
copy_to_clipboard = false
pipe_command = "swash --stdin --name \"swash-$(date +'%Y-%m-%d_%H:%M:%S').png\""
pipe_to_command = true
save_to_file = false
```
`[FACT]` One-concern-per-file layout — https://raw.githubusercontent.com/Vantesh/dotfiles/main/home/dot_config/noctalia/ (`bar.toml`, `widgets.toml`, `services.toml`, `shell.toml`, `theme.toml`).

---

## 5. Community opinion

All items in this section are `[COMMUNITY OPINION]` unless marked otherwise. Sources unavailable at the end of this section.

**Praise**
- "lightweight, modern, attractive and quite different from the traditional desktop metaphor" — CachyOS Forum, https://discuss.cachyos.org/t/.../34123
- "it works extremely well — and without any real hacks" — CachyOS Forum, https://discuss.cachyos.org/t/.../34123?page=2
- "Noctalia is a sweet middle-ground… shell is much lighter on resources, it is fairly stable" — EndeavourOS Forum, https://forum.endeavouros.com/t/.../80655
- "It's superb! … can be daily driven without problems" — same URL.
- "well made, complete and beautiful" — LinuxCommunity.io, https://linuxcommunity.io/t/.../9500
- "no in-place upgrade path" + "300 MB memory leak wiped out and roughly six times less memory consumed per monitor" — Byteiota, https://byteiota.com/noctalia-5-wayland-desktop-shell-stable-cpp-rewrite (the leak figure is the outlet's report, not independently verified here).
- "very light!" and "resources went down, but looks got notably worse" — V2EX, https://www.v2ex.com/t/1231845
- "改下快捷键就能很好用" ("tweak the keybinds a bit and it works well") — V2EX, https://v2ex.com/t/1203303 `[INDEX/SNIPPET ONLY — API detail empty, page CAPTCHA]`
- "If you already have Hyprland / Niri / Sway running and just want a beautiful unified shell on top, Noctalia is the answer." — tux.fan, https://tux.fan/2026/07/14/noctalia-wayland-desktop-shell-2026

**Complaints**
- Polkit prompts on workspace/layout changes; not reproducible by other posters — CachyOS Forum, https://discuss.cachyos.org/t/.../34175
- "blurred overview wallpaper doesn't work", hibernation fails, VPN widget has no GUI — CachyOS Forum, https://discuss.cachyos.org/t/.../23550 (maintainer reply: "configure your VPN via `nmcli` indeed" = `[FACT]` from maintainer)
- "I need to open the Noctalia app launcher apart" (Niri overview doesn't search) — https://linuxcommunity.io/t/.../9500
- "vram usage is: niri = ~163mb -- noctalia = ~221mb ashell = ~2mb ironbar = ~10mb" — HN, https://news.ycombinator.com/item?id=49942162 (one user's measurement)
- "opinionated" plugin API; "your config doesn't migrate automatically" — https://byteiota.com/noctalia-5-wayland-desktop-shell-stable-cpp-rewrite
- "Be cautious with v5 on a workstation where beta software or configuration changes are unacceptable" — Cloudspress, https://www.cloudspress.com/... `[PARTIAL URL — as captured]`
- "property renames breaking dotfiles"; "reduced idle CPU wakeups" in 5.4 — Linuxiac, https://linuxiac.com/noctalia-5-4-... `[PARTIAL URL]`
- 5.6: "startup no longer blocks during PipeWire initialization"; lock needs distribution-provided `noctalia-pam-helper` — https://linuxiac.com/noctalia-5-6-... `[PARTIAL URL]`; corroborated as `[FACT]` by release notes.
- Caelestia comparison: "for performance noctalia def wins… for the looks animations on caelstia are really polished" and unverified "60-70% GPU usage while on idle???" — Reddit, https://www.reddit.com/r/cachyos/comments/1w5k5jy/noctalia_umbriel_vs_hyprland_caelestia/ and https://www.reddit.com/r/hyprland/comments/1xc548w/is_hyprland_celestia_shell_good/ `[INDEX/SNIPPET ONLY — no Reddit backend]`
- RAM reports vary wildly: "112MB Ram on void linux", "384mb in btop" — Reddit, https://www.reddit.com/r/Noctalia/comments/1x6ceo1/performance_or_resource_usage_from_v4_to_v5/ `[INDEX/SNIPPET ONLY]`

**Tips shared**
- Disable Waybar (`Ctrl+Super+B`) + SwayNC, run `noctalia --daemon`, add `hl.exec_cmd("noctalia --daemon")` to autostart — https://discuss.cachyos.org/t/.../34123?page=2
- Turn OFF overlapping services: Noctalia Notification Daemon, Idle actions, Hyprland template — GitHub issue, https://github.com/mylinuxforwork/dotfiles/issues/1830. Quote: "The few overlaps I encountered were mainly cases where both sides tried to own the same function".
- Diagnose Polkit with `journalctl -f | grep -Ei 'polkit|pkexec|authentication'` then `pkaction` before writing passwordless rules — https://discuss.cachyos.org/t/.../34175
- Migrate binds to `noctalia msg …`; `noctalia config export` → commit `config.toml`, `colors.json`, `plugins.json`; keep `~/.local/state/noctalia/{notification_history,clipboard,plugin-cache,community-*}` out of dotfiles — blog, https://blog.yangyus8.top/posts/noctalia-v5-dotfiles-stow-migration (commands verified by author = `[FACT]` for those commands)
- Pin a release tag; test in-session before autostart; keep previous shell config — https://tux.fan/2026/07/14/noctalia-wayland-desktop-shell-2026 · https://www.cloudspress.com/...
- Chinese template tip: unify GTK3/GTK4/Firefox buttons via one template — Bilibili video ID `BV138sn66Eg5` (ID from `bili search`; full URL not captured by agent)
- Other Bilibili IDs collected (titles/metadata only): `BV1suMc6vEam` (10,700 views), `BV1TCTi6NEia` (32,834 views; links `github.com/LanRhyme/dotfiles`), `BV1YvH76ZE3w` (links `github.com/sky1234762/ZEK-niri`), `BV1jeah6AEPe`, `BV1qUZ7BdEVt`.
- YouTube showcase chapters (bar customization at 6:41), no spoken subtitles — https://www.youtube.com/watch?v=mzUQs6NJNGI (content coverage = `[FACT]`)

**Unavailable / gap sources:** Reddit (native backend off, no credentials, no login attempted; Exa-index snippets only in report 4; excluded entirely in report 2), Twitter/X (same), Bilibili comments/subtitles (empty), YouTube subtitles (`yt-dlp` timeouts, Jina 401), V2EX direct page (CAPTCHA). Web search surfaced Reddit threads `r/hyprland` "Noctalia vs DankMaterialShell", "Hyprland with Noctalia any downsides", "Noctalia shell lightweight version" and `r/cachyos` "Noctalia Umbriel vs Hyprland Caelestia"; they were not accessed.

---

## 6. Dotfiles patterns (concrete, with source URLs)

| Pattern | Snippet | Source URL |
|---|---|---|
| Bar + dead-zone scroll | `[bar.default] … [bar.default.dead_zone.actions] scroll_down = "workspace-switch next"` | https://raw.githubusercontent.com/EbadShelby/dotfiles/main/.config/noctalia/settings.toml |
| Plugin enable/settings | `enabled = ["shangshui0302/github-kanban","andrewdems/printers","noctalia/screen_recorder","ycf/mawaqit"]` | https://raw.githubusercontent.com/EbadShelby/dotfiles/main/.config/noctalia/settings.toml |
| Launcher layout/prefix | `layout = "simple"; compact = true; category_icons_only = true`, providers `prefix = "e"` / `"w"` | https://raw.githubusercontent.com/EbadShelby/dotfiles/main/.config/noctalia/settings.toml |
| Theme from custom palette | `source = "custom"; custom_palette = "CatppuccinMochaBlue"; [theme.templates] enable_builtin_templates = false` | https://raw.githubusercontent.com/EbadShelby/dotfiles/main/.config/noctalia/settings.toml |
| Screenshot dir | `[shell.screenshot] directory = "/home/ebadshelby/Pictures/Screenshots"` | https://raw.githubusercontent.com/EbadShelby/dotfiles/main/.config/noctalia/settings.toml |
| IPC binds | `noctalia msg panel-toggle launcher` / `window-switcher open` / `screenshot-region` / `session lock` | https://raw.githubusercontent.com/devon-systems/hoenn/master/nix/modules/hyprland/noctalia.lua |
| Lid suspend | `switch:on:Lid Switch → noctalia msg session lock-and-suspend` | https://raw.githubusercontent.com/devon-systems/hoenn/master/nix/modules/hyprland/noctalia.lua |
| Polling defaults | `[system.monitor] cpu=2.0 gpu=5.0 memory=2.0 network=3.0 disk=10.0` | https://raw.githubusercontent.com/chikobara/dotfiles/main/.config/noctalia/config.toml |
| Launcher usage sort | `sort_by_usage = true; provider_prefix = "/"; auto_paste = "auto"` | https://raw.githubusercontent.com/chikobara/dotfiles/main/.config/noctalia/config.toml |
| Bar dead zones + hidden CC tabs | `left = "panel-toggle launcher"; right = "panel-toggle control-center"`; `hidden_tabs = ["weather","calendar","screen-time"]` | https://raw.githubusercontent.com/chikobara/dotfiles/main/.config/noctalia/config.toml |
| Capsule groups | `capsule = true; capsule_fill = "surface_container"; [[bar.default.capsule_group]] id = "g1"; members = [...]` | https://raw.githubusercontent.com/Vantesh/dotfiles/main/home/dot_config/noctalia/ |
| OSD media suppression | `[osd.kinds] media = false`; `[brightness] enable_ddcutil = true` | https://raw.githubusercontent.com/Vantesh/dotfiles/main/home/dot_config/noctalia/ |
| Wallpaper-driven theme | `source = "wallpaper"; wallpaper_scheme = "m3-content"; [wallpaper.automation] enabled = true; interval_seconds = 86400` | https://raw.githubusercontent.com/Vantesh/dotfiles/main/home/dot_config/noctalia/ |
| Prefix override `>` | `[shell.launcher] provider_prefix = ">"`; `[theme] source = "community"` | https://raw.githubusercontent.com/swrneko/dots-next/main/noctalia/config.toml |
| Per-machine profiles | `settings.X13GEN5.toml`, `settings.Z790E.toml`; own widget IDs (`[widget.e_clock] type = "clock"`) | https://raw.githubusercontent.com/tonigineer/dotfiles/main/.config/noctalia/profiles/elegant.toml |
| CachyOS skeleton | whole file is `[shell] polkit_agent = true` | https://raw.githubusercontent.com/CachyOS/cachyos-niri-noctalia/master/etc/skel/.config/noctalia/config.toml |

All snippets above are `[FACT]` verbatim from the raw files. `[INFERENCE]` cross-repo patterns: stable config in `~/.config/noctalia/`, GUI drift in state; capsule groups dominate; prefixes `/`, `>`, `e`, `w`; `noctalia msg` is the standard bind path; polling converges at 2/3/5/10 s; theme templates often selectively disabled.
Additional leads `[FACT: tree/API only]`: https://github.com/MannuVilasara/commaflies (`qs -c noctalia ipc call` alternate surface), https://github.com/x0d7x/dot (raw fetch 404 on `main`), https://github.com/acdcbyl/Dotfiles-arch, https://github.com/R7rainz/dotfiles, https://github.com/SerrpentDagger/feathers-and-flame, https://github.com/deadduck-09/Noctara-Dots.

---

## 7. Low-heat / thermal guidance for the 5700U

**Hardware FACT:** Ryzen 7 5700U = "15W Base TDP / PL2 25W … AMD Radeon™ RX Vega 8 (8 CU)" — https://spesification.com/cpu/amd-ryzen-7-5700u (spec aggregator); `[INFERENCE]` every GPU/CPU-heavy effect costs proportionally more here than on a dGPU desktop.

**Safe (FACT-backed knobs; cost is one-time, not recurring):**
- `[FACT]` `compositor_blur = false` clears only the bar's blur request — https://docs.noctalia.dev/noctalia/bar/. `[INFERENCE]` biggest plausible compositor-side saving on Vega 8.
- `[FACT]` global animation kill switch `shell.animation.enabled`; `transition = []` for lock/unlock — https://docs.noctalia.dev/noctalia/configuration/shell/.
- `[FACT]` sysmon `…_poll_seconds = 0` "never sampled and schedules no wakeups"; clamped 1–120 s otherwise — https://docs.noctalia.dev/noctalia/services/system-monitor/.
- `[FACT]` `icons` switcher style "does not capture window previews"; snapshots "frozen … captured one at a time and downsampled" — https://docs.noctalia.dev/noctalia/ipc/shell/#window-switcher. **Already satisfied here.**
- `[FACT]` `noctalia msg` binds are "one IPC client process per keypress; negligible" (low-heat report inference from docs) — https://docs.noctalia.dev/noctalia/ipc/.
- `[FACT]` 5.6.0 removes 100 ms child-process polling and blocking PipeWire init — https://github.com/noctalia-dev/noctalia/releases/tag/v5.6.0.
- `[FACT]` disabling night light "releases gamma control" — no residual work — https://docs.noctalia.dev/noctalia/services/night-light/.

**Costly (FACT + INFERENCE):**
- `[FACT]` tray widget: 64 ms `prepareFrame` every 1.5 s from one SNI tooltip; `["tray"]` → 7 slow frames/4.5 s; issue OPEN — https://github.com/noctalia-dev/noctalia/issues/5292. `[INFERENCE]` conditional on a chatty tray app.
- `[FACT]` `wallpaper_depth` "downloads the 99 MB … ONNX model" and runs local inference — https://docs.noctalia.dev/noctalia/plugins/official-plugins/. `[INFERENCE]` hard skip on a 15 W APU.
- `[FACT]` `mpvpaper` "Requires the external `mpvpaper` command (which pulls in mpv)" — https://github.com/noctalia-dev/official-plugins/blob/main/mpvpaper/plugin.toml. `[INFERENCE]` continuous video decode dominates the heat budget.
- `[FACT]` Bitwarden plugin starts `bw serve --hostname 127.0.0.1 --port <serve_port>` by default and "Restarting Noctalia leaves it running" — https://github.com/noctalia-dev/official-plugins/blob/main/bitwarden/README.md. `[INFERENCE]` persistent Node process.
- `[FACT]` plugin source auto-update = "startup and every 6 hours" by default; `auto_update = "none"` disables it — https://docs.noctalia.dev/noctalia/plugins/.
- `[FACT]` `cpuCores()` costs "one extra `/proc/stat` read per second for as long as the plugin stays loaded"; higher `spectrum_frame_rate` "use[s] more CPU and GPU" — https://docs.noctalia.dev/noctalia/plugins/development/runtime-api/ · https://docs.noctalia.dev/noctalia/services/audio/.
- `[FACT]` backdrop textures "stay loaded in GPU memory for the lifetime of the shell" — https://docs.noctalia.dev/noctalia/desktop/wallpaper/.
- `[FACT]` libfprint thermal protection cancels verification after 3–4 min and Noctalia "never tries again for the rest of that lock" — https://github.com/noctalia-dev/noctalia/issues/5377. `[INFERENCE]` expect password fallback after long locks; this is hardware heat, not shell heat.
- `[FACT]` historical ~16 monitor requests/s with 2 widgets × 2 bars (~2.4% CPU) fixed by commit `b096daa50f842c22332a04dbafd7d561d15825be` (2026-11-13, before 5.6.0) — https://github.com/noctalia-dev/noctalia/issues/5316. `[INFERENCE]` likely fixed on this build; verify with `strace -e trace=sendto` if symptoms recur.
- `[COMMUNITY OPINION]` Caelestia's animation/blur aesthetic is described as the bigger heat risk — https://www.reddit.com/r/cachyos/comments/1w5k5jy/noctalia_umbriel_vs_hyprland_caelestia/ `[INDEX/SNIPPET ONLY]`.
- `[INFERENCE]` assembled low-heat recipe (no doc calls it that): blur/animation off → polling zeroed/raised → no resident-service plugins → no auto-update → no video wallpaper → keep `icons` switcher and IPC screenshots.

---

## 8. Prioritized customization ideas for THIS setup

Baseline assumptions: edit only `~/.config/noctalia/config.toml`; `~/.config/noctalia/config validate` (actually `noctalia config validate`) after each batch; user reports 94 binds / 0 duplicates (current-state note says 95 — verify before adding any bind); `/eye` provider, IPC screenshots, `icons`+MRU switcher, `amd-pstate-epp` already done — none of those are repeated below.

| Pri | Action + exact config line / command | Expected cost | Source URL | Tags |
|---|---|---|---|---|
| P0 | Confirm current values first: `noctalia msg config-get shell.animation.enabled`, then set `[shell.animation]` / `enabled = false` if true (also stops switcher reveal motion). | 2 lines; no runtime cost; changes feel | https://docs.noctalia.dev/noctalia/configuration/shell/ | `[FACT]` knob, `[INFERENCE]` for this machine |
| P0 | In `[bar.<your-bar-name>]`: `compositor_blur = false` (only if currently true). Affects bar only, not panels/dock. | 1 line; removes blur region | https://docs.noctalia.dev/noctalia/bar/ | `[FACT]` |
| P0 | `[plugins]` / `auto_update = "none"` — removes startup + 6-hourly git wakeups; tradeoff: manual plugin updates. | 1 line; less background I/O | https://docs.noctalia.dev/noctalia/plugins/ | `[FACT]` |
| P0 | `[system.monitor]` / `gpu_poll_seconds = 0` (iGPU `gpu_vram` unavailable anyway), `cpu_poll_seconds = 10.0`, `memory_poll_seconds = 10.0`, `disk_poll_seconds = 30.0`; keep `cpu_temp` if sysmon uses it. `network_poll_seconds` raise toward 10 if not used. | 5 lines; fewer wakeups; graphs update slower | https://docs.noctalia.dev/noctalia/services/system-monitor/ · https://docs.noctalia.dev/noctalia/v5.6.0/services/system-monitor/ | `[FACT]` semantics, `[INFERENCE]` exact 10/30 values |
| P0 | Audit the bar's `tray` widget: if a chatty SNI app exists, set `peek = true` on `[widget.tray]` or remove `tray` from `[bar.<name>].end`. | 1 line; avoids 64 ms stalls | https://github.com/noctalia-dev/noctalia/issues/5292 · https://docs.noctalia.dev/noctalia/bar/widgets/ | `[FACT]` bug + knob, `[INFERENCE]` condition |
| P1 | Replace any remaining wrapper spawns with built-ins, e.g. `noctalia msg media toggle` instead of `exec playerctl …`; `noctalia dmenu` for script pickers. Use `noctalia msg --help` to find equivalents. | per-bind edit; fewer processes | https://docs.noctalia.dev/noctalia/bar/actions/ · https://docs.noctalia.dev/noctalia/launcher/ · https://docs.noctalia.dev/noctalia/ipc/ | `[FACT]` |
| P1 | `peek = true` on `sysmon`, `volume`, `brightness`, `battery` for the 1920×1080 panel — purely visual, **no polling saved**; do it only for tidiness. | 4 lines; zero heat effect | https://docs.noctalia.dev/noctalia/bar/widgets/ | `[FACT]` |
| P1 | Guarantee v5.6.0 stays the baseline; pin upgrades and re-run `noctalia config validate` after compositor/shell updates (5.4 renamed `surface_variant` → `surface_container`, `outline` → `outline_variant`). | process, not config; avoids breakage | https://linuxiac.com/noctalia-5-4-... `[PARTIAL URL]` · https://github.com/noctalia-dev/noctalia/releases/tag/v5.6.0 | `[FACT]` + `[COMMUNITY OPINION]` |
| P2 | Suppress compositor animations on Noctalia surfaces using the layer-rule namespace pattern from hoenn: `^noctalia-(bar-.+\|notification\|dock\|panel\|attached-panel\|osd\|window-switcher)$` with `no_anim = true`. `[INFERENCE]` translate their `hl.layer_rule` helper to your Lua config; verify with `hyprctl layerrules`. | 1 rule; no polling; verify syntax | https://raw.githubusercontent.com/devon-systems/hoenn/master/nix/modules/hyprland/noctalia.lua | `[FACT]` snippet, `[INFERENCE]` adaptation |
| P2 | `[wallpaper] transition = []` + keep `transition_on_startup = false` to avoid one-off transition work. `[INFERENCE — verify with `noctalia config validate`; docs list effects but do not explicitly state empty list disables wallpaper transitions; the explicit `transition = []` quote in docs is for lock/unlock animations.]` | 1 line; removes transition effect | https://docs.noctalia.dev/noctalia/desktop/wallpaper/ · https://docs.noctalia.dev/noctalia/configuration/shell/ | `[INFERENCE]` |
| P2 | If undocking ever occurs: `noctalia msg brightness-up eDP-1` (explicit output) until issue #5499 is fixed. In the normal single-panel case this is unnecessary. | command only | https://github.com/noctalia-dev/noctalia/issues/5499 | `[FACT]` |

Explicitly **not** recommended: new plugins, greeter sync, wallpaper-derived/community palettes, dmenu providers duplicating `/eye`, extra bars, or any new keybinds (keymap already dense with 0 duplicates).

---

## 9. Things NOT to do / caveats

- **Do not** put durable config in `~/.local/state/noctalia/settings.toml`; it wins over your hand-written files (https://docs.noctalia.dev/noctalia/configuration/). `[FACT]`
- **Do not** assume `noctalia config validate` clean means a widget ID resolves: a user hit `widget.notes: unrecognized widget type "noctalia/notes:notes"` while config still showed "✓ Config is valid" — https://blog.yangyus8.top/posts/noctalia-v5-dotfiles-stow-migration `[FACT — author-verified]`
- **Do not** expect v4 JSON config or plugins to migrate to v5 TOML; "no in-place upgrade path" — https://byteiota.com/noctalia-5-wayland-desktop-shell-stable-cpp-rewrite · https://tux.fan/2026/07/14/noctalia-wayland-desktop-shell-2026 `[COMMUNITY OPINION/FACT]`
- **Heavy plugins to skip:** `mpvpaper` (https://github.com/noctalia-dev/official-plugins/blob/main/mpvpaper/plugin.toml), `wallpaper_depth` (https://github.com/noctalia-dev/official-plugins/blob/main/wallpaper_depth/plugin.toml), `screen_recorder` service (https://docs.noctalia.dev/noctalia/plugins/official-plugins/), Bitwarden auto-start serve (https://github.com/noctalia-dev/official-plugins/blob/main/bitwarden/README.md), Lyrics/Timer services (https://github.com/noctalia-dev/official-plugins/blob/main/lyrics/plugin.toml `[ABBR IV URL in source]` · https://github.com/noctalia-dev/official-plugins/blob/main/timer/plugin.toml). `[FACT manifests]` + `[INFERENCE heat]`
- **Known bugs:** brightness control after undock (https://github.com/noctalia-dev/noctalia/issues/5499); fingerprint thermal cutoff (https://github.com/noctalia-dev/noctalia/issues/5377); numpad ignored with NumLock off (https://github.com/noctalia-dev/noctalia/issues/5486); GTK font-size regression, closed (https://github.com/noctalia-dev/noctalia/issues/5450); Polkit agent reports "Invalid password" for any failed non-cancelled auth (https://github.com/noctalia-dev/noctalia/issues/5501); touch-then-mouse bug on main only (https://github.com/noctalia-dev/noctalia/issues/5481); libjxl ABI break after Arch update, closed (https://github.com/noctalia-dev/noctalia/issues/5438); tray redraw stall OPEN (https://github.com/noctalia-dev/noctalia/issues/5292). All `[FACT]` issue reports.
- **5.6 packaging:** lock screen needs `noctalia-pam-helper` shipped by the distro or authentication fails — https://linuxiac.com/noctalia-5-6-... `[PARTIAL URL]` (corroborated `[FACT]`).
- **Unverified claims to treat as anecdote:** ~221 MB VRAM measurement (https://news.ycombinator.com/item?id=49942162); "60-70% GPU usage while on idle" for Caelestia (https://www.reddit.com/r/hyprland/comments/1xc548w/is_hyprland_celestia_shell_good/ `[INDEX/SNIPPET ONLY]`); wildly varying RAM numbers (https://www.reddit.com/r/Noctalia/comments/1x6ceo1/performance_or_resource_usage_from_v4_to_v5/ `[INDEX/SNIPPET ONLY]`); tux.fan's "v5 is in early alpha" (dated July 2026, superseded by stable 5.0.1+).
- **Coverage gaps:** Reddit and Twitter unavailable (no credentials, no login attempted); no Bilibili comments/subtitles; no YouTube subtitles; V2EX detail page behind CAPTCHA; Cloudspress/Linuxiac URLs truncated in the source reports. Do not treat these as negative findings.
- **Native vs snippet:** every Reddit quote and the `v2ex.com/t/1203303` quote are index/snippet-only, not fetched pages.

---

## 10. Appendix — full source URL list grouped by topic

**Official docs (current, unversioned)**
- https://docs.noctalia.dev/noctalia/configuration/
- https://docs.noctalia.dev/noctalia/configuration/shell/
- https://docs.noctalia.dev/noctalia/configuration/shell/#shell-settings
- https://docs.noctalia.dev/noctalia/bar/
- https://docs.noctalia.dev/noctalia/bar/widgets/
- https://docs.noctalia.dev/noctalia/bar/widgets/custom-button/
- https://docs.noctalia.dev/noctalia/bar/widgets/screenshot/
- https://docs.noctalia.dev/noctalia/bar/actions/
- https://docs.noctalia.dev/noctalia/launcher/
- https://docs.noctalia.dev/noctalia/ipc/
- https://docs.noctalia.dev/noctalia/ipc/shell/
- https://docs.noctalia.dev/noctalia/ipc/shell/#window-switcher
- https://docs.noctalia.dev/noctalia/ipc/surfaces/
- https://docs.noctalia.dev/noctalia/ipc/media-and-ui/
- https://docs.noctalia.dev/noctalia/ipc/media-and-ui/#screenshots
- https://docs.noctalia.dev/noctalia/ipc/plugins/
- https://docs.noctalia.dev/noctalia/ipc/system-controls/
- https://docs.noctalia.dev/noctalia/control-center/
- https://docs.noctalia.dev/noctalia/control-center/shortcuts/
- https://docs.noctalia.dev/noctalia/theming/
- https://docs.noctalia.dev/noctalia/theming/palette/
- https://docs.noctalia.dev/noctalia/theming/app-theming/
- https://docs.noctalia.dev/noctalia/theming/templates/
- https://docs.noctalia.dev/noctalia/plugins/
- https://docs.noctalia.dev/noctalia/plugins/official-plugins/
- https://docs.noctalia.dev/noctalia/plugins/development/
- https://docs.noctalia.dev/noctalia/plugins/development/runtime-api/
- https://docs.noctalia.dev/noctalia/services/night-light/
- https://docs.noctalia.dev/noctalia/services/system-monitor/
- https://docs.noctalia.dev/noctalia/v5.6.0/services/system-monitor/
- https://docs.noctalia.dev/noctalia/services/audio/
- https://docs.noctalia.dev/noctalia/desktop/wallpaper/
- https://docs.noctalia.dev/noctalia/getting-started/faq/
- https://docs.noctalia.dev/noctalia/compositor-settings/hyprland/
- https://docs.noctalia.dev/noctalia/compositor-settings/kde/
- https://noctalia.dev/plugins

**GitHub repos / releases / issues / plugin manifests**
- https://github.com/noctalia-dev/noctalia
- https://github.com/noctalia-dev/noctalia/releases/tag/v5.6.0
- https://github.com/noctalia-dev/noctalia/issues/5292
- https://github.com/noctalia-dev/noctalia/issues/5316
- https://github.com/noctalia-dev/noctalia/issues/5377
- https://github.com/noctalia-dev/noctalia/issues/5438
- https://github.com/noctalia-dev/noctalia/issues/5450
- https://github.com/noctalia-dev/noctalia/issues/5481
- https://github.com/noctalia-dev/noctalia/issues/5486
- https://github.com/noctalia-dev/noctalia/issues/5499
- https://github.com/noctalia-dev/noctalia/issues/5501
- https://github.com/noctalia-dev/noctalia-greeter
- https://github.com/noctalia-dev/legacy-v4-plugins
- https://github.com/noctalia-dev/community-plugins
- https://github.com/noctalia-dev/official-plugins
- https://github.com/noctalia-dev/official-plugins/blob/main/timer/plugin.toml
- https://github.com/noctalia-dev/official-plugins/blob/main/lyrics/plugin.toml
- https://github.com/noctalia-dev/official-plugins/blob/main/wallpaper_depth/plugin.toml
- https://github.com/noctalia-dev/official-plugins/tree/main/screen_recorder
- https://github.com/noctalia-dev/official-plugins/blob/main/bitwarden/README.md
- https://github.com/noctalia-dev/official-plugins/blob/main/mpvpaper/plugin.toml
- https://github.com/goodroot/hyprwhspr
- https://github.com/yappologistic/Sung
- https://github.com/yappologistic/Nala
- https://github.com/devon-systems/hoenn
- https://github.com/CachyOS/cachyos-niri-noctalia
- https://github.com/SerrpentDagger/feathers-and-flame
- https://github.com/noclueatthis/niri-noctalia-dotfiles
- https://github.com/demencia89/noctalia-shell-androidconnect-plugin
- https://github.com/Mic92/noctalia-plugins
- https://github.com/mylinuxforwork/dotfiles/issues/1830

**Dotfiles repos and raw files**
- https://github.com/EbadShelby/dotfiles
- https://raw.githubusercontent.com/EbadShelby/dotfiles/main/.config/noctalia/settings.toml
- https://github.com/devon-systems/hoenn
- https://raw.githubusercontent.com/devon-systems/hoenn/master/nix/modules/hyprland/noctalia.lua
- https://github.com/chikobara/dotfiles
- https://raw.githubusercontent.com/chikobara/dotfiles/main/.config/noctalia/config.toml
- https://github.com/chikobara/dotfiles/blob/main/.config/hypr/hyprland/keybinds.conf
- https://github.com/Vantesh/dotfiles
- https://raw.githubusercontent.com/Vantesh/dotfiles/main/home/dot_config/noctalia/
- https://github.com/CachyOS/cachyos-niri-noctalia
- https://raw.githubusercontent.com/CachyOS/cachyos-niri-noctalia/master/etc/skel/.config/noctalia/config.toml
- https://github.com/1995parham/dotfiles
- https://raw.githubusercontent.com/1995parham/dotfiles/main/hyprland/noctalia/
- https://github.com/swrneko/dots-next
- https://raw.githubusercontent.com/swrneko/dots-next/main/noctalia/config.toml
- https://github.com/tonigineer/dotfiles
- https://raw.githubusercontent.com/tonigineer/dotfiles/main/.config/noctalia/profiles/elegant.toml
- https://github.com/MannuVilasara/commaflies
- https://github.com/x0d7x/dot
- https://github.com/acdcbyl/Dotfiles-arch
- https://github.com/R7rainz/dotfiles
- https://github.com/deadduck-09/Noctara-Dots
- https://github.com/LanRhyme/dotfiles
- https://github.com/sky1234762/ZEK-niri

**Community / forums / articles / video**
- https://discuss.cachyos.org/t/.../34123
- https://discuss.cachyos.org/t/.../34123?page=2
- https://discuss.cachyos.org/t/.../23550
- https://discuss.cachyos.org/t/.../34175
- https://forum.endeavouros.com/t/.../80655
- https://linuxcommunity.io/t/.../9500
- https://news.ycombinator.com/item?id=49942162
- https://v2ex.com/t/1203303
- https://www.v2ex.com/t/1231845
- https://blog.yangyus8.top/posts/noctalia-v5-dotfiles-stow-migration
- https://tux.fan/2026/07/14/noctalia-wayland-desktop-shell-2026
- https://tux.fan/2026/07/14/noctalia-wayland-desktop-shell-2026/zh/...-zh
- https://www.cloudspress.com/...
- https://byteiota.com/noctalia-5-wayland-desktop-shell-stable-cpp-rewrite
- https://linuxiac.com/noctalia-5-4-...
- https://linuxiac.com/noctalia-5-6-...
- https://www.youtube.com/watch?v=mzUQs6NJNGI
- https://www.reddit.com/r/cachyos/comments/1w5k5jy/noctalia_umbriel_vs_hyprland_caelestia/ `[INDEX/SNIPPET ONLY]`
- https://www.reddit.com/r/hyprland/comments/1xc548w/is_hyprland_celestia_shell_good/ `[INDEX/SNIPPET ONLY]`
- https://www.reddit.com/r/hyprland/comments/1wpgg7u/ive_reached_my_limit_of_a_waybar_shell_but_i_dont/ `[INDEX/SNIPPET ONLY]`
- https://www.reddit.com/r/hyprland/comments/1sfccnc/quick_shell_over_others/ `[INDEX/SNIPPET ONLY]`
- https://www.reddit.com/r/Noctalia/comments/1x6ceo1/performance_or_resource_usage_from_v4_to_v5/ `[INDEX/SNIPPET ONLY]`
- https://www.reddit.com/r/niri/comments/1utrj4z/noctalia_v5_smooth_window_animations/ `[INDEX/SNIPPET ONLY]`
- Bilibili video IDs from `bili search` (full URLs not captured): `BV1suMc6vEam`, `BV1TCTi6NEia`, `BV1YvH76ZE3w`, `BV1jeah6AEPe`, `BV1qUZ7BdEVt`, `BV138sn66Eg5`

**Hardware spec / tooling**
- https://spesification.com/cpu/amd-ryzen-7-5700u
- https://raw.githubusercontent.com/Panniantong/agent-reach/main/docs/update.md

**Local inputs (not URLs):** `/home/sahil/2026-11-23-hyprland-noctalia-current-state.md` and the four agent tool-output files listed in the task.
