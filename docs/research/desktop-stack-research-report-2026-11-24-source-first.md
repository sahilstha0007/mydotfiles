# Desktop stack comparison — source-first, for this HP Pavilion 15‑eh1xxx (2026‑11‑24)

**Report date:** 2026-11-24. **All URLs below were accessed 2026-11-24** (as recorded in the saved research outputs).

## 1. Ground truth, scope, and method/provenance

### 1.1 Machine ground truth (user-provided, not a web finding)

| Item | Value |
|---|---|
| Machine | HP Pavilion 15‑eh1xxx |
| APU | Ryzen 7 5700U (Zen 2 "Lucienne", 8c/16t) + Radeon Vega 8 |
| RAM / battery | 18 GB / 35 Wh |
| OS / kernel | Arch Linux, `linux-zen 7.3.5` |
| Current stack | Hyprland 0.57.2 + Noctalia 5.6.0 |
| Power cap | 28 W `ryzenadj` cap, ~83 °C Tctl |
| Other services | PipeWire, SDDM, UFW, Podman, Proton VPN |
| Config weight (user-reported) | ~115 binds + native IPC bridge |

These are local facts supplied in the request, not research findings; there is no URL for them.

### 1.2 Provenance

- The web research was performed by **OpenCode** research subagents; this report consumes four saved OpenCode tool outputs (`tool_20e6ac0e70013iiLNA8UP2gEGB`, `tool_20e63c705001jeHrgruXUqO8uz`, `tool_20e63c4930010hutRP8PQiWCM4`, `tool_20e65a430001V6tMs2IG3QpG7s`). No new web research and no shell commands were run for this report.
- **URLs are real, captured by OpenCode on 2026‑11‑24. Scores are judgments, not measurements.** Every score in §4–§6 is labeled `[INFERENCE]` and cites the fact(s) it rests on. The subjective/"adjusted" scores in the earlier outputs were **discarded**; all scores here were re-derived from the cited evidence. Identical numbers are a consequence of the same evidence, not copied values.
- Label semantics:
  - `[FACT]` — a version, license, package, issue state, documented option, or measured number that a saved source states. The URL is given inline.
  - `[COMMUNITY]` — a user report, forum/Reddit post, maintainer opinion in a discussion, or vendor marketing claim (not a controlled measurement on this laptop).
  - `[INFERENCE]` — this author's judgment/score/recommendation, always tied to cited facts.
- **"no data found"** means the saved outputs searched and found nothing usable for that metric on a Ryzen 7 5700U / Vega 8 laptop. It is never converted into a fabricated measurement. Where a score must still be given for the scorecard, the evidence key says "no data found" and the number is explicitly an inference from indirect evidence.
- **Cross-cutting confound:** firmware-level s2idle drain, the 28 W cap, and kernel issues affect *all* candidates equally. They are documented once in §3 and are **not** used to differentiate candidates in category B; B differentiates only compositor/shell-specific suspend, lock, lid, and thermal behavior.
- **Gap:** the source list in the COSMIC/KDE/GNOME saved output was truncated by the tool-output reader at `[S34]`; source keys `[S35]`–`[S45]` referenced in that output's body cannot be re-linked verbatim here. Their claims are cited by their in-body key and flagged in §9. No URL was invented to fill the gap.

### 1.3 Candidates covered

1. Hyprland 0.57.2 + Noctalia 5.6.0 (**current**)
2. Niri + Noctalia
3. Niri + DMS
4. DMS on Hyprland
5. Caelestia
6. Illogical Impulse
7. COSMIC
8. KDE Plasma 6
9. GNOME 51
10. Sway + Noctalia (**personally rejected by the user; listed for completeness**)
11. labwc + Noctalia

---

## 2. Source fact sheets per candidate

### 2.1 Hyprland 0.57.2 + Noctalia 5.6.0 (current)

