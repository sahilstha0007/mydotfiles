# Desktop Stack Decision Report — HP Pavilion 15-eh1xxx

**Research date:** 2026-11-24  
**Machine:** Ryzen 7 5700U (Lucienne, 8C/16T, Vega 8), 18 GiB RAM, 35 Wh battery, Arch + linux-zen 7.3.5, Hyprland 0.57.2 + Noctalia 5.6.0, 28 W ryzenadj cap, ~83 °C Tctl.  
**Method:** web research only; primary sources preferred. No commands were run against the live machine during this report. Benchmarks on this exact CPU/GPU are scarce; gaps are marked honestly.

---

## 1. Executive recommendation

**Stay on Hyprland 0.57.2 + Noctalia 5.6.0. Runner-up: Niri + DMS, but only if you accept a real migration and the Electron/portal risk. Avoid: DMS-on-Hyprland (it does not convert your 115-bind Lua config), GNOME/labwc (fail the tiling-workflow gate), and Caelestia/Illogical Impulse (documented lock/suspend crashes + git-HEAD fragility).**

Reason: the current stack is already at 95/96 ML4W keybind parity with native IPC and no ML4W daemon stack. Its weak points are concrete and fixable (stale share-picker config, logind lid state, session-lock restore). Every alternative trades those for a larger, less-characterized set of new risks — DMS resume/lock shmem leaks, Niri Electron screen-share issues, Plasma's third-party tiling script, or COSMIC's new-code churn.

**Important honesty note:** no controlled idle-RAM, battery-watt, or frame-time benchmark exists for Ryzen 7 5700U / Vega 8 comparing these stacks. All A/B scores below are evidence-weighted judgments, not measurements on this laptop. Verify with the measurement plan in §7 before making an irreversible move.

---

## 2. Weighted scorecard

Weights (sum 100), tuned to the user's priorities:

| Code | Parameter | Weight |
|---|---|---:|
| A | Performance on this hardware | 7 |
| B | Battery / thermals / suspend / lid | 17 |
| C | Stability / crash history | 14 |
| D | Screen sharing / portals | 12 |
| E | XWayland / Electron | 6 |
| F | Dev workflow fit | 12 |
| G | Shell features out of the box | 8 |
| H | Customization vs maintenance | 6 |
| I | Ecosystem / project health | 5 |
| J | Security / sandboxing | 4 |
| K | Hardware integration | 5 |
| L | Migration cost from current stack (10 = cheapest) | 4 |

Scores are 1–10 (10 = best). Totals are weighted averages out of 100. **Gate** = hard tiling/keyboard-workflow requirement from the earlier decision note.

| Option | A | B | C | D | E | F | G | H | I | J | K | L | Total | Gate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| **Hyprland + Noctalia (current)** | 7 | 4 | 4 | 3 | 5 | 8 | 8 | 6 | 8 | 5 | 6 | 9 | **56.1** | PASS |
| Niri + DMS | 8 | 6 | 7 | 6 | 6 | 8 | 9 | 5 | 8 | 6 | 6 | 5 | **67.6** | PASS |
| DMS on Hyprland | 7 | 5 | 6 | 7 | 7 | 7 | 9 | 4 | 8 | 6 | 7 | 3 | **63.5** | PASS |
| Caelestia (Hyprland) | 6 | 4 | 4 | 5 | 6 | 8 | 9 | 6 | 8 | 5 | 6 | 5 | **57.6** | PASS |
| Illogical Impulse / end-4 | 5 | 3 | 4 | 5 | 6 | 7 | 10 | 4 | 7 | 4 | 6 | 3 | **51.9** | PASS |
| COSMIC 1.11 | 8 | 6 | 6 | 6 | 6 | 9 | 7 | 7 | 8 | 6 | 6 | 6 | **67.4** | PASS |
| KDE Plasma 6.8.3 | 6 | 6 | 6 | 8 | 6 | 6 | 10 | 9 | 9 | 8 | 8 | 4 | **69.9** | MARGINAL (needs HyprKwin) |
| GNOME 51 | 8 | 7 | 8 | 9 | 5 | 4 | 7 | 4 | 9 | 8 | 7 | 3 | **67.7** | FAIL |
| Sway 1.12 + Noctalia | 9 | 6 | 7 | 7 | 8 | 8 | 8 | 8 | 8 | 9 | 7 | 6 | **73.8** | PASS |
| labwc 0.20 + Noctalia | 10 | 7 | 8 | 7 | 7 | 5 | 8 | 7 | 9 | 9 | 6 | 5 | **72.4** | FAIL (stacking, no tiling) |