| Field | Fact |
|---|---|
| Versions | Hyprland **v0.57.2, 2026-11-09** `[FACT](https://api.github.com/repos/hyprwm/Hyprland/releases)`; Noctalia **v5.6.0, 2026-11-20** `[FACT](https://api.github.com/repos/noctalia-dev/noctalia/releases)`; XDPH **v1.5.0, 2026-10-28** `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/releases/tag/v1.5.0)` |
| License | Hyprland BSD-3-Clause `[FACT](https://api.github.com/repos/hyprwm/Hyprland)`; Noctalia MIT `[FACT](https://github.com/noctalia-dev/noctalia)`; XDPH license **discrepancy** — GitHub says BSD-3-Clause, Arch package says MIT, **unverified** `[FACT](https://api.github.com/repos/hyprwm/xdg-desktop-portal-hyprland)` / `[FACT](https://archlinux.org/packages/extra/x86_64/xdg-desktop-portal-hyprland/)` |
| Language/config | Hyprland C++ + **Lua since 0.55** (hyprlang deprecated) `[FACT](https://wiki.hypr.land/configuring/core/binds/)`; Noctalia **native C++/OpenGL ES v5, no Qt/GTK**, TOML config (v4's Quickshell/QML gone — a rewrite) `[FACT](https://github.com/noctalia-dev/noctalia)` / `[FACT](https://noctalia.dev/changelogs/v5.6.0)`; XDPH C++ + hyprtoolkit/Qt6-base `[FACT](https://api.github.com/repos/hyprwm/xdg-desktop-portal-hyprland)` |
| Packages | Arch `extra`: `hyprland 0.57.2-1`, `noctalia 5.6.0-1`, `xdg-desktop-portal-hyprland 1.5.0-1`, `xdg-desktop-portal 1.22.1-2` `[FACT](https://archlinux.org/packages/extra/x86_64/hyprland/)` / `[FACT](https://archlinux.org/packages/extra/x86_64/noctalia/)` / `[FACT](https://archlinux.org/packages/extra/x86_64/xdg-desktop-portal/)` — note: the "1.5.0" in the user's stack is XDPH, not `xdg-desktop-portal` `[FACT](https://archlinux.org/packages/extra/x86_64/xdg-desktop-portal-hyprland/)` |
| Health | Hyprland 40,767★ / 2,204 forks / 53 issues; Noctalia 12,215★ / 1,021 forks / 544 issues+PRs; XDPH 492★ / 104 issues; all pushed 2026‑11‑24 `[FACT](https://api.github.com/repos/hyprwm/Hyprland)` / `[FACT](https://api.github.com/repos/noctalia-dev/noctalia)` / `[FACT](https://api.github.com/repos/hyprwm/xdg-desktop-portal-hyprland)` |
| Cadence | Hyprland 0.57.0→.1→.2 in 12 days; Noctalia 5.4.1→5.5.0→5.6.0 in 22 days `[FACT](https://github.com/hyprwm/Hyprland/releases)` / `[FACT](https://api.github.com/repos/noctalia-dev/noctalia/releases)` |
| Measured data | **no data found** for idle RAM, wakeups/s, battery watts, or frame times on 5700U/Lucienne/Vega 8 for this stack. Indirect: one user measured ~0.4 W *lower* idle draw than niri with `powertop` (1m30s runs, numbers in images, different hardware) `[COMMUNITY](https://github.com/niri-wm/niri/discussions/1522)`. Hardware baseline: 5700U 28 W sustained / 35 W burst, so the 28 W cap ≈ stock PL1 `[FACT](https://www.notebookcheck.net/AMD-Ryzen-7-5700U-Processor-Benchmarks-and-Specs.513577.0.html)`; 5700U laptop idle ~4–7 W, Prime95 ~36 W (Windows, external monitor) `[FACT](https://www.notebookcheck.net/AMD-Ryzen-7-5700U-Processor-Benchmarks-and-Specs.513577.0.html)` |
| Key open/fixed issues | **Fixed:** 0.57.2 "init: stop acquiring realtime scheduling" removes the RT `RLIMIT_RTTIME` SIGKILL-on-resume class `[FACT](https://github.com/hyprwm/Hyprland/releases/tag/v0.57.2)` / `[FACT](https://github.com/hyprwm/Hyprland/discussions/16828)`. **Open:** Noctalia **#5349** `wl_registry` error 71 on resume after output removed while suspended → shell exits holding `ext-session-lock` → "lock client died", TTY/reboot only; reproduced on **Hyprland 0.57.2**, Noctalia 5.4.1, Linux 7.2.15, AMD Phoenix, Arch; workaround `misc:allow_session_lock_restore = true` + `Restart=always` + explicit `XDG_SESSION_ID` `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)`; **#5444** lockscreen clock disappears after lock+suspend/resume `[FACT](https://api.github.com/search/issues?q=repo%3Anoctalia-dev%2Fnoctalia+crash)`; **#5417** crash on Linux 7.3.4 + Mesa 26.3.0 high-res output (different GPU/compositor, kernel-version adjacency to 7.3.5) `[FACT](https://github.com/noctalia-dev/noctalia/issues/5417)`. XDPH open: **#414, #437, #442, #434, #445, #403, #340, #433** (picker coredump; picker wedges whole portal when locked/DPMS-off; SIGSEGV; DMA-BUF spin ~36% CPU; startup segfault) `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/414)`. **Closed-not-planned:** Hyprland **#4399** `loginctl --terminate-session` → exit 1 → SDDM "Process crashed" `[FACT](https://github.com/hyprwm/Hyprland/issues/4399)` |
| Shell / deps | Noctalia ships bar, widgets, taskbar, workspaces, tray, media, network, battery, brightness, weather, clipboard, dock, launcher, control center, notifications, wallpaper, OSD, lock screen, session panel, desktop widgets; TOML + hot reload + GUI overrides + IPC `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/)`. **No Secret Service provider shipped** `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/secret-service/)`; clipboard/notification/calendar caches are encrypted via Secret Service or 64-hex `key_file` `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/shell/)` |
| Portal / XWayland / keyring | XDPH 1.5.0 **replaced** the external picker with an in-process hyprtoolkit picker; the `hyprwm/hyprland-share-picker` repo returns 404 and wiki docs still lag `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/pull/432)` / `[FACT](https://api.github.com/repos/hyprwm/hyprland-share-picker)`. XDPH does **not** implement a file picker — keep `xdg-desktop-portal-gtk` `[FACT](https://wiki.archlinux.org/title/Hyprland)`. XWayland fractional scaling unsupported; answer is `xwayland.force_zero_scaling = true` + toolkit env, HiDPI patches unsupported `[FACT](https://wiki.hypr.land/Configuring/Advanced-and-Cool/XWayland)`. Keyring must be supplied externally (GNOME Keyring/KWallet/KeePassXC) `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/secret-service/)` |
| Other | Polkit agent built into Noctalia — **disable if another agent handles prompting** (KDE leftovers) `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/shell/)`. Lua callbacks run on the compositor event loop and **must not block** (no `io.popen`, network, `wl-paste`, sleeps) — relevant to ~115 binds + IPC bridge `[FACT](https://wiki.hypr.land/configuring/core/binds/)`. No AppArmor by default (needs `apparmor.service` + `lsm=...,apparmor,...`) `[FACT](https://wiki.archlinux.org/title/AppArmor)`. AUR PKGBUILDs are "completely unofficial and have not been thoroughly vetted" (applies to `ryzenadj`) `[FACT](https://wiki.archlinux.org/title/Arch_User_Repository)`. WebCord `#582` Electron/PipeWire GL crash on Arch/Hyprland `[COMMUNITY](https://github.com/SpacingBat3/WebCord/issues/582)`; Nautilus GTK4 SIGSEGV traced to missing upstream GTK fix `[FACT](https://gitlab.gnome.org/GNOME/gtk/-/work_items/8191)` |

### 2.2 Niri + Noctalia

| Field | Fact |
|---|---|
| Niri identity | **v26.04, 2026-04-25**, Rust/GLSL, GPL-3.0, ~29.2k★, 412 open issues, pushed 2026‑11‑24; moved into `niri-wm` org Feb 2026 with a dedicated triager; **no fixed release cycle**, ~7 months since release `[FACT](https://github.com/niri-wm/niri/)` / `[FACT](https://github.com/niri-wm/niri/discussions/3634)` |
| Packages | Arch `extra` `niri 26.04-1`; AUR `niri-git` `[FACT](https://archlinux.org/packages/extra/x86_64/niri/)`. Noctalia supports a Niri backend `[FACT](https://docs.noctalia.dev/noctalia/getting-started/installation/)` |
| Measured data | **no data found** on 5700U/Vega 8. Indirect: Eee PC 900 claim `[COMMUNITY](https://github.com/niri-wm/niri/)`; ~0.4 W above Hyprland at idle, 0.1–0.3% more CPU at idle, 10–13% of one core moving cursor @120 Hz on Ryzen 7 7840HS, CPU spikes reportedly grow over a session `[COMMUNITY](https://github.com/niri-wm/niri/discussions/1522)`. No standardized benchmark. |
| Issues | 29 issues match `suspend lid`: **#4781** rare resume panic (closed 2026‑11‑12), **#4649** double suspend, **#4418** frame-callback stall after resume, **#3783** lid-open not detected, **#3491** lid-close immediate wake, **#3215** touchpad after resume, **#2927** display not off on lid close, **#4267** dock suspend after logout, **#4261–4263** `xwayland-satellite` exit 101 on lid-close suspend with HDMI off; mostly closed, several `not niri:hardware` `[FACT](https://github.com/niri-wm/niri/issues?q=is%3Aissue+suspend+lid)`. Arch **#3798** portal-gnome screencast closed — premise wrong; niri intentionally ships `niri-portals.conf` routing to the GNOME portal `[FACT](https://github.com/niri-wm/niri/issues/3798)`. Open **#4753** `org.freedesktop.ScreenSaver` only Inhibit/UnInhibit, breaking lock detection `[FACT](https://github.com/niri-wm/niri/issues?q=is%3Aissue+screen+sharing+portal)`. Noctalia open lock issues **#5349/#5444** still apply `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)` |
| Shell / deps | Noctalia v5 native C++/OpenGL ES, no Qt/GTK, TOML, full shell feature set (same as §2.1) `[FACT](https://github.com/noctalia-dev/noctalia)` |
| Portal / XWayland / keyring | Requires session (`niri-session`/SDDM), `xdg-desktop-portal-gtk` + `-gnome`, `oo7`/`gnome-keyring`, `nautilus` for file chooser with GNOME portal ≥47; global `GDK_BACKEND` breaks screencast; `block-out-from` can blacklist password managers from casts `[FACT](https://niri-wm.github.io/niri/Important-Software.html)`. Electron **#4655**: GNOME portal missing `AvailableSourceTypes`/`AvailableCursorModes` (only "Entire Screen"), unlimited framerate → shmem 0.4 GiB@10 s → 13 GiB@60 s freeze; maintainer closed as LLM-authored/Electron should cap fps, **no upstream fix confirmed** `[COMMUNITY](https://github.com/niri-wm/niri/issues/4655)`; Teams/Vesktop/Zoom/Feishu reports `[COMMUNITY](https://github.com/niri-wm/niri/issues/4051)`. XWayland via `xwayland-satellite` ≥0.7 since 25.08, auto sockets/`$DISPLAY`/restart; absolute-position apps need a nested compositor `[FACT](https://github.com/niri-wm/niri/wiki/Xwayland)`. Keyring: `oo7`/`gnome-keyring` for Niri's portal path; Noctalia still ships no Secret Service provider `[FACT](https://niri-wm.github.io/niri/Important-Software.html)` / `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/secret-service/)` |
| Security | `ext-session-lock`, binds disabled while locked except `allow-when-locked=true`; niri docs warn any Wayland/IPC client can record, inject input, read clipboard, **kill the lock screen and unlock**; no built-in locker — Noctalia supplies it `[FACT](https://niri-wm.github.io/niri/Security-Model.html)` |

### 2.3 Niri + DMS

| Field | Fact |
|---|---|
| Identity | "DankMaterialShell" renamed: v2.0 (2026‑10‑20) → **Dux Shell**, v2.1 (2026‑11‑04) → **Dux Modular Shell (DMS)**; repos moved `AvengeMedia/DankMaterialShell` → `duxlabs-dev/dux-shell`; package/binaries/units stayed `dms`/`dux-shell` `[FACT](https://duxlabs.dev/blog/v2-1-release)` |
| DMS version | **v2.1.2 "Stormborn", 2026‑11‑08**, MIT, Quickshell (QML) UI + Go backend, ~9.2k★, 429 open issues, 4,600+ commits, 250+ contributors, 330+ plugins; docs already show "2.2 Next" `[FACT](https://github.com/duxlabs-dev/dux-shell)` / `[FACT](https://duxlabs.dev/blog/v2-1-release)` |
| Packages | Arch `extra` `dux-shell 2.1.2-1` (24.3 MB package / 83 MB installed, signed); only hard dep `quickshell`; optional cava, matugen, dsearch, dcal, networkmanager, power-profiles-daemon, accountsservice `[FACT](https://archlinux.org/packages/extra/x86_64/dux-shell/)` / `[FACT](https://duxlabs.dev/docs/dms/installation)` |
| Measured data | **no data found** on 5700U/Vega 8. Vendor-only: DMS 1.6 on Ryzen AI 9 HX 370 + 2×1440p, IPC 49.8→9.6 ms, ~76 MB less idle memory (−19%) `[COMMUNITY](https://duxlabs.dev/blog/v1-6-release)`. Counter: **#631** constant CPU with niri (media widget/cava, user reported 20–30% CPU with media player, `DMS_DISABLE_CAVA=1` workaround) `[COMMUNITY](https://github.com/duxlabs-dev/dux-shell/issues/631)`; **#4249** sysmon open costs ~1.0–1.2 core-seconds `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/4249)`; Reddit "heavy resource usage niri+DMS" (one commenter reported DMS 0.2 CPU/52 MB) `[COMMUNITY](https://www.reddit.com/r/niri/comments/1s0n28x/)` |
| Issues | **#4259 open** — lock screen leaks ~100 MiB shmem per locked monitor reconnect → ~14 GiB → OOM kills `qs` then niri (DMS 2.1.2 + niri 26.04; maintainer points to niri #3295, suggests `niri-git`, workaround `acPostLockMonitorTimeout: 0`) `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/4259)`; **#3438** niri resume SIGSEGV via dangling-screen path while locked; **#3542** UI stutter/flicker after long suspend; **#3057** crash on resume; **#4103** Hyprland lock crash-loop on monitor power-off; **#3669** IME lock crash `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/3438)` |
| Setup / shell / deps | `systemctl --user add-wants niri.service dms`; add `include optional=true "dms/{colors,layout,alttab,binds-next,binds}.kdl"` to `config.kdl`; DMS rewrites `binds-next.kdl` (version-gated via `niri validate`) `[FACT](https://duxlabs.dev/docs/dms/compositors)`. Features: launcher, tray, grouped notifications, NetworkManager/iwd/networkd + **VPN via NetworkManager**, Bluetooth, PipeWire audio, idle/power, brightness, lock screen, system monitor, gamma/night mode, wallpapers, clipboard, MPRIS, browser picker, themes, multi-monitor, plugins `[FACT](https://duxlabs.dev/docs/dms/overview)` |
| Portal / XWayland / keyring | GNOME portal path (see §2.2) including Electron shmem issues `[FACT](https://github.com/niri-wm/niri/issues/4655)`. Lock auth: DMS-managed sanitized password-only PAM service or system PAM, fingerprint/U2F OR/AND; docs warn to keep a terminal open when testing PAM `[FACT](https://duxlabs.dev/docs/dms/lock-screen-authentication)`. Supply chain: `curl -fsSL https://install.duxlabs.dev | sh` adds repos and writes config (backs up first); safer is signed `pacman -S dux-shell`; tarballs publish `.sha256`; repo migration in 2.1 means audit configured repos `[FACT](https://duxlabs.dev/docs/duxinstall)` / `[FACT](https://duxlabs.dev/docs/dms/cli-migrate)`. Proton VPN is NetworkManager-only; Proton GTK client needs `libayatana-appindicator` and Arch is not officially supported — prefer WireGuard/NM import `[FACT](https://github.com/ProtonVPN/proton-vpn-gtk-app/issues/107)` |

### 2.4 DMS on Hyprland

| Field | Fact |
|---|---|
| Identity | DMS v2.1.2 (same as §2.3), MIT, Quickshell + Go `[FACT](https://github.com/duxlabs-dev/dux-shell)` |
| Setup | `dms setup` writes fresh `hyprland.lua` + `dms/*.lua` fragments; requires Hyprland ≥0.55; **0.57 reads only Lua**; `hyprland.conf` is **not converted**; start via `hyprland-session.target` `[FACT](https://duxlabs.dev/docs/dms/compositors)` |
| Customization cost | **High for a heavily customized config**: no conversion — re-add binds/rules/displays into `binds-user.lua` or Settings; DMS-managed fragments can overwrite customized binds/windowrules; on 0.55/0.56 relevant Settings pages stay read-only until Lua exists `[FACT](https://duxlabs.dev/docs/dms/compositors)`. **Noctalia and DMS must not both run** `[FACT](https://duxlabs.dev/docs/dms/compositors)` |
| Measured data | **no data found** on 5700U/Vega 8. DMS vendor/counter evidence as §2.3 `[COMMUNITY](https://duxlabs.dev/blog/v1-6-release)` / `[COMMUNITY](https://github.com/duxlabs-dev/dux-shell/issues/631)` |
| Issues | Hyprland lock crash-loop on monitor power-off **#4103**, IME lock crash **#3669**, long-suspend stutter **#3542** `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/4103)`; plus Hyprland issues in §2.1 `[FACT](https://github.com/hyprwm/Hyprland/issues/4399)` |
| Portal / XWayland | `xdg-desktop-portal-hyprland`; in niri **#3415** Feishu Xwayland-Electron SHM cast actually worked only on the Hyprland portal `[FACT](https://github.com/niri-wm/niri/issues/3415)`. Native XWayland is better for legacy/Electron tray apps; Proton GTK tray still needs `libayatana-appindicator` `[FACT](https://github.com/niri-wm/niri/wiki/Xwayland)` / `[FACT](https://github.com/ProtonVPN/proton-vpn-gtk-app/issues/107)`. DMS brightness/power/VPN/backlight integration; `ryzenadj` remains external `[FACT](https://duxlabs.dev/docs/dms/vpn)` |

### 2.5 Caelestia

| Field | Fact |
|---|---|
| Version/license/language | **v2.5.0, 2026‑09‑18**, GPL-3.0, QML/Quickshell; README requires `quickshell-git` (not tagged v0.3.2) `[FACT](https://github.com/caelestia-dots/shell)` |
| Compositors / package | **Hyprland only** (hyprctl per-monitor, Hyprland global shortcuts); AUR `caelestia-shell 2.5.0-1` + `-git`; ~20 runtime deps incl. qt6-*, ddcutil, lm_sensors, aubio, pipewire, qalculate, swappy, fish `[FACT](https://aur.archlinux.org/packages/caelestia-shell)` |
| Health | 13,514★ / 324 open issues / pushed 2026‑11‑23 `[FACT](https://github.com/caelestia-dots/shell)` |
| Measured data | **no data found** on 5700U/Vega 8 |
| Issues | **#2286** lock + DPMS-off crash; **#2319** wake stuck on lock icon; repeated `[CRASH]` in **#2319, #2314, #2339, #2019, #2303** `[FACT](https://github.com/caelestia-dots/shell/issues/2286)`. Relies on the Hyprland portal for screen sharing; no compositor-specific data `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/433)` |
| Shell / deps | Dashboard, launcher, lock (fingerprint + face), notifications, OSD, VPN; **no polkit agent or keyring provider in dependencies** `[FACT](https://github.com/caelestia-dots/shell)`; `caelestia shell` IPC + Hyprland shortcuts `[FACT](https://github.com/caelestia-dots/shell)` |
| Config / security / HW | JSON config, "don't paste full config", git pull upgrades `[FACT](https://github.com/caelestia-dots/shell)`; AUR + `quickshell-git` HEAD is a rolling-Arch fragility `[FACT](https://aur.archlinux.org/packages/caelestia-shell)`; Hyprland-only per-monitor IPC `[FACT](https://github.com/caelestia-dots/shell)` |

### 2.6 Illogical Impulse

| Field | Fact |
|---|---|
| Version/license/language | **2026.05.11 "Pre‑Hyprland Luaification"**, GPL-3.0, QML/AGS + Quickshell `[FACT](https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11)` |
| Compositors / package | **Hyprland only**; idempotent install script; **no AUR package found** in RPC search; docs `[FACT](https://ii.clsty.link/en/ii-qs/01setup)` |
| Health | 16,714★ / 735 open issues / pushed 2026‑11‑15 `[FACT](https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11)` |
| Measured data | **no data found** on 5700U/Vega 8 |
| Issues | Shell freeze after lock **#3647**, random Quickshell/GIF crash **#1654/#3748**, sleep/freeze bugs **#1197/#3647/#3748** `[FACT](https://github.com/end-4/dots-hyprland/issues/3647)`; pending "Hyprland Luaification" + Hyprland ≥0.55 requirement breaks the stack on update `[FACT](https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11)` |
| Shell / deps | 26 MB dotfiles; launcher, AI chat, translator, sidebar, screenshot, clipboard, workspace groups; credentials in keyring `[FACT](https://ii.clsty.link/en/ii-qs/02usage)` |
| Security / HW / migration | Script install (not a signed package) `[FACT](https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11)`; workspace groups are dispatcher hacks `[FACT](https://ii.clsty.link/en/ii-qs/02usage)`; **wholesale dotfile replacement** required `[FACT](https://ii.clsty.link/en/ii-qs/01setup)` |

### 2.7 COSMIC

| Field | Fact |
|---|---|
| Version/license/language | **Epoch 1.11.0, 2026‑10‑20**, GPL-3.0-only session, Rust / `iced` / Smithay; Arch `cosmic-session 1:1.11.0-1` built 10‑31 `[FACT](https://github.com/pop-os/cosmic-epoch/releases/tag/epoch-1.11.0)` / `[FACT](https://archlinux.org/packages/extra/x86_64/cosmic-session/)` |
| Health / footprint | System76-funded, very fast releases, Epoch 2/3 roadmap, **single-vendor dependency** `[FACT](https://blog.system76.com/blog/post/cosmic-de-first-seven-months)` / `[COMMUNITY](https://linuxiac.com/system76-unveils-cosmic-desktop-epoch-2-and-3-roadmap/)`; `cosmic` group 28 pkgs, session ~5.4 MB installed, ~0.9 GB idle in nested RDP test `[FACT](https://archlinux.org/groups/x86_64/cosmic/)` / `[FACT](https://waydesk.dev/docs/desktops/)` |
| Measured data | **no data found** on 5700U/Vega 8 and **no controlled COSMIC benchmark found**. Indirect: ~0.9 GB idle nested session `[FACT](https://waydesk.dev/docs/desktops/)`; <900 MB idle claim + fast Smithay compositor with explicit sync `[COMMUNITY](https://botmonster.com/self-hosting/cosmic-desktop-1-0-daily-driving-system76-rust-de/)` |
| Issues | **Fixed:** screencast portal panic/freeze race in 1.10.0 (dup frame, `create_frame` before callback) fixed via cosmic-protocols PR #92 / portal PR #408, released in 1.11.0 `[FACT](https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/384)`. **Open:** unconditional lock on `PrepareForSleep(true)` with no disable setting `[FACT](https://github.com/pop-os/cosmic-epoch/issues/2140)`; new X11-compat "wrong scale" reports 2026‑07 after .75/1.75 fix in 2026‑03 `[FACT](https://github.com/pop-os/cosmic-comp/pull/2182)` |
| Shell / workflow | Panels, applets, launcher, app library, workspaces, stacking, small applet ecosystem `[FACT](https://wiki.archlinux.org/title/COSMIC)`; **native BSP tiling** with `Super+Y` per-workspace toggle, `Super+Arrow` focus/swap, `Super+Ctrl+Arrow` resize, floating peers, dynamic/pinned workspaces `[COMMUNITY](https://botmonster.com/self-hosting/cosmic-desktop-1-0-daily-driving-system76-rust-de/)` / `[FACT](https://xda-developers.com/finally-switched-linux-desktops-cosmic-the-one-to-blame/)`; Podman Desktop is Flatpak/DE-agnostic `[FACT](https://archlinux.org/groups/x86_64/cosmic/)` |
| Portal / XWayland / keyring | `xdg-desktop-portal-cosmic` (iced): File chooser, Screen cast, Screenshot, Settings, Access — **no RemoteDesktop, no GlobalShortcuts, no Notifications, no Secret** `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`; Zoom/Discord checklist mostly works, remote-control doesn't `[FACT](https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/266)`; 1.11.0 fixes the 1.10 race `[FACT](https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/384)`. `xorg-xwayland` is a hard dep `[FACT](https://archlinux.org/packages/extra/x86_64/cosmic-session/)`. cosmic-greeter lock mandatory on suspend, no Secret portal `[FACT](https://github.com/pop-os/cosmic-epoch/issues/2140)` |

### 2.8 KDE Plasma 6

| Field | Fact |
|---|---|
| Version/license/language | **6.8.3 bugfix, 2026‑11‑10** (6.8.0 on 10‑14, KDE's 30th anniversary); Arch `plasma-desktop 6.8.3-1` (11‑15); LGPL-2.0-or-later (plasma-desktop), C++/QML/Qt6/JS/Python `[FACT](https://kde.org/announcements/plasma/6/6.8.0/)` / `[FACT](https://archlinux.org/packages/extra/x86_64/plasma-desktop/)` |
| Health / footprint | 30 years, Frameworks 6.32.0 (11‑13), monthly bugfix cadence `[FACT](https://kde.org/announcements/)`; `plasma` group 71 pkgs, `kde-applications` 386 optional `[FACT](https://archlinux.org/groups/)`; Kubuntu test: 5,462 MB / 1,640 pkgs, 1,209 MiB idle `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)` |
| Measured data | **no data found** on 5700U/Vega 8. Indirect: 1,209 MiB idle, plasmashell 291 MiB, kwin 108 MiB, kded6 58 MiB `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`; 0.75 GB idle in RDP test `[FACT](https://waydesk.dev/docs/desktops/)`; 12.7 s kernel→panel `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`; GNOME/Plasma most efficient in one 2026 comparison (~12%/h Firefox loop) `[COMMUNITY](https://dasroot.net/posts/2026/04/gnome-vs-kde-plasma-vs-xfce-desktop-environment-comparison-2026/)` |
| Issues | **Open:** portal backend service can die silently → ScreenCast interface absent, Discord "does nothing" until `systemctl --user start plasma-xdg-desktop-portal-kde.service` `[COMMUNITY](https://oxal.org/blog/discord-screen-share-broken-kde-wayland/)` / `[COMMUNITY](https://universal-blue.discourse.group/t/screen-sharing-silently-broken-on-kde-wayland-root-cause-found-upstream-bug-filed-workaround-documented/11901)`; lid-close sleep no-op when hybrid/standby-then-hibernate selected but hibernation unavailable — **fixed in master 2026‑11‑22, not yet in 6.8.3** `[FACT](https://mail-archive.com/kde-bugs-dist@kde.org/msg1235441.html)`; Qt clamps scale ≥1.0 → blurry Kate/Konsole at 85%, VS Code mouse-mapping (KDE bug 477676 resolved downstream) `[FACT](https://bugs.kde.org/show_bug.cgi?id=477676)` / `[COMMUNITY](https://www.reddit.com/r/kde/comments/1xg4nr8/)` |
| Shell / workflow | KRunner, widgets, activities, per-CPU affinity in System Monitor, built-in dwell clicker in 6.8 `[FACT](https://kde.org/announcements/plasma/6/6.8.0/)`; **no native tiling** — HyprKwin KWin script adds dwindle/master/monocle/scrolling/stage, scratchpads, per-monitor virtual desktops, groups `[COMMUNITY](https://bugs.kde.org/show_bug.cgi?id=477676)` |
| Portal / XWayland / keyring | `xdg-desktop-portal-kde` (Qt6) supports the widest set incl. RemoteDesktop, ScreenCast, GlobalShortcuts, Input capture, Background `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`; PipeWire works when backend alive `[COMMUNITY](https://oxal.org/blog/discord-screen-share-broken-kde-wayland/)`; Electron ≥38.2 defaults to Wayland `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)`. KWallet secret portal, mature lock screen `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)` |

### 2.9 GNOME 51

| Field | Fact |
|---|---|
| Version/license/language | **51.1 on Arch** (`gnome-shell 1:51.1-1`, 10‑14); 51.0 "A Coruña" 2026‑09‑16; 51.2 tarballs due 11‑21; 50.x old-stable; GPL-3.0-or-later shell, C/Rust/JS/GTK4 `[FACT](https://release.gnome.org/51/)` / `[FACT](https://archlinux.org/packages/extra/x86_64/gnome-shell/)` / `[FACT](https://release.gnome.org/calendar/)` |
| Health / footprint | Six-month cadence, Foundation backing, GUADEC 2026 `[FACT](https://release.gnome.org/calendar/)`; `gnome` group 59 pkgs `[FACT](https://archlinux.org/groups/)`; Ubuntu test: 894 MiB idle, 533 MiB session, gnome-shell 268 MiB `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)` |
| Measured data | **no data found** on 5700U/Vega 8. Indirect: 3.1 ms/frame, 99.6%/99.9% frame pacing, compositor 0.12% core, 332 MiB PSS, whole-system idle battery 4.79 W (vs labwc 4.76 W), 11.2 s boot; single run each, different cgroup boundaries — author says not statistically conclusive `[COMMUNITY](https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/)` |
| Issues | Extensions live inside gnome-shell and cannot restart on Wayland without logout `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`; logind weak inhibitors on lid close `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)`; lock-on-suspend black-screen bug reported on Intel i915 only — **no data found** for Vega `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)`; no DE-wide crash signal found |
| Shell / workflow | Overview, dynamic workspaces, file previewer in 51, deliberately minimal `[FACT](https://release.gnome.org/51/)`; **no native tiling** — PaperWM v51.0.0 supports GNOME 51 but has open input/scrolling bugs `[COMMUNITY](https://github.com/GNOME/gnome-session/blob/main/NEWS)`; minimal shortcut customization without extensions `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)` |
| Portal / XWayland / keyring | `xdg-desktop-portal-gnome`: Access, ScreenCast, Screenshot, RemoteDesktop, GlobalShortcuts, Notifications, Print, Wallpaper, File chooser `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`; GNOME 51 reduced screen-recording copy work `[FACT](https://release.gnome.org/51/)`; gnome-keyring secret provider, mature lock `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`. Electron ≥38.2 defaults Wayland, but XWayland fractional blurry text is long-standing; native Wayland can lose tray icons `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)` |

### 2.10 Sway + Noctalia (personally rejected by user — listed for completeness)

| Field | Fact |
|---|---|
| Version/license/language | **Sway 1.12, 2026‑05‑25**, MIT, C; i3-style text config, `swaymsg` IPC; 17,557★ / 1,436 open issues / active `[FACT](https://github.com/swaywm/sway)` |
| Package / shell | Arch `extra`; Noctalia supports a Sway backend `[FACT](https://docs.noctalia.dev/noctalia/getting-started/installation/)`; no shell shipped by Sway itself — assemble waybar/swaylock/mako/fuzzel `[FACT](https://github.com/swaywm/sway)` |
| Measured data | **no data found** on 5700U/Vega 8. Indirect: **97 MB idle** on AMD 6800H (2024, @10 s), sway+SDDM 120 MB `[FACT](http://everybytecounts.org/)`; Wayland session ≈3 W lower than X.Org on Ryzen 7 PRO 5850U (not compositor-vs-compositor) `[FACT](https://www.phoronix.com/news/KDE-Plasma-Wayland-Power)` |
| Issues | Lid/suspend corruption **#7025, #7228, #6388, #7090**; amdgpu crash issues **#8253, #8458, #7365, #9134, #4385**; huge issue backlog `[FACT](https://github.com/swaywm/sway/issues/7025)` |
| Portal / XWayland | `xdg-desktop-portal-wlr` with choosers slurp/wofi/fuzzel `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`; no built-in per-window picker, WebRTC screencast stall **#398** `[FACT](https://github.com/emersion/xdg-desktop-portal-wlr/issues/398)`; solid XWayland; Electron portal-dialog issues VSCode **#317955/#318759** `[COMMUNITY](https://github.com/microsoft/vscode/issues/317955)` |

### 2.11 labwc + Noctalia

| Field | Fact |
|---|---|
| Version/license/language | **labwc 0.20.3, 2026‑10‑30**, GPL-2.0, C; Openbox-style XML; 2,930★ / 291 open issues / pushed 2026‑11‑23; **stacking, not tiling**; "conservative with new features since 2026" `[FACT](https://github.com/labwc/labwc)` |
| Measured data | **no data found** on 5700U/Vega 8. Indirect: **96 MB idle** on AMD 6800H (2024), lowest of the WMs tested `[FACT](http://everybytecounts.org/)`; labwc+Noctalia 145 MiB session, 56 MiB compositor, 0.31% core, 3.9 ms/frame, 4.76 W idle — single run, different cgroup boundaries, author says not conclusive `[COMMUNITY](https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/)` |
| Issues | Resume glitches mostly **closed**: **#2914, #3778, #3689**; open **#3155, #2133** `[FACT](https://github.com/labwc/labwc/issues/3155)`; mature/conservative feature policy `[FACT](https://github.com/labwc/labwc)` |
| Shell / deps | No native shell ("relies on clients for panels"), no tiling, no compositor IPC; Noctalia has a labwc backend `[FACT](https://github.com/labwc/labwc)` / `[FACT](https://docs.noctalia.dev/noctalia/getting-started/installation/)` |
| Portal / XWayland / security | `xdg-desktop-portal-wlr`, single-window sharing limit **#3155** `[FACT](https://github.com/labwc/labwc/issues/3155)`; X11 app window creation issue **#2133** `[FACT](https://github.com/labwc/labwc/issues/2133)`; security work in-tree (PoC: selectively enable privileged interfaces) `[FACT](https://github.com/labwc/labwc)` |

---

## 3. Cross-cutting hardware facts (the machine, independent of DE choice)

| # | Claim | Label & source |
|---|---|---|
| H1 | 5700U = Zen 2 Lucienne, 8c/16t, Vega 8, 28 W sustained / 35 W short burst; a 28 W `ryzenadj` cap ≈ stock PL1, so it clips peaks rather than sustained draw | `[FACT](https://www.notebookcheck.net/AMD-Ryzen-7-5700U-Processor-Benchmarks-and-Specs.513577.0.html)` |
| H2 | 5700U laptop idle ~4–7 W, Prime95 ~36 W (Windows, external monitor) — not Linux/compositor-attributable | `[FACT](https://www.notebookcheck.net/AMD-Ryzen-7-5700U-Processor-Benchmarks-and-Specs.513577.0.html)` |
| H3 | 83 °C Tctl is within spec; **no data found** for the exact Lucienne throttle/PROCHOT threshold. One report shows early PROCHOT‑EXT throttling below 60 °C from power-plan/firmware behavior — EC/firmware can override expectations | `[COMMUNITY](https://www.tomshardware.com/)` — source key `[S43b]` URL was truncated in the saved output (see §9); threshold **no data found** |
| H4 | `ryzenadj` STT rewrites STAPM with FAST or the skin-temp limit; `--tctl-temp` not enforced quickly enough; wiki recommends 5–10 °C below PROCHOT. A 28 W cap + skin-temp limit can cut power regardless of Tctl | `[FACT](https://github.com/FlyGoat/RyzenAdj/wiki/Supported-Models)` — source key `[S40]` URL truncated; Lucienne is in the supported-models table `[FACT](https://aur.archlinux.org/rpc/?v=5&type=info&arg=ryzenadj)` |
| H5 | `ryzenadj` needs root; AUR PKGBUILDs are unofficial/unvetted; supply-chain risk applies | `[FACT](https://wiki.archlinux.org/title/Arch_User_Repository)` |
| H6 | AMD laptops are typically **s2idle-only**; kernel docs give `amd_s2idle.py` diagnostics, `last_hw_sleep`, and note firmware/EC quirks | `[FACT](https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate)` |
| H7 | A 5700U `amd-s2idle` report (Lenovo, Mint 22.3, kernel 6.17, 2026‑06‑08) says "timer based wakeup doesn't work properly for your ASIC/firmware" and only 2 hardware-sleep cycles — a firmware-level failure class **no DE can fix**; leading suspect for 35 Wh suspend drain | `[COMMUNITY](https://github.com/superm1/amd-debug-tools)` — source key `[S41]` URL truncated in saved output (see §9) |
| H8 | `linux-zen 7.3.5.zen1-1` built 2026‑11‑17 | `[FACT](https://archlinux.org/packages/extra/x86_64/linux-zen/)` |
| H9 | CVE-2026-63880 (amdgpu GEM_OP lock leak, reproduced on 7.0.0‑10 with 5700U/Vega Lucienne) fixed upstream in 7.1‑rc6 / stable 7.0.12 → **7.3.5 not affected** | `[FACT](https://www.cve.org/CVERecord?id=CVE-2026-63880)` |
| H10 | Kernel bug **221351**: amdgpu probe `-EINVAL`/panic on an HP Ryzen 7 5000 + Lucienne laptop since ~2026‑04‑05, `nomodeset` workaround, Windows also affected (firmware/UEFI angle). Bugzilla behind Anubis → **status on 7.3.5 unverified** | `[FACT](https://bugs.launchpad.net/ubuntu/+source/linux-hwe-7.0/+bug/2162622)` is a related Lucienne kernel bug; bug 221351 itself **no data found** |
| H11 | HP Pavilion lid state can be correct in `/proc/acpi/button/lid/LID0/state` while there is **no evtest event and logind `LidClosed` stays "open"** — check this before blaming any DE | `[FACT](https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate)` — source key `[S43]` URL truncated (see §9) |
| H12 | ELAN touchpad freezing after long s2idle following a firmware update is documented on a Dell XPS (2026‑10‑04) — a firmware/I²C‑RPM risk class, **not** evidence for this exact machine | `[COMMUNITY](https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate)` — source key `[S44]` URL truncated (see §9) |
| H13 | RTL8822CE `rtw88` firmware-recovery bugs still being patched in `rtw-next` on 2026‑11‑17; whether in mainline 7.3.5 **unverified**. Bluetooth coexistence **no data found** | `[FACT](https://github.com/lwfinger/rtw88/issues)` — source key `[S45]` URL truncated (see §9) |
| H14 | `xdg-desktop-portal-hyprland` 1.5.0 replaces the crashing external picker with an in-process hyprtoolkit picker and fixes buffer-exhaustion freezes, bad transforms, DMA-BUF planes, workspace sharing, shutdown segfault **#443**; older 1.4.1 coredumped (**#414**); Hyprland had screenshare crashes (**#15089**) | `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/pull/432)` / `[FACT](https://github.com/hyprwm/Hyprland/discussions/15089)` |
| H15 | No single root cause found for the ~10% unclean shutdowns/coredumps; the 10% figure itself **unverified**. Evidenced classes: Wayland protocol faults (Nautilus crash on Properties close under labwc 0.9.3 but not mutter/hyprland/sway/niri), portal/PipeWire teardown races, unclean session teardown, logind suspend loops when sleep targets are masked | `[FACT](https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/384)` / `[FACT](https://github.com/hyprwm/Hyprland/discussions/15089)` — source keys `[S47]`–`[S48b]` URLs truncated (see §9) |
| H16 | Portal choosers: `xdg-desktop-portal-wlr` uses slurp/wofi/fuzzel; Hyprland's portal has **no** file picker (keep `xdg-desktop-portal-gtk`); GNOME and KDE portals implement a Secret service, COSMIC and XDPH do not | `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)` / `[FACT](https://wiki.archlinux.org/title/Hyprland)` |
| H17 | Wayland session ≈3 W lower than X.Org on Ryzen 7 PRO 5850U (same Cezanne generation) — not compositor-vs-compositor | `[FACT](https://www.phoronix.com/news/KDE-Plasma-Wayland-Power)` |
| H18 | No AppArmor by default: requires `apparmor.service` **and** an `lsm=...,apparmor,...` boot parameter; no LUKS found — both are absence-based **inferences**, not source-verified findings about the machine | `[FACT](https://wiki.archlinux.org/title/AppArmor)`; LUKS absence `[INFERENCE](https://wiki.archlinux.org/title/AppArmor)` |

**Shared baseline `[INFERENCE]`:** H1–H7 and H9–H13 apply to every candidate. They are why no compositor choice can promise a measurable battery win here, and why §4 category B scores only compositor/shell-specific suspend/lock behavior.

---

## 4. Fair scorecard

### 4.1 Category definitions and weights `[INFERENCE]`

Weights sum to 100; weighted total = Σ(score × weight) / 100, on the same 1–10 scale (10 = best; **for L, 10 = cheapest/easiest migration**).

| Cat | Name | Weight | What it measures |
|---|---|---:|---|
| A | Performance | 7 | CPU/RAM/frame-time behavior; local hardware has **no data found** |
| B | Battery / thermals / suspend / lid | 17 | Compositor/shell-specific suspend, lock, lid, idle-power evidence (shared firmware drain excluded) |
| C | Stability / crashes | 14 | Open crash/segfault issues, triage state |
| D | Screen sharing / portals | 12 | Portal interface coverage, picker state, Electron/video-call reports |
| E | XWayland / Electron / HiDPI | 6 | Fractional scaling, legacy X11/tray support |
| F | Dev workflow | 12 | Tiling, keyboard, workspaces, IPC/scriptability |
| G | Shell features | 8 | Bar, launcher, tray, notifications, lock, clipboard, widgets |
| H | Customization / maintenance | 6 | Config portability, breaking changes, upgrade churn |
| I | Project health | 5 | Cadence, stars/issues, triage, backing |
| J | Security / session lock | 4 | Lock implementation, privilege handling, packaging supply chain |
| K | Hardware integration | 5 | Touchpad/hotkeys/scancode/brightness/VPN on this chassis class |
| L | Migration cost from current | 4 | 10 = already there / trivial |

### 4.2 Scores with evidence keys `[INFERENCE]`

All numbers below are judgments re-derived from the cited facts. "no data found" in a cell means the number is an inference from indirect evidence, **not** a local measurement.

| Candidate | A | B | C | D | E | F | G | H | I | J | K | L | **Weighted** |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Hyprland+Noctalia (current) | 7 | 4 | 4 | 3 | 5 | 8 | 8 | 6 | 8 | 5 | 6 | 10 | **5.65** |
| Niri+Noctalia | 8 | 6 | 7 | 6 | 6 | 8 | 8 | 7 | 7 | 5 | 6 | 5 | **6.71** |
| Niri+DMS | 8 | 5 | 6 | 6 | 6 | 8 | 9 | 5 | 8 | 6 | 6 | 5 | **6.45** |
| DMS on Hyprland | 7 | 5 | 6 | 7 | 7 | 7 | 9 | 4 | 8 | 6 | 7 | 3 | **6.35** |
| Caelestia | 6 | 4 | 4 | 5 | 6 | 8 | 8 | 6 | 8 | 5 | 6 | 5 | **5.68** |
| Illogical Impulse | 5 | 3 | 4 | 5 | 6 | 7 | 10 | 4 | 7 | 4 | 6 | 3 | **5.19** |
| COSMIC | 8 | 6 | 6 | 6 | 6 | 9 | 7 | 7 | 8 | 6 | 6 | 6 | **6.74** |
| KDE Plasma 6 | 6 | 6 | 6 | 8 | 6 | 6 | 10 | 9 | 9 | 8 | 8 | 4 | **6.99** |
| GNOME 51 | 8 | 7 | 8 | 9 | 5 | 4 | 7 | 4 | 9 | 8 | 7 | 3 | **6.77** |
| Sway+Noctalia | 9 | 6 | 7 | 6 | 8 | 8 | 8 | 8 | 8 | 9 | 7 | 6 | **7.26** |
| labwc+Noctalia | 10 | 7 | 8 | 7 | 7 | 6 | 8 | 9 | 9 | 9 | 6 | 5 | **7.48** |

**Evidence key per cell `[INFERENCE]`** (each entry names the fact it rests on; "no data found" = no 5700U measurement):

| Candidate | Cell evidence |
|---|---|
| **Hyprland+Noctalia** | **A7**: modern compositor, 28 W ≈ stock PL1 `[FACT](https://www.notebookcheck.net/AMD-Ryzen-7-5700U-Processor-Benchmarks-and-Specs.513577.0.html)`, one weak user report ~0.4 W lower idle than niri `[COMMUNITY](https://github.com/niri-wm/niri/discussions/1522)`, **no data found** on 5700U; blocked-Lua-bind hazard `[FACT](https://wiki.hypr.land/configuring/core/binds/)`. **B4**: open Noctalia resume lock-client death #5349 reproduced on 0.57.2 `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)`, #5444 `[FACT](https://api.github.com/search/issues?q=repo%3Anoctalia-dev%2Fnoctalia+crash)`, XDPH #437 locked-picker wedge `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/437)`, RT SIGKILL fixed in 0.57.2 `[FACT](https://github.com/hyprwm/Hyprland/releases/tag/v0.57.2)`, **no data found** on battery. **C4**: open XDPH crash/wedge cluster `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/414)`, open Noctalia lock issues `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)`, WebCord `[COMMUNITY](https://github.com/SpacingBat3/WebCord/issues/582)`, GTK4 Nautilus `[FACT](https://gitlab.gnome.org/GNOME/gtk/-/work_items/8191)`. **D3**: built-in picker in 1.5.0 `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/pull/432)` but 5+ open screencopy defects `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/414)` and no file picker `[FACT](https://wiki.archlinux.org/title/Hyprland)`. **E5**: XWayland fractional unfixable except `force_zero_scaling` `[FACT](https://wiki.hypr.land/Configuring/Advanced-and-Cool/XWayland)`, WebCord GL crash `[COMMUNITY](https://github.com/SpacingBat3/WebCord/issues/582)`. **F8**: tiling/workspaces/special workspace/IPC/gestures `[FACT](https://wiki.hypr.land/configuring/core/binds/gestures)`, minus Lua non-blocking constraint with ~115 binds `[FACT](https://wiki.hypr.land/configuring/core/binds/)`. **G8**: near-complete shell `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/)`, polkit agent built in `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/shell/)`, no keyring provider `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/secret-service/)`. **H6**: TOML+Lua hot reload + portable dotfiles `[FACT](https://wiki.hypr.land/faq/)`, breaking config changes routine `[FACT](https://noctalia.dev/changelogs/v5.6.0)`, `-git` stack mismatch crashes `[FACT](https://wiki.hypr.land/faq/)`. **I8**: 40.8k/12.2k stars, weekly releases, pushed today `[FACT](https://api.github.com/repos/hyprwm/Hyprland)`, 544 open issues + 0-comment replies `[FACT](https://github.com/noctalia-dev/noctalia/issues/5417)`, XDPH only 492★ `[FACT](https://api.github.com/repos/hyprwm/xdg-desktop-portal-hyprland)`. **J5**: `ext-session-lock` + `pkexec`/`PKEXEC_UID` `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/shell/)`, but lock-client death `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)`, AUR risk `[FACT](https://wiki.archlinux.org/title/Arch_User_Repository)`, no AppArmor `[FACT](https://wiki.archlinux.org/title/AppArmor)`. **K6**: gestures + scancode method + privacy indicators `[FACT](https://wiki.archlinux.org/title/Keyboard_input)`, `0xab` model-specific mapping **no data found**, s2idle unresolved `[FACT](https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate)`. **L10**: already on latest releases `[FACT](https://github.com/hyprwm/Hyprland/releases)` / `[FACT](https://api.github.com/repos/noctalia-dev/noctalia/releases)`; only stale picker/KDE cleanup needed. |
| **Niri+Noctalia** | **A8**: Rust + Eee PC claim `[COMMUNITY](https://github.com/niri-wm/niri/)`, motion CPU above Hyprland `[COMMUNITY](https://github.com/niri-wm/niri/discussions/1522)`, **no data found** on 5700U. **B6**: **no data found**, ~0.4 W idle penalty `[COMMUNITY](https://github.com/niri-wm/niri/discussions/1522)`, lid/suspend cluster mostly closed `[FACT](https://github.com/niri-wm/niri/issues?q=is%3Aissue+suspend+lid)`, Noctalia #5349 still applies `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)`. **C7**: 412 issues, rare resume panic closed, dedicated triager `[FACT](https://github.com/niri-wm/niri/)` / `[FACT](https://github.com/niri-wm/niri/discussions/3634)`, open Noctalia lock issues `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)`. **D6**: GNOME portal broad interface set `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)` + `block-out-from` `[FACT](https://niri-wm.github.io/niri/Important-Software.html)`, Electron shmem/SelectSources issues `[COMMUNITY](https://github.com/niri-wm/niri/issues/4655)`, **no data found** on 5700U. **E6**: satellite works for Steam/Discord but not absolute-position apps, exit-101 lid reports `[FACT](https://github.com/niri-wm/niri/wiki/Xwayland)` / `[FACT](https://github.com/niri-wm/niri/issues?q=is%3Aissue+suspend+lid)`. **F8**: KDL live reload + `niri msg` `[FACT](https://niri-wm.github.io/niri/Getting-Started.html)`. **G8**: same Noctalia shell `[FACT](https://github.com/noctalia-dev/noctalia)`. **H7**: KDL fragments, user keeps custom binds, Noctalia config portable `[FACT](https://niri-wm.github.io/niri/Getting-Started.html)`. **I7**: niri ~7-month cadence but org/triager `[FACT](https://github.com/niri-wm/niri/discussions/3634)`, Noctalia healthy `[FACT](https://api.github.com/repos/noctalia-dev/noctalia)`. **J5**: `ext-session-lock` + `allow-when-locked` but any IPC client can kill locker `[FACT](https://niri-wm.github.io/niri/Security-Model.html)`; Noctalia no keyring `[FACT](https://docs.noctalia.dev/noctalia/v5.6.0/configuration/secret-service/)`. **K6**: no native power profiles, ryzenadj external `[FACT](https://github.com/niri-wm/niri/)`, lid issues `[FACT](https://github.com/niri-wm/niri/issues?q=is%3Aissue+suspend+lid)`. **L5**: new compositor + KDL + portals + XWayland model, can keep Noctalia `[FACT](https://niri-wm.github.io/niri/Getting-Started.html)`. |
| **Niri+DMS** | **A8**: Rust compositor `[FACT](https://github.com/niri-wm/niri/)`, vendor DMS numbers not on 5700U `[COMMUNITY](https://duxlabs.dev/blog/v1-6-release)`, widget CPU spikes `[COMMUNITY](https://github.com/duxlabs-dev/dux-shell/issues/631)`. **B5**: **no data found**, locked-shmem OOM #4259 `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/4259)`, lid issues `[FACT](https://github.com/niri-wm/niri/issues?q=is%3Aissue+suspend+lid)`. **C6**: 429 DMS issues, open resume/lock crashes `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/3438)`, 2.x churn `[FACT](https://duxlabs.dev/blog/v2-1-release)`. **D6**: GNOME portal + block-out + dynamic cast `[FACT](https://niri-wm.github.io/niri/Important-Software.html)`, Electron issues `[COMMUNITY](https://github.com/niri-wm/niri/issues/4655)`. **E6**: satellite gaps `[FACT](https://github.com/niri-wm/niri/wiki/Xwayland)`, Proton GTK tray `[FACT](https://github.com/ProtonVPN/proton-vpn-gtk-app/issues/107)`. **F8**: KDL + DMS binds/doctor `[FACT](https://duxlabs.dev/docs/dms/compositors)`. **G9**: full GNOME/Plasma-like shell `[FACT](https://duxlabs.dev/docs/dms/overview)`. **H5**: DMS rewrites `binds-next.kdl`, managed fragments, repo migration `[FACT](https://duxlabs.dev/docs/dms/compositors)` / `[FACT](https://duxlabs.dev/docs/dms/cli-migrate)`. **I8**: both active, niri slow cadence, DMS 5 releases in ~3 months `[FACT](https://github.com/duxlabs-dev/dux-shell/releases)`. **J6**: `ext-session-lock` but any client can kill locker `[FACT](https://niri-wm.github.io/niri/Security-Model.html)`, DMS writes PAM service/user repos, signed Arch package mitigates `[FACT](https://duxlabs.dev/docs/dms/lock-screen-authentication)` / `[FACT](https://archlinux.org/packages/extra/x86_64/dux-shell/)`. **K6**: no native power profiles, lid issues `[FACT](https://github.com/niri-wm/niri/issues?q=is%3Aissue+suspend+lid)`. **L5**: new compositor + shell + portals `[FACT](https://duxlabs.dev/docs/dms/compositors)`. |
| **DMS on Hyprland** | **A7**: mature Hyprland + DMS QML/Go widget spikes `[COMMUNITY](https://github.com/duxlabs-dev/dux-shell/issues/631)`, **no data found** on 5700U. **B5**: same heat risk + Hyprland lock crash-loop #4103 `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/4103)`, **no data found**. **C6**: 429 DMS issues, multiple open crash/segfault issues, 2.x churn `[FACT](https://github.com/duxlabs-dev/dux-shell/issues/3438)`. **D7**: XDPH handled Xwayland-Electron SHM in #3415 `[FACT](https://github.com/niri-wm/niri/issues/3415)`, still portal-dependent `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/414)`. **E7**: native XWayland `[FACT](https://github.com/niri-wm/niri/wiki/Xwayland)`, Proton GTK tray issue `[FACT](https://github.com/ProtonVPN/proton-vpn-gtk-app/issues/107)`. **F7**: Lua config + `dms doctor`, config rework required `[FACT](https://duxlabs.dev/docs/dms/compositors)`. **G9**: same DMS shell `[FACT](https://duxlabs.dev/docs/dms/overview)`. **H4**: Lua-only, no `hyprland.conf` conversion, frequent breaking upgrades `[FACT](https://duxlabs.dev/docs/dms/compositors)` / `[FACT](https://duxlabs.dev/blog/v2-1-release)`. **I8**: same project health `[FACT](https://github.com/duxlabs-dev/dux-shell/releases)`. **J6**: DMS PAM/repo profile + polkit integration `[FACT](https://duxlabs.dev/docs/dms/lock-screen-authentication)`. **K7**: DMS brightness/power/VPN/backlight `[FACT](https://duxlabs.dev/docs/dms/vpn)`, ryzenadj external, **no data found** on 5700U. **L3**: abandon `hyprland.conf` for Lua, remove Noctalia, no auto-conversion `[FACT](https://duxlabs.dev/docs/dms/compositors)`. |
| **Caelestia** | **A6**: QML + `quickshell-git` HEAD `[FACT](https://github.com/caelestia-dots/shell)`, **no data found**. **B4**: locked + screen-off crash #2286 `[FACT](https://github.com/caelestia-dots/shell/issues/2286)`, **no data found**. **C4**: repeated `[CRASH]` issues `[FACT](https://github.com/caelestia-dots/shell/issues/2286)`, 324 open `[FACT](https://github.com/caelestia-dots/shell)`. **D5**: relies on Hyprland portal `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/433)`, **no data found**. **E6**: Hyprland XWayland, **no data found**. **F8**: `caelestia shell` IPC + Hyprland shortcuts `[FACT](https://github.com/caelestia-dots/shell)`. **G8**: dashboard/launcher/lock (fprint/face)/notifs/OSD/VPN `[FACT](https://github.com/caelestia-dots/shell)`, no polkit/keyring in deps `[FACT](https://aur.archlinux.org/packages/caelestia-shell)`. **H6**: JSON config, git pull upgrades `[FACT](https://github.com/caelestia-dots/shell)`. **I8**: v2.5.0, 13.5k★, 324 issues `[FACT](https://github.com/caelestia-dots/shell)`. **J5**: AUR + `quickshell-git` HEAD `[FACT](https://aur.archlinux.org/packages/caelestia-shell)`. **K6**: Hyprland-only per-monitor IPC `[FACT](https://github.com/caelestia-dots/shell)`, **no data found** on Vega. **L5**: shell swap only if keeping Hyprland `[FACT](https://github.com/caelestia-dots/shell)`. |
| **Illogical Impulse** | **A5**: large AGS/QS stack, **no data found** `[FACT](https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11)`. **B3**: sleep/freeze bugs #1197/#3647/#3748 `[FACT](https://github.com/end-4/dots-hyprland/issues/3647)`, **no data found**. **C4**: random QS/GIF crashes `[FACT](https://github.com/end-4/dots-hyprland/issues/3647)`. **D5**: Hyprland portal issues `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/433)`, **no data found**. **E6**: Hyprland only, **no data found**. **F7**: launcher/AI/sidebar `[FACT](https://ii.clsty.link/en/ii-qs/02usage)`. **G10**: AI chat, translator, screenshot, clipboard, groups `[FACT](https://ii.clsty.link/en/ii-qs/02usage)`. **H4**: 26 MB dots, pending Lua migration `[FACT](https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11)`. **I7**: active but pre-Lua release `[FACT](https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11)`. **J4**: script install, credentials in keyring `[FACT](https://ii.clsty.link/en/ii-qs/02usage)`. **K6**: workspace groups are dispatcher hacks `[FACT](https://ii.clsty.link/en/ii-qs/02usage)`. **L3**: wholesale dotfile replacement `[FACT](https://ii.clsty.link/en/ii-qs/01setup)`. |
| **COSMIC** | **A8**: ~0.9 GB idle nested `[FACT](https://waydesk.dev/docs/desktops/)` + <900 MB claim `[COMMUNITY](https://botmonster.com/self-hosting/cosmic-desktop-1-0-daily-driving-system76-rust-de/)`, explicit sync `[COMMUNITY](https://botmonster.com/self-hosting/cosmic-desktop-1-0-daily-driving-system76-rust-de/)`, **no controlled benchmark, no data found** on 5700U. **B6**: **no battery data found**, mandatory lock on `PrepareForSleep(true)` open `[FACT](https://github.com/pop-os/cosmic-epoch/issues/2140)`, lid via logind `[FACT](https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate)`. **C6**: 1.10 screencast race fixed in 1.11 `[FACT](https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/384)`, no crash stats found. **D6**: portal lacks RemoteDesktop/GlobalShortcuts/Notifications/Secret `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`, remote-control doesn't work `[FACT](https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/266)`. **E6**: `xorg-xwayland` hard dep `[FACT](https://archlinux.org/packages/extra/x86_64/cosmic-session/)`, fractional-scale "wrong scale" reports `[FACT](https://github.com/pop-os/cosmic-comp/pull/2182)`. **F9**: native BSP tiling + keyboard controls `[FACT](https://xda-developers.com/finally-switched-linux-desktops-cosmic-the-one-to-blame/)`, Podman Flatpak `[FACT](https://archlinux.org/groups/x86_64/cosmic/)`. **G7**: panels/applets/launcher/app library/workspaces, small applet ecosystem `[FACT](https://wiki.archlinux.org/title/COSMIC)`. **H7**: GUI-configurable, rapid releases = churn `[COMMUNITY](https://linuxiac.com/system76-unveils-cosmic-desktop-epoch-2-and-3-roadmap/)`. **I8**: fast releases, System76 funding, single-vendor risk `[FACT](https://blog.system76.com/blog/post/cosmic-de-first-seven-months)`. **J6**: mandatory greeter lock, no Secret portal `[FACT](https://github.com/pop-os/cosmic-epoch/issues/2140)`. **K6**: kernel-dependent, COSMIC AMD/hotkey coverage unverified on chassis `[FACT](https://archlinux.org/packages/extra/x86_64/cosmic-session/)`, **no data found** on 5700U. **L6**: closest tiling/keyboard transfer but new greeter replaces SDDM and config redone `[FACT](https://wiki.archlinux.org/title/COSMIC)`. |
| **KDE Plasma 6** | **A6**: heaviest measured idle 1,209 MiB, plasmashell 291 MiB, 12.7 s kernel→panel `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`, 0.75 GB RDP `[FACT](https://waydesk.dev/docs/desktops/)`, **no data found** on 5700U. **B6**: most efficient in one comparison `[COMMUNITY](https://dasroot.net/posts/2026/04/gnome-vs-kde-plasma-vs-xfce-desktop-environment-comparison-2026/)`, lid no-op fix in master not 6.8.3 `[FACT](https://mail-archive.com/kde-bugs-dist@kde.org/msg1235441.html)`. **C6**: portal daemon can die silently `[COMMUNITY](https://oxal.org/blog/discord-screen-share-broken-kde-wayland/)`, lid bug `[FACT](https://mail-archive.com/kde-bugs-dist@kde.org/msg1235441.html)`. **D8**: widest portal interface set incl. RemoteDesktop/Input capture `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`, PipeWire works when backend alive `[COMMUNITY](https://oxal.org/blog/discord-screen-share-broken-kde-wayland/)`. **E6**: Electron ≥38.2 Wayland default `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)`, Qt scale clamp blur `[FACT](https://bugs.kde.org/show_bug.cgi?id=477676)`. **F6**: no native tiling, HyprKwin needed `[COMMUNITY](https://bugs.kde.org/show_bug.cgi?id=477676)`, KRunner/activities `[FACT](https://kde.org/announcements/plasma/6/6.8.0/)`. **G10**: KRunner/widgets/activities/dwell clicker `[FACT](https://kde.org/announcements/plasma/6/6.8.0/)`. **H9**: most configurable, cost 1,640 pkgs `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`. **I9**: 30 years, Frameworks 6.32.0, monthly bugfixes `[FACT](https://kde.org/announcements/)`. **J8**: KWallet secret portal + mature lock `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`, portal daemon can die `[COMMUNITY](https://oxal.org/blog/discord-screen-share-broken-kde-wayland/)`. **K8**: broad KCM/hardware coverage + SDDM retention `[FACT](https://kde.org/announcements/plasma/6/6.8.0/)`, **no data found** on 5700U. **L4**: keeps SDDM but tiling needs third-party KWin script + huge config `[FACT](https://bugs.kde.org/show_bug.cgi?id=477676)`. |
| **GNOME 51** | **A8**: 3.1 ms/frame, 99.6% pacing, 0.12% core, 332 MiB PSS, 11.2 s boot `[COMMUNITY](https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/)` / `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`, **no data found** on 5700U. **B7**: 4.79 W idle in single-run bench `[COMMUNITY](https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/)`, weak lid inhibitors `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)`, Intel-only lock bug — **no data found** on Vega. **C8**: mature, no DE-wide crash signal found, extensions can't restart on Wayland `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`. **D9**: broadest portal set incl. Notifications/Print/Wallpaper/File chooser `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`, reduced copy work `[FACT](https://release.gnome.org/51/)`. **E5**: Electron Wayland default `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)`, long-standing XWayland fractional blur `[FACT](https://github.com/GNOME/gnome-session/blob/main/NEWS)`. **F4**: no native tiling, PaperWM v51 with open bugs `[COMMUNITY](https://github.com/GNOME/gnome-session/blob/main/NEWS)`, minimal shortcut customization `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`. **G7**: overview/dynamic workspaces/file previewer, deliberately minimal `[FACT](https://release.gnome.org/51/)`. **H4**: extension fragility, PaperWM needed 51-specific build `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)`. **I9**: six-month cadence, Foundation backing `[FACT](https://release.gnome.org/calendar/)`. **J8**: gnome-keyring + mature lock, extensions widen surface `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`. **K7**: kernel-dependent, **no data found** on 5700U. **L3**: most alien, tiling means fragile extension `[FACT](https://release.gnome.org/51/)`. |
| **Sway+Noctalia** | **A9**: 97 MB idle on 6800H `[FACT](http://everybytecounts.org/)`, **no data found** on 5700U. **B6**: lid/suspend corruption issues #7025/#7228 `[FACT](https://github.com/swaywm/sway/issues/7025)`, **no data found**. **C7**: amdgpu crash issues #8253/#8458 + huge backlog `[FACT](https://github.com/swaywm/sway/issues/7025)`. **D6**: xdp-wlr mature with choosers `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)`, WebRTC stall #398 `[FACT](https://github.com/emersion/xdg-desktop-portal-wlr/issues/398)`. **E8**: solid XWayland, Electron dialog issues VSCode #317955 `[COMMUNITY](https://github.com/microsoft/vscode/issues/317955)`. **F8**: i3 config + `swaymsg`, tiling retained `[FACT](https://github.com/swaywm/sway)`. **G8**: Noctalia shell `[FACT](https://github.com/noctalia-dev/noctalia)`. **H8**: simple config, big docs `[FACT](https://github.com/swaywm/sway)`. **I8**: 1.12, 17.5k★ `[FACT](https://github.com/swaywm/sway)`. **J9**: MIT, Arch extra, mature `[FACT](https://github.com/swaywm/sway)`. **K7**: wlroots direct, AMD quirks `[FACT](https://github.com/swaywm/sway/issues/7025)`. **L6**: rewrite keybinds, keep PipeWire/UFW/Podman `[FACT](https://github.com/swaywm/sway)`. **User preference noted separately: personally rejected — not a score input.** |
| **labwc+Noctalia** | **A10**: 96 MB idle lowest on 6800H `[FACT](http://everybytecounts.org/)`, 145 MiB/56 MiB single run `[COMMUNITY](https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/)`, **no data found** on 5700U. **B7**: resume glitches mostly closed #2914/#3778/#3689 `[FACT](https://github.com/labwc/labwc/issues/3155)`, **no data found** on battery. **C8**: mature/conservative feature policy `[FACT](https://github.com/labwc/labwc)`. **D7**: xdp-wlr, single-window limit #3155 `[FACT](https://github.com/labwc/labwc/issues/3155)`. **E7**: X11 app creation issue #2133 `[FACT](https://github.com/labwc/labwc/issues/2133)`. **F6**: Openbox XML, **no tiling, no IPC** `[FACT](https://github.com/labwc/labwc)`, Noctalia backend adds some workflow `[FACT](https://docs.noctalia.dev/noctalia/getting-started/installation/)`. **G8**: Noctalia shell `[FACT](https://github.com/noctalia-dev/noctalia)`. **H9**: simple XML + stable feature policy `[FACT](https://github.com/labwc/labwc)`. **I9**: 0.20.3, active `[FACT](https://github.com/labwc/labwc)`. **J9**: GPL-2.0 + security work in-tree `[FACT](https://github.com/labwc/labwc)`. **K6**: Noctalia labwc backend, **no data found** on Vega `[FACT](https://docs.noctalia.dev/noctalia/getting-started/installation/)`. **L5**: stacking + shell rebuild `[FACT](https://github.com/labwc/labwc)`. |

### 4.3 Reading the table honestly `[INFERENCE]`

- The top four totals (7.48, 7.26, 6.99, 6.77) are within ~0.7 of each other — **smaller than the uncertainty** created by "no data found" on 5700U in categories A and B (weights 7 + 17 = 24).
- Every B score is an inference from indirect issue-tracker evidence; the shared firmware s2idle problem (§3 H7) is deliberately excluded from differentiation.
- A high total is **not** a measured claim about this laptop. §7 is the required check before acting on it.

---

## 5. Category winners `[INFERENCE]`

| Cat | Top scorer(s) | Score | Evidence key |
|---|---|---:|---|
| A Performance | labwc+Noctalia | 10 | 96 MB idle on AMD 6800H `[FACT](http://everybytecounts.org/)`; **no data found** on 5700U |
| B Battery/thermals/suspend/lid | labwc+Noctalia; GNOME 51 (tie) | 7 | labwc: resume glitches mostly closed `[FACT](https://github.com/labwc/labwc/issues/3155)`; GNOME: 4.79 W idle single run `[COMMUNITY](https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/)`; both **no data found** on 5700U |
| C Stability/crashes | labwc+Noctalia; GNOME 51 (tie) | 8 | labwc: mature/conservative `[FACT](https://github.com/labwc/labwc)`; GNOME: mature, no DE-wide crash signal found `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)` |
| D Screen sharing/portals | GNOME 51 | 9 | widest portal interface set `[FACT](https://wiki.archlinux.org/title/XDG_Desktop_Portal)` + reduced copy work `[FACT](https://release.gnome.org/51/)` |
| E XWayland/Electron | Sway+Noctalia | 8 | solid XWayland `[FACT](https://github.com/swaywm/sway)`, Electron dialog issues remain `[COMMUNITY](https://github.com/microsoft/vscode/issues/317955)` |
| F Dev workflow | COSMIC | 9 | native BSP tiling + keyboard controls `[FACT](https://xda-developers.com/finally-switched-linux-desktops-cosmic-the-one-to-blame/)` |
| G Shell features | KDE Plasma 6; Illogical Impulse (tie) | 10 | KDE KRunner/widgets/activities/dwell clicker `[FACT](https://kde.org/announcements/plasma/6/6.8.0/)`; II AI/translator/screenshot/clipboard/groups `[FACT](https://ii.clsty.link/en/ii-qs/02usage)` |
| H Customization/maintenance | labwc+Noctalia; KDE Plasma 6 (tie) | 9 | labwc stable feature policy `[FACT](https://github.com/labwc/labwc)`; KDE most configurable `[FACT](https://computingforgeeks.com/desktop-environment-ram-usage/)` |
| I Project health | KDE Plasma 6; GNOME 51; labwc+Noctalia (tie) | 9 | KDE 30 years/monthly fixes `[FACT](https://kde.org/announcements/)`; GNOME Foundation/six-month cadence `[FACT](https://release.gnome.org/calendar/)`; labwc 0.20.3 active `[FACT](https://github.com/labwc/labwc)` |
| J Security/session lock | Sway+Noctalia; labwc+Noctalia (tie) | 9 | MIT/GPL-2.0 + Arch extra + mature `[FACT](https://github.com/swaywm/sway)` / `[FACT](https://github.com/labwc/labwc)` |
| K Hardware integration | KDE Plasma 6 | 8 | broad KCM/hardware coverage + SDDM retention `[FACT](https://kde.org/announcements/plasma/6/6.8.0/)`; **no data found** on 5700U |
| L Migration cost (10 = easiest) | Hyprland+Noctalia (current) | 10 | already on latest releases `[FACT](https://github.com/hyprwm/Hyprland/releases)` / `[FACT](https://api.github.com/repos/noctalia-dev/noctalia/releases)` / `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/releases/tag/v1.5.0)` |

---

## 6. Direct answer

**Primary `[INFERENCE]`:** Under the declared weights, **labwc+Noctalia** ranks first (7.48) — it wins on A/C/I/J and has **no open lock-client-death issue in the sources**, unlike the current stack's open Noctalia #5349 reproduced on Hyprland 0.57.2 `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)`. This rests on facts cited in §4.2; it is a judgment, not a measurement, and both A and B rest on **no data found** for 5700U/Vega 8.

**Runner-up `[INFERENCE]`:** **Sway+Noctalia** (7.26) — 97 MB idle on a 6800H `[FACT](http://everybytecounts.org/)`, mature XWayland `[FACT](https://github.com/swaywm/sway)`, but lid/suspend corruption issues remain `[FACT](https://github.com/swaywm/sway/issues/7025)`. The user has personally rejected Sway; that is a preference, not a score input, so it is listed for completeness.

**Important caveat `[INFERENCE]`:** the margin between #1 and #5 is smaller than the no-data uncertainty, **and labwc is stacking with no compositor IPC** `[FACT](https://github.com/labwc/labwc)` — a poor fit for a ~115-bind tiling workflow `[FACT](https://wiki.hypr.land/configuring/core/binds/)`. If tiling is non-negotiable, **COSMIC** (6.74, F=9 native BSP tiling `[FACT](https://xda-developers.com/finally-switched-linux-desktops-cosmic-the-one-to-blame/)`) is the best-scoring tiling alternative; **KDE Plasma 6** (6.99) is the safest feature-rich compromise but needs a third-party KWin script for tiling `[FACT](https://bugs.kde.org/show_bug.cgi?id=477676)`.

**Do not migrate yet `[INFERENCE]`:** the current stack already wins L (10) and the RT SIGKILL class is fixed in 0.57.2 `[FACT](https://github.com/hyprwm/Hyprland/releases/tag/v0.57.2)`. Upgrade XDPH to 1.5.0 (built-in picker, fixes buffer-exhaustion freeze + shutdown segfault) `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/pull/432)`, verify `LidClosed` (§3 H11), and run §7 **before** switching.

**Avoid `[INFERENCE]`:**
- **Illogical Impulse** (5.19) — sleep/freeze bugs `[FACT](https://github.com/end-4/dots-hyprland/issues/3647)` + wholesale dotfile replacement `[FACT](https://ii.clsty.link/en/ii-qs/01setup)`.
- **DMS on Hyprland** as a migration (6.35) — Lua-only, `hyprland.conf` not converted, managed fragments can overwrite custom binds `[FACT](https://duxlabs.dev/docs/dms/compositors)`.
- **Caelestia** (5.68) — locked + DPMS-off crash `[FACT](https://github.com/caelestia-dots/shell/issues/2286)` and `quickshell-git` HEAD fragility `[FACT](https://aur.archlinux.org/packages/caelestia-shell)`.

---

## 7. Local measurement plan

Run these on this laptop before and after any change. No benchmark numbers are asserted here — this is a fill-in worksheet.

| Metric | Command | Why (source) | Current | After switch | Notes |
|---|---|---|---|---|---|
| Clean 5700U identity/power baseline | `cat /proc/cpuinfo \| head -5; ryzenadj --info` (as root) | 28 W cap ≈ stock PL1 `[FACT](https://www.notebookcheck.net/AMD-Ryzen-7-5700U-Processor-Benchmarks-and-Specs.513577.0.html)`; `ryzenadj` needs root `[FACT](https://aur.archlinux.org/rpc/?v=5&type=info&arg=ryzenadj)` | ___ | ___ | record actual STAPM/FAST/skin limits |
| Lid sensor truth | `cat /proc/acpi/button/lid/LID0/state; dbus-send --system --print-reply=literal --dest=org.freedesktop.login1 /org/freedesktop/login1 org.freedesktop.DBus.Properties.Get string:org.freedesktop.login1.Manager string:LidClosed` | HP lid `LidClosed` can be stuck "open" `[FACT](https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate)` | ___ | ___ | if stuck, no DE can fix lid suspend |
| s2idle hardware residency | `cat /sys/power/mem_sleep; cat /sys/power/suspend_stats/last_hw_sleep; amd-s2idle test --count 1 --duration 1800` | firmware-level s2idle failure class `[COMMUNITY](https://github.com/superm1/amd-debug-tools)`; kernel diagnostics `[FACT](https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate)` | ___ | ___ | <90% residency ⇒ firmware, not shell |
| Idle power (USB meter or `powertop`) | `sudo powertop --time=90` | indirect user comparison used 90 s runs `[COMMUNITY](https://github.com/niri-wm/niri/discussions/1522)` | ___ W | ___ W | ≥3 runs; same brightness/DPMS state |
| Compositor bench | `wayland-compositor-bench --compare` (≥3 runs) | measures PSS, wakeups/s, p50/p95 frame intervals, package/battery power; tool refuses verdicts from <3 runs `[FACT](https://github.com/grigio/wayland-compositor-bench)` | ___ | ___ | no published 5700U dataset exists |
| Coredumps | `coredumpctl list; coredumpctl info <id>` | stale `.hyprland-share-picker` coredumps likely; attribution unverified without logs `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/414)` | ___ | ___ | attribute every crash before blaming DE |
| Previous-boot kernel/session logs | `journalctl -b -1 -k; journalctl -b -1 --user` (enable persistent journald first) | portal/PipeWire teardown races + unclean session teardown `[FACT](https://github.com/hyprwm/Hyprland/discussions/15089)` | ___ | ___ | look for `wayland broken pipe`, `Broken pipe: no more input formats` |
| Portal/picker config | `hyprctl getoption misc:allow_session_lock_restore; hyprctl getoption misc:custom_picker_binary` | XDPH 1.5.0 in-process picker, docs lag `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/pull/432)`; #5349 mitigation `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)` | ___ | ___ | clear stale picker override |
| Lock/resume stress | lock → suspend → remove/re-attach output → unlock, ×5 | reproduces #5349/#5444 `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)` | pass/fail | pass/fail | this is the top failure mode |
| Screen-share stress | call with Proton VPN up, screen lock, DPMS off, external display toggled | XDPH #437 wedges portal when locked/DPMS-off `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/437)` | pass/fail | pass/fail | test Teams/Zoom/Electron client |
| Thermal | `sensors; cat /sys/class/thermal/thermal_zone*/temp` | 83 °C Tctl within spec, threshold unverified (§3 H3) | ___ °C | ___ °C | log during the above |

**Decision rule `[INFERENCE]`:** if current-stack idle power is within ~0.4 W of the measured alternative (the only indirect delta found `[COMMUNITY](https://github.com/niri-wm/niri/discussions/1522)`), and lock/resume + screen-share stress pass, stay put — L=10 then dominates and the weighted gap evaporates.

---

## 8. Things that would change the recommendation `[INFERENCE]`

1. **Any 5700U/Vega 8 compositor benchmark** (idle RAM, watts, wakeups/s, frame times) — currently **no data found**; it would replace the largest uncertainty in A/B (weight 24).
2. **Local measurements from §7** showing the current stack's idle power/lock-resume are already fine — would make "stay put" the clear winner.
3. **Upstream fix for Noctalia #5349/#5444** `[FACT](https://github.com/noctalia-dev/noctalia/issues/5349)` landing in a release — would remove the main B/C penalty on the current stack.
4. **Firmware/EC s2idle fix for this chassis** (or `amd-s2idle` showing >90% residency) `[COMMUNITY](https://github.com/superm1/amd-debug-tools)` — would raise all B scores uniformly and shift weight toward F/G/workflow fit.
5. **A tiling requirement that is strictly enforced** — COSMIC's F=9 `[FACT](https://xda-developers.com/finally-switched-linux-desktops-cosmic-the-one-to-blame/)` would outweigh labwc's A/C/J lead for this user.
6. **Portal defect resolution**: XDPH #414/#437/#442/#434/#445 `[FACT](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/414)` closed, or niri Electron #4655 fixed `[COMMUNITY](https://github.com/niri-wm/niri/issues/4655)` — would re-rank D.
7. **Kernel bug 221351 confirmed fixed in 7.3.5** (currently **no data found**) `[FACT](https://bugs.launchpad.net/ubuntu/+source/linux-hwe-7.0/+bug/2162622)` — would lower the AMD boot-risk penalty across all candidates.
8. **AppArmor enabled + LUKS present** — would change J from an absence-based inference to a measured posture `[FACT](https://wiki.archlinux.org/title/AppArmor)`.
9. **A signed, non-`curl|bash` DMS install path and stable 2.x config format** `[FACT](https://archlinux.org/packages/extra/x86_64/dux-shell/)` — would raise J/H for DMS candidates.
10. **Proof that `rtw88` fixes are in 7.3.5** (currently **unverified**) — would change K for all candidates `[FACT](https://github.com/lwfinger/rtw88/issues)`.

---

## 9. Sources (all accessed 2026‑11‑24)

URLs below are verbatim from the four saved OpenCode outputs. "FACT" groups contain repository/docs/package/issue metadata and controlled or reported measurements; "COMMUNITY" groups contain user reports, forum posts, Reddit threads, and vendor marketing claims. "INFERENCE" items are this report's judgments and are listed separately.

### FACT — Hyprland / Noctalia / XDPH
- https://api.github.com/repos/hyprwm/Hyprland
- https://api.github.com/repos/hyprwm/Hyprland/releases
- https://github.com/hyprwm/Hyprland/releases/tag/v0.57.2
- https://github.com/hyprwm/Hyprland/discussions/16828
- https://github.com/hyprwm/Hyprland/pull/15465
- https://github.com/hyprwm/Hyprland/issues/4399
- https://github.com/hyprwm/Hyprland/discussions/15089
- https://api.github.com/repos/noctalia-dev/noctalia
- https://api.github.com/repos/noctalia-dev/noctalia/releases
- https://noctalia.dev/changelogs/v5.6.0
- https://noctalia.dev/shell
- https://docs.noctalia.dev/noctalia/v5.6.0/
- https://docs.noctalia.dev/noctalia/v5.6.0/configuration/shell/
- https://docs.noctalia.dev/noctalia/v5.6.0/configuration/secret-service/
- https://docs.noctalia.dev/noctalia/getting-started/installation/
- https://github.com/noctalia-dev/noctalia/issues/5349
- https://github.com/noctalia-dev/noctalia/issues/5417
- https://api.github.com/search/issues?q=repo%3Anoctalia-dev%2Fnoctalia+crash
- https://api.github.com/repos/hyprwm/xdg-desktop-portal-hyprland
- https://github.com/hyprwm/xdg-desktop-portal-hyprland/releases/tag/v1.5.0
- https://github.com/hyprwm/xdg-desktop-portal-hyprland/pull/432
- https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/414 (also #437, #442, #434, #445, #403, #340, #433)
- https://api.github.com/repos/hyprwm/hyprland-share-picker (404)
- https://aur.archlinux.org/rpc/?v=5&type=search&arg=hyprland-share-picker
- https://archlinux.org/packages/extra/x86_64/hyprland/
- https://archlinux.org/packages/extra/x86_64/noctalia/
- https://archlinux.org/packages/extra/x86_64/xdg-desktop-portal-hyprland/
- https://archlinux.org/packages/extra/x86_64/xdg-desktop-portal/
- https://wiki.archlinux.org/title/Hyprland
- https://wiki.hypr.land/Configuring/Advanced-and-Cool/XWayland
- https://wiki.hypr.land/faq/
- https://wiki.hypr.land/configuring/core/binds/gestures
- https://wiki.hypr.land/configuring/core/binds/
- https://wiki.hypr.land/Configuring/Basics/Variables
- https://gitlab.gnome.org/GNOME/gtk/-/work_items/8191
- https://github.com/CachyOS/distribution/issues/561

### FACT — Niri / DMS
- https://github.com/niri-wm/niri/
- https://github.com/niri-wm/niri/releases
- https://niri-wm.github.io/niri/Getting-Started.html
- https://niri-wm.github.io/niri/Important-Software.html
- https://niri-wm.github.io/niri/Security-Model.html
- https://github.com/niri-wm/niri/wiki/Xwayland
- https://github.com/niri-wm/niri/issues?q=is%3Aissue+suspend+lid
- https://github.com/niri-wm/niri/issues?q=is%3Aissue+screen+sharing+portal
- https://github.com/niri-wm/niri/issues/3798
- https://github.com/niri-wm/niri/issues/3415
- https://github.com/niri-wm/niri/issues/4655
- https://github.com/niri-wm/niri/issues/4051
- https://github.com/niri-wm/niri/discussions/3634
- https://archlinux.org/packages/extra/x86_64/niri/
- https://archlinux.org/packages/extra/x86_64/dux-shell/
- https://aur.archlinux.org/packages/dux-shell-git
- https://duxlabs.dev/docs/dms/overview
- https://duxlabs.dev/docs/dms/installation
- https://duxlabs.dev/docs/dms/compositors
- https://duxlabs.dev/docs/dms/managing
- https://duxlabs.dev/docs/dms/cli-systemd
- https://duxlabs.dev/docs/dms/lock-screen-authentication
- https://duxlabs.dev/docs/dms/vpn
- https://duxlabs.dev/docs/dms/cli-system-updater
- https://duxlabs.dev/docs/dms/cli-migrate
- https://duxlabs.dev/blog/v2-0-release
- https://duxlabs.dev/blog/v2-1-release
- https://github.com/duxlabs-dev/dux-shell
- https://github.com/duxlabs-dev/dux-shell/releases
- https://github.com/duxlabs-dev/dux-shell/issues/631
- https://github.com/duxlabs-dev/dux-shell/issues/4249
- https://github.com/duxlabs-dev/dux-shell/issues/4259
- https://github.com/duxlabs-dev/dux-shell/issues/3438
- https://github.com/duxlabs-dev/dux-shell/issues/4103
- https://duxlabs.dev/docs/duxinstall
- https://github.com/ProtonVPN/proton-vpn-gtk-app/issues/107

### FACT — Caelestia / Illogical Impulse / Sway / labwc / other shells
- https://github.com/caelestia-dots/shell
- https://aur.archlinux.org/packages/caelestia-shell
- https://github.com/caelestia-dots/shell/issues/2286
- https://github.com/end-4/dots-hyprland/releases/tag/2026.05.11
- https://github.com/end-4/dots-hyprland/issues/3647
- https://ii.clsty.link/en
- https://ii.clsty.link/en/ii-qs/01setup
- https://ii.clsty.link/en/ii-qs/02usage
- https://github.com/swaywm/sway
- https://github.com/swaywm/sway/issues/7025
- https://github.com/emersion/xdg-desktop-portal-wlr/issues/398
- https://github.com/labwc/labwc
- https://github.com/labwc/labwc/issues/3155
- https://github.com/labwc/labwc/issues/2133
- https://wiki.archlinux.org/title/XDG_Desktop_Portal
- https://github.com/microsoft/vscode/issues/317955

### FACT — COSMIC / KDE Plasma 6 / GNOME 51
- https://archlinux.org/packages/extra/x86_64/cosmic-session/
- https://github.com/pop-os/cosmic-epoch/releases/tag/epoch-1.11.0
- https://wiki.archlinux.org/title/COSMIC
- https://kde.org/announcements/plasma/6/6.8.0/
- https://kde.org/announcements/
- https://archlinux.org/packages/extra/x86_64/plasma-desktop/
- https://release.gnome.org/51/
- https://release.gnome.org/calendar/
- https://archlinux.org/packages/extra/x86_64/gnome-shell/
- https://archlinux.org/groups/
- https://archlinux.org/groups/x86_64/cosmic/
- https://waydesk.dev/docs/desktops/
- https://computingforgeeks.com/desktop-environment-ram-usage/
- https://blog.system76.com/blog/post/cosmic-de-first-seven-months
- https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/384
- https://github.com/pop-os/xdg-desktop-portal-cosmic/issues/266
- https://github.com/pop-os/cosmic-comp/pull/2182
- https://github.com/pop-os/cosmic-epoch/issues/2140
- https://mail-archive.com/kde-bugs-dist@kde.org/msg1235441.html
- https://bugs.kde.org/show_bug.cgi?id=477676
- https://github.com/GNOME/gnome-session/blob/main/NEWS
- https://xda-developers.com/finally-switched-linux-desktops-cosmic-the-one-to-blame/

### FACT — Hardware / kernel / cross-cutting
- https://www.notebookcheck.net/AMD-Ryzen-7-5700U-Processor-Benchmarks-and-Specs.513577.0.html
- https://www.phoronix.com/news/KDE-Plasma-Wayland-Power
- https://github.com/FlyGoat/RyzenAdj/wiki/Supported-Models
- https://aur.archlinux.org/rpc/?v=5&type=info&arg=ryzenadj
- https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate
- https://wiki.archlinux.org/title/Arch_User_Repository
- https://wiki.archlinux.org/title/AppArmor
- https://wiki.archlinux.org/title/Keyboard_input
- https://archlinux.org/packages/extra/x86_64/linux-zen/
- https://www.cve.org/CVERecord?id=CVE-2026-63880
- https://bugs.launchpad.net/ubuntu/+source/linux-hwe-7.0/+bug/2162622
- https://github.com/lwfinger/rtw88/issues
- http://everybytecounts.org/

### COMMUNITY — user reports, forums, vendor claims (not measurements on this laptop)
- Hyprland vs niri idle power and CPU: https://github.com/niri-wm/niri/discussions/1522
- WebCord crash: https://github.com/SpacingBat3/WebCord/issues/582
- Niri Electron portal/shmem and Zoom/Teams/Vesktop reports: https://github.com/niri-wm/niri/issues/4655 , https://github.com/niri-wm/niri/issues/4051
- DMS vendor 1.6 benchmark (Ryzen AI 9 HX 370): https://duxlabs.dev/blog/v1-6-release
- DMS "heavy resource usage" threads: https://www.reddit.com/r/niri/comments/1s0n28x/ , https://www.reddit.com/r/niri/comments/1wwrvk5/ , https://www.reddit.com/r/niri/comments/1rv31pf/
- Noctalia v5 footprint claim relayed by secondary source: https://www.ic.work/article/dux-modular-shell-2-1-stormborn-wayland-suite-quickshell
- Thunderbolt/WM-battery forum opinion (not a benchmark): https://bbs.archlinux.org/viewtopic.php?id=288032
- COSMIC 1.0 daily-driver impressions: https://botmonster.com/self-hosting/cosmic-desktop-1-0-daily-driving-system76-rust-de/
- COSMIC Epoch 2/3 roadmap coverage: https://linuxiac.com/system76-unveils-cosmic-desktop-epoch-2-and-3-roadmap/
- GNOME/Plasma "most efficient" comparison: https://dasroot.net/posts/2026/04/gnome-vs-kde-plasma-vs-xfce-desktop-environment-comparison-2026/
- KDE scaling/Vscode reports: https://www.reddit.com/r/kde/comments/1xg4nr8/
- Plasma screen-share failure reports: https://oxal.org/blog/discord-screen-share-broken-kde-wayland/ , https://universal-blue.discourse.group/t/screen-sharing-silently-broken-on-kde-wayland-root-cause-found-upstream-bug-filed-workaround-documented/11901
- GNOME 51 vs labwc+Noctalia single-run bench (author says not conclusive): https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/
- amd-s2idle on a 5700U: https://github.com/superm1/amd-debug-tools
- VSCode Electron portal-dialog reports: https://github.com/microsoft/vscode/issues/317955
- 3DMark 5700U battery result (Windows, non-comparable): https://www.3dmark.com/vpblb/67

### INFERENCE — this report's judgments (no URL proves these)
- §4 scorecard numbers and weighted totals (re-derived from the FACT/COMMUNITY items above).
- §5 category winners and ties.
- §6 recommendation, runner-up, workflow caveats, and "avoid" list.
- §7 fill-in decision rule.
- §8 list of things that would change the recommendation.
- §3's final "shared baseline" paragraph and all absence-based conclusions (e.g., no LUKS found).

### Unresolved source-list gap
The saved COSMIC/KDE/GNOME output's source line was cut off at `[S34]` in the tool output. Source keys `[S35]`–`[S45]` (notably the Tom's Hardware PROCHOT thread, the 5700U `amd-s2idle` report, the HP Pavilion lid observation, the ELAN/Dell XPS note, and the `rtw88` `rtw-next` patch series) are referenced in that output's body but their exact URLs could not be recovered without running commands, which this task forbade. They are cited above by in-body key; related URLs from the other three saved outputs were used where they cover the same claim. No URL was fabricated.