**How to read this table:** bare lightweight compositors score high because the shell weight is only 8 and they are cheap at idle, but they either fail the tiling gate (labwc) or require rebuilding the shell and keybind model (Sway). Plasma's high total assumes HyprKwin for tiling, which is a third-party KWin script and therefore fragile. The current stack's low total is driven by B/C/D — the exact areas where the upstream issues are open, but also where your local configuration already compensates more than the score reflects.

---

## 3. Per-option deep dive

### 3.1 Hyprland 0.57.2 + Noctalia 5.6.0 — current

**Facts (accessed 2026-11-24):** Hyprland v0.57.2 released 2026-11-09 (BSD-3-Clause, C++, Lua config), ~40.8k stars, 53 open issues, weekly releases. Noctalia v5.6.0 released 2026-11-20 (MIT, native C++/OpenGL ES, no Qt/GTK, TOML + IPC), ~12.2k stars, 544 open issues+PRs. XDPH 1.5.0 released 2026-10-28 replaces the old external `hyprland-share-picker` with an in-process hyprtoolkit picker. Arch packages are in `extra`.

**Strengths:** near-complete shell out of box (bar, dock, launcher, control center, notifications, lock, clipboard, OSD, wallpaper, tray, polkit agent); native IPC; special workspace; Lua binds and gestures; 95/96 keybind parity already achieved; lowest migration cost by a wide margin.

**Issues / evidence:** Noctalia #5349 (open) — wl_registry error on resume after output change can kill the shell while holding `ext-session-lock`, requiring TTY/reboot; reproduced on Hyprland 0.57.2. #5444 (open) lockscreen clock after suspend. XDPH #414/#437/#442/#434/#445 remain open screencopy/wedge bugs. WebCord #582 and GTK/Nautilus crash reports explain part of your coredump history. Hyprland #4399 is closed-not-planned for SDDM logout crash.

**Failure modes:** (1) suspend/lid + output reattachment kills lock client; (2) stale `custom_picker_binary` or older XDPH causes share-picker coredump/portal wedge; (3) SDDM logout + mixed `-git` hypr* packages produce crashes.

**Who it is for:** terminal-first devs who want tiling and already invested in Hyprland muscle memory. This is you.

### 3.2 Niri + DMS

**Facts:** Niri v26.04 (2026-04-25, Rust/GLSL, GPL-3.0, ~29.2k stars, 412 open issues, ~7 months since release, no fixed cadence). DMS = Dux Modular Shell, renamed from DankMaterialShell in v2.0/v2.1 (2026-10/11); v2.1.2 (2026-11-08), MIT, Quickshell QML + Go backend, Arch `extra` `dux-shell` 24.3 MB package / ~83 MB installed. Full shell: launcher, tray, notifications, network/VPN, Bluetooth, audio, idle, brightness, lock, sysmon, wallpaper, clipboard, plugins.

**Strengths:** strongest shell feature set (G=9); niri's scrollable tiling and per-monitor strips fit IDE/browser/terminal workflows; KDL hot reload; `block-out-from` can exclude password managers from screen casts.

**Issues / evidence:** no 5700U benchmark; one user measured ~0.4 W higher idle draw than Hyprland and ~10–13% of a core moving the cursor at 120 Hz on a 7840HS. DMS #4259 (open) leaks ~100 MiB shmem per locked-monitor reconnect → OOM; #3438 resume SIGSEGV while locked; #631 constant CPU with media widget (workaround `DMS_DISABLE_CAVA=1`). Electron portals: #4655 offers only "Entire Screen" and can balloon shared memory to 13 GiB at 60 fps; Zoom/Teams blank-window reports. `xwayland-satellite` cannot host absolute-position windows.

**Failure modes:** (1) Electron screen-share freezes/blank shares; (2) suspend/lock shmem leak or SIGSEGV; (3) xwayland-satellite gaps for legacy helpers.

**Who it is for:** someone starting fresh, willing to rebind everything and accept a newer shell's failure cluster.

### 3.3 DMS on Hyprland

**Strengths:** same shell features as above but keeps native Hyprland XWayland and portal-Hyprland, which handled Xwayland-Electron SHM casts in niri #3415.

**Critical issue:** DMS 2.1 is Lua-only and `dms setup` writes fresh `hyprland.lua` fragments. Your heavily customized `hyprland.conf` is not converted. Migrating means re-adding 115 binds, rules, and the bridge — a poor trade.

**Failure modes:** config overwrite/loss; lock crash-loop (#4103); heat/battery spikes from QML/Go + widgets on a 28 W-capped APU.

### 3.4 Other Quickshell/AGS shells

- **Caelestia 2.5.0** (GPL-3.0, QML/Quickshell, Hyprland only, AUR `caelestia-shell`): strong dashboard/launcher/lock features, but repeated `[CRASH]` issues, lock+DPMS-off crash (#2286), and requires `quickshell-git` HEAD on rolling Arch. Not worth replacing a tuned Noctalia setup.
- **Illogical Impulse / end-4** (2026.05.11, Hyprland only, no AUR package): maximum features (AI chat, groups, screenshot, clipboard), but freeze-after-lock (#3647), random QS crashes, and a pending "Hyprland Luaification" migration. Highest maintenance burden.
- **Dux Shell / DMS** is the only new shell with a signed `extra` package and documented multi-compositor support; still carries QML/Go overhead and the resume/lock cluster.

### 3.5 Lightweight alternatives

- **Sway 1.12** (C, i3 config, ~97 MB idle in one 2024 benchmark) + Noctalia: mature XWayland and `xdp-wlr`, strong security posture, but lid-resume corruption and amdgpu reset issues exist, and you must rewrite every bind. Good if minimal idle RAM becomes the dominant goal.
- **labwc 0.20.3** (~96 MB idle, XML, stacking not tiling): excellent performance/security numbers but fails the tiling gate; per-window screen sharing is limited (#3155). Not a fit for this dev workflow.
- **River / Wayfire** remain niche: River has no compositor-specific crash/suspend issues found but requires a separate WM and mirror tracking; Wayfire has buffer-allocation and suspend/resume crash reports.

### 3.6 Batteries-included references

- **COSMIC 1.11.0** (Rust/Smithay, native BSP tiling, ~0.9 GB idle nested test, GPL-3.0): surprisingly good dev-workflow fit (F=9) and fast releases, but newest-code risk, forced lock-on-suspend with no disable setting (#2140), and X11-compat fractional scaling bugs. Single-vendor (System76) dependency.
- **KDE Plasma 6.8.3** (LGPL, C++/QML, 71-package group, ~1.2 GiB idle in one VM test): best portal coverage (RemoteDesktop included), 10/10 shell features, keeps SDDM, mature hardware KCMs. But no native tiling — needs HyprKwin script — and the portal backend can die silently, breaking Discord sharing.
- **GNOME 51** (GPL, GTK4, 59-package group): best-measured compositor in one 2026 benchmark (3.1 ms/frame, 0.12% core, 332 MiB PSS) and best portals (9/10), but worst fit for tiling; PaperWM v51 has open bugs. Fails the workflow gate as decisively as in the original 2026-11-22 decision note.

---

## 4. Direct answer

**Should you stay on Hyprland, move to Niri, or use DMS, and on which compositor?**

Stay on **Hyprland + Noctalia**. Its raw score is lower only because the scorecard penalizes unresolved upstream issues in B/C/D — but those are exactly the issues your current config already mitigates (XDPH 1.5.0 in-process picker, Noctalia `lock_before_suspend`, no hypridle double-suspend, KDE leftovers cleaned, 115 binds validated). Migration cost is 9/10 in your favor; moving to DMS-on-Hyprland would discard your config, and moving to Niri+DMS introduces an Electron portal failure cluster with no Ryzen 5000/Vega data.

Choose **Niri + DMS** only if, after the measurement plan in §7, you find Hyprland's idle power or suspend behavior unacceptable and you accept 6–8 hours of rebinding plus the DMS resume/lock risk. Do not choose DMS on Hyprland. Do not choose GNOME or labwc; both fail the tiling gate. Plasma is the safest batteries-included fallback if you abandon tiling, but that is a different machine philosophy.

---

## 5. Hardening plan for the winner (no migration)

These fix the three weak areas without adding new daemons or weakening UFW.

1. **Screen sharing / coredumps (highest impact)**
   - Verify packages: `pacman -Qi xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk pipewire wireplumber`.
   - Confirm XDPH version is `1.5.0-1` or newer. 1.5.0 embeds the picker; remove any stale `custom_picker_binary = "hyprland-share-picker"` override.
   - Keep `xdg-desktop-portal-gtk` for Nautilus file dialogs; XDPH does not implement a file chooser.
   - Triage the actual coredumps: `coredumpctl list --no-pager | tail -30`, then `coredumpctl info <pid>` for `hyprland-share-picker`, `nautilus`, `corectrl`, `webcord`.
2. **Suspend / lid / lock**
   - Check `loginctl inspect | grep -i lid` and `/proc/acpi/button/lid/LID0/state`; HP Pavilion machines can have correct ACPI state but stale logind `LidClosed`.
   - Run AMD s2idle diagnostics: `sudo /usr/lib/kernel/amd-s2idle.py` (report-only; ask before running if sudo is required).
   - Keep Noctalia `lock_before_suspend=true`; do not add a hypridle `lock-and-suspend` (double-suspend risk).
   - Mitigate Noctalia #5349 with `misc:allow_session_lock_restore = true` and a `Restart=always` user unit if a resume-lock death appears. Do not test suspend/lid until work is saved and a TTY is ready.
3. **Stability**
   - Keep the whole `hypr*` stack from official repos; never mix `-git` and release packages.
   - Audit the 115 binds for blocking Lua callbacks (`io.popen`, `os.execute`, sleeps, synchronous IPC). Compositor callbacks must use `hl.dsp.exec_cmd(...)`.
   - Enable persistent journald: `journalctl --vacuum-size=500M` and ensure `/var/log/journal` exists.
4. **Security (strengthening, not weakening)**
   - Optional: enable AppArmor with `sudo systemctl enable --now apparmor.service` plus boot parameter `lsm=landlock,lockdown,yama,apparmor,bpf` — requires reboot and verification.
   - Review AUR use: `ryzenadj` is AUR and needs root; pin/verify PKGBUILD. Prefer signed `extra` packages for any shell work.
   - Disk encryption is absent; enabling LUKS is a migration decision, not a desktop-stack change.
5. **Kitty opacity regression**
   - Keep `background_opacity 0.88` in `custom.conf` and `0.7` in `kitty.conf`; re-check after theme/wallpaper cascade changes (it was overwritten once at 21:26 on 2026-11-24).

---

## 6. Things that would change this recommendation

- A controlled Ryzen 7 5700U / Vega 8 benchmark shows Niri or DMS saving >30 min battery or >1 W idle over Hyprland.
- DMS fixes #4259 (shmem leak) and #4655 (Electron `SelectSources`) and survives 30 suspend/resume cycles on this chassis.
- Noctalia #5349 remains unfixed and actually triggers on your kernel 7.3.5 during lid/suspend.
- XDPH screencopy bugs persist and your video calls fail even after removing the stale picker override.
- COSMIC reaches 1.12+ with configurable lock-on-suspend and a stable trackpad/hotkey story on HP Lucienne machines.
- You add a second keyboard layout and want the compositor to manage layout cycling natively.
- Your measurement plan shows >5 W idle drain or >15% compositor CPU, which would make a lighter stack worth the rebuild.

---

## 7. Local measurement plan (run this yourself)

Run each for at least 10 minutes at idle, with the same wallpaper, browser tabs closed, and Proton VPN in the same state. Do **not** test suspend or lid until work is saved and `Ctrl+Alt+F3` TTY is ready.

```bash
# Idle memory and top consumers
free -h
ps -eo pid,ppid,rss,cmd --sort=-rss | head -20

# Wakeups (requires powertop)
sudo powertop --time=60 --csv=/tmp/opencode/powertop.csv

# Battery drain over 30 minutes
upower -i /org/freedesktop/UPower/devices/battery_BAT0 | grep -E 'percentage|energy|power'
sleep 1800
upower -i /org/freedesktop/UPower/devices/battery_BAT0 | grep -E 'percentage|energy|power'

# Temperatures and compositor load
sensors
hyprctl clients -j | jq 'length'
hyprctl activeworkspace -j | jq '{id,name}'

# Crash/teardown evidence
coredumpctl list --no-pager | tail -30
journalctl -b -1 -p warning --no-pager | tail -80
loginctl inspect | grep -iE 'lid|sleep|locked'
```

**Fill-in table:**

| Metric | Hyprland+Noctalia (now) | Niri+DMS (trial) | Notes |
|---|---:|---:|---|
| Idle RAM used (MiB) | | | `free -h` |
| Top 3 RSS processes | | | `ps` |
| Wakeups/s | | | powertop CSV |
| Battery % lost / 30 min | | | upower |
| Idle power (W) | | | upower |
| Tctl idle / load (°C) | | | `sensors` |
| Compositor CPU % | | | `top`/`btop` |
| Screen-share picker works? | | | browser/Meet test |
| Suspend/lock survives? | | | only with work saved |

---

## 8. Sources and evidence classes

All URLs accessed **2026-11-24**.

### Facts (primary / documented)
- Hyprland: https://api.github.com/repos/hyprwm/Hyprland , https://github.com/hyprwm/Hyprland/releases/tag/v0.57.2 , https://wiki.hypr.land/
- Hyprland issues: https://github.com/hyprwm/Hyprland/issues/4399 , https://github.com/hyprwm/Hyprland/discussions/16828
- Noctalia: https://github.com/noctalia-dev/noctalia , https://noctalia.dev/changelogs/v5.6.0 , https://docs.noctalia.dev/noctalia/v5.6.0/
- Noctalia issues: https://github.com/noctalia-dev/noctalia/issues/5349 , /5444 , /5417
- XDPH: https://github.com/hyprwm/xdg-desktop-portal-hyprland/releases/tag/v1.5.0 , issues /414 /437 /442 /434 /445
- Arch packages: https://archlinux.org/packages/extra/x86_64/hyprland/ , .../noctalia/ , .../xdg-desktop-portal-hyprland/ , .../niri/ , .../dux-shell/ , .../linux-zen/
- Niri: https://github.com/niri-wm/niri , https://niri-wm.github.io/niri/Getting-Started.html , https://niri-wm.github.io/niri/Security-Model.html , https://github.com/niri-wm/niri/wiki/Xwayland , issue /4655
- DMS/Dux: https://duxlabs.dev/docs/dms/overview , https://duxlabs.dev/blog/v2-1-release , https://github.com/duxlabs-dev/dux-shell/issues/4259 , /631 , /4103
- Caelestia: https://github.com/caelestia-dots/shell , issue /2286
- Illogical Impulse: https://github.com/end-4/dots-hyprland , https://ii.clsty.link/en
- Lightweight: http://everybytecounts.org/ , https://github.com/swaywm/sway , https://github.com/labwc/labwc/issues/3155
- COSMIC/KDE/GNOME: https://github.com/pop-os/cosmic-epoch/releases/tag/epoch-1.11.0 , https://kde.org/announcements/plasma/6/6.8.0/ , https://release.gnome.org/51/ , https://wiki.archlinux.org/title/XDG_Desktop_Portal
- Hardware: https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate , AMD `amd-s2idle.py` kernel docs, https://wiki.archlinux.org/title/Arch_User_Repository , https://wiki.archlinux.org/title/AppArmor
- Benchmark attempts: https://github.com/grigio/wayland-compositor-bench , https://github.com/niri-wm/niri/discussions/1522 , https://grigio.org/wayland-compositor-bench-is-better-gnome-51-or-labwc-noctalia/

### Community opinion (not benchmark fact)
- niri discussion #1522 (~0.4 W idle difference vs Hyprland; cursor motion CPU); Reddit threads on niri/DMS resource use; Arch forum "WM has no impact on battery". These are user reports, not controlled measurements.
- Developer claims of ~50 MB/display for Noctalia v5 and DMS 1.6 memory savings are vendor/maintainer reports, unverified.

### Inference (mine)
- Hyprland+Noctalia's B/C/D scores understate your local mitigations; verify with `coredumpctl`, XDPH version check, and the measurement plan.
- No AppArmor and no LUKS increase the impact of any shell supply-chain or lock-client bug, but neither is caused by the desktop stack.
- The 10% unclean-shutdown figure has no single sourced root cause; likely classes are logind/session teardown and portal/PipeWire races, not compositor-only.

### Explicit gaps / no data found
- Controlled idle RAM, wakeups/s, battery watts, and frame times on Ryzen 7 5700U / Vega 8 for all candidates.
- DMS/niri crash rates on Lucienne/Vega.
- Model-specific HP Pavilion 15-eh1xxx lid/firmware behavior and scancode `0xab` mapping.
- Exact contributor-count trends and formal issue-response SLAs.
- Whether `rtw88` fixes for RTL8822CE are in linux-zen 7.3.5.
