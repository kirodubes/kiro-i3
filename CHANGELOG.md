# Changelog

## 2026.12.26

### Super + Ctrl + Shift + V: Virtual Machine Tweak Tool

- **What Changed:** Super + Ctrl + Shift + V opens the Virtual Machine Tweak Tool (Erik), next to G for the Gaming Tweak Tool, the same key on every Kiro
  desktop. With Virtual Machine Tweak Tool Premium installed it opens Premium.
- **Technical Details:** the key was free here. New users get it; existing users keep their own configuration.
- **Files Modified:** `config`, `keybindings.txt`, `CHANGELOG.md`

## 2026.12.23

### What Changed
- **The volume icon in the tray is now pasystray; volctl and snixembed are gone.** volctl 1.x could only show its icon
  through snixembed, and snixembed crashed after some hours, which took the icon away until the next login.
  Scroll on the icon changes the volume, a right click opens the menu. An existing home folder keeps its old start
  lines: refresh the config with `skell` to get the new icon.

### Technical Details
- The start block waits up to 10 s until PipeWire's default sink is in the sink list. pasystray never repaints its
  icon when it only learns the default sink later, so starting too early left its blue "not connected" logo.
- The `exec … sh -c '…; exec pasystray -S'` form is the one the Startup apps page of
  the TWM tool Premium reads.
- kiro-system-files hides the XDG autostart entry pasystray ships (second icon in XFCE, early start in leftwm).
- The package now depends on `pasystray` and `libpulse` (`pactl`).

### Files Modified
- `etc/skel/.config/i3/config`

## 2026.12.20

### What Changed
- **Super+Ctrl+Shift+G opens the Gaming Tweak Tool.** The key runs `gaming-tweak-tool`; when the paid Premium is installed the same command opens Premium. It sits next to Super+Ctrl+S (kiro-keybindings) and is listed in the keybindings cheatsheet.

### Technical Details
- Added in the same syntax as the existing `kiro-keybindings` (Super+Ctrl+S) binding, directly after it; no existing Super+Ctrl+Shift+G binding was present. Cheatsheet line: `super + ctrl + shift + g  gaming-tweak-tool (Steam, GameMode, game tweaks)`.

### Files Modified
- `etc/skel/.config/i3/config`, `etc/skel/.config/i3/keybindings.txt`

## 2026.12.17

### What Changed
- **Super+W opens your default browser again** (found in the KiroTux i3 v26.12.17 release test on Q): the key ran
  `exo-open --launch webbrowser`, whose helper files come with xfce4-settings, which the KiroTux X11 ISOs don't
  ship, so it showed "Could not find fallback webbrowser application". It now starts the default browser
  (Firefox on the ISO) and falls back to firefox.

### Technical Details
- `bindsym $mod+w exec --no-startup-id gtk-launch "$(xdg-settings get default-web-browser)" || firefox;focus`:
  gtk-launch (gtk3) and xdg-settings (xdg-utils) are on every Kiro install; i3 hands the line to `sh -c`.
- keybindings.txt line updated in the same commit.

### Files Modified
- `etc/skel/.config/i3/config`, `etc/skel/.config/i3/keybindings.txt`, `CHANGELOG.md`

## 2026.12.13

### What Changed
- **Own polybar for i3** in `~/.config/i3/polybar/` (Erik: "do the i3 polybar folder", "strip polybar from anything
  not useful on i3"), the way herbstluftwm keeps its bar in its own folder. Off by default: i3bar stays the bar until
  Kiro TWM Tweak Tool Premium (Ctrl+Alt+H > Theme > Use polybar instead of i3bar) turns it on (the free tool shows
  that switch greyed out, Erik: polybar is premium); it also copies this folder for users whose i3 config is older.
- Removed `config-polybar`, an old ArcoLinux i3 config that only ATT's former Themer swapped in.
- **i3 colour themes renamed from arcolinux-… to kiro-…** (Erik: "lets change them to kiro-.."): the 21
  `kiro-<name>.theme` files and their `Theme name : Kiro <Name>` lines ("ArcoLinux Pinky from ArcoLinux
  Coritani" became "Kiro Pinky"). Existing users keep their arcolinux-* files; Kiro TWM Tweak Tool still
  recognises those and shows their pictures.
- **Screen drawn fully after a resolution change at login.** With a saved layout bigger than the default
  (1920x1080 on a 1280x800 VM), only the old 1280x800 corner was drawn after login: the rest black, i3bar
  included. The compositor now starts after the saved layout.

### Technical Details
- `polybar/config.ini` (182 lines) is kiro-polybar's `mainbar-i3` renamed `main` with only the modules it shows
  (menu, i3, xwindow, kernel, memory2, cpu2, date, tray) and `[global/wm]`, `[settings]`, `[colors]`; the 26 other
  bars, the unused modules and the comments are gone. The menu opens rofi with `scripts/rofi/launcher2.rasi` (+ its
  `colors.rasi`), now under the i3 folder.
- `polybar/launch.sh`: one bar per monitor (`polybar --list-monitors`, `MONITOR=`), quits running bars of this user
  first, logs to `$XDG_RUNTIME_DIR/polybar-i3.log`; same shape as kiro-hlwm's (bash template exclusion added in
  Kiro-HQ TEMPLATE_EXCLUSIONS.md: run by the WM, failing `killall` is normal).
- `config`: the commented polybar line points at `~/.config/i3/polybar/launch.sh`.
- Recipe: optdepends `polybar`, `ttf-font-awesome` (bar icons).
- Tested on the kirotux-i3 VM with an i3 config from before this change: the TWM tool copied the folder, repointed
  the line, the bar showed every module, the menu opened rofi, switching back gave i3bar.
- Theme rename: `git mv` of the 21 files, `Theme name : ArcoLinux ` → `Theme name : Kiro ` in them and in the
  two blocks of `config`. Nothing else in kiro-i3 names the files. Tested on the kirotux-i3 VM: a new user's
  setup (nested test from /etc/skel) on kiro-mind/kiro-default, an older setup still on arcolinux-noclue.
- `config`: `exec_always … sh -c 'f=…/.screenlayout/$(whoami).sh; [ -f "$f" ] && sh "$f"; exec fastcompmgr -c'`
  instead of a bare `fastcompmgr -c` that ran next to the layout `exec` and raced it (the other Kiro X11 TWMs
  already start it after the layout in their autostart scripts; checked). Tested on the kirotux-i3 VM: reboot
  with a 1920x1080 layout comes up fully drawn.

### Files Modified
- etc/skel/.config/i3/polybar/ (new: config.ini, launch.sh, scripts/rofi/launcher2.rasi, scripts/rofi/colors.rasi)
- etc/skel/.config/i3/config
- etc/skel/.config/i3/arcolinux-*.theme → kiro-*.theme (21)
- etc/skel/.config/i3/config-polybar (removed)
- CHANGELOG.md
- ~/KIRO-PKG-BUILD-APPS/<recipe>/PKGBUILD (optdepends)

## 2026.12.11

### What Changed
- Brightness keys use `brightnessctl -c backlight` instead of `xbacklight`, which no Kiro package installs; media keys need `playerctl`. The package recipe now depends on both.

### Technical Details
- `config` and `config-polybar`: XF86MonBrightnessUp/Down → `brightnessctl -c backlight set +10%` / `10%-` (+20% / 20%- in config-polybar, as before); keybindings.txt names brightnessctl. Recipe: `playerctl`, `brightnessctl` added to depends. Same fix as kiro-awesome (23f0793).

### Files Modified
- `etc/skel/.config/i3/config`, `etc/skel/.config/i3/config-polybar`, `etc/skel/.config/i3/keybindings.txt`

## 2026.12.10

### What Changed
- **Ctrl+Alt+H opens the Kiro TWM Tweak Tool** (resolution, wallpaper, and i3's colour theme, gaps and border
  width), in `config` and in the polybar variant `config-polybar`; `keybindings.txt` lists it. The same change is in
  the twin kiro-i3-nemesis.
- **The installer starts by itself on the live ISO.** A i3-only ISO built with KIB has no XFCE to launch
  Calamares, so the live session had nothing to install with. The session now starts it, the same way ohmychadwm
  and kiro-chadwm do.
  The same change is in the twin kiro-i3-nemesis, so a later promotion keeps it.
- Removed the floating window rule for `Arcolinux-calamares-tool.py`, an ArcoLinux tool Kiro never ships.

### Technical Details
- `control+mod1+h` was free. The tool switches themes the way ATT's Themer does (the `##START/STOP THEMING`
  blocks from the `*.theme` files), so both tools keep agreeing. Users who already have `~/.config/i3` keep their
  own config and add the bind themselves or start the tool from the menu.
- Right after the polkit agent: `[ -d /run/archiso/bootmnt ] && ! pgrep -x calamares >/dev/null && calamares_polkit -d -style kvantum`.
  The bootmnt folder exists only in the live session, so on an installed system the line does nothing; nothing has
  to remove it after the install. After the polkit agent, because `calamares_polkit` asks for the password through
  pkexec. The `pgrep` guard keeps a reload of the autostart from opening a second installer.
- Existing users keep their own config (skel is copied once): only new users and fresh installs get the line.

### Files Modified
- `etc/skel/.config/i3/config`
- `etc/skel/.config/i3/config-polybar`
- `etc/skel/.config/i3/keybindings.txt`

## 2026.12.08

### What Changed
- **Own "Kiro I3" login entry.** It creates the config folder at login when it is missing (a desktop installed after the user was made never got it from skel), and the plain upstream entry is hidden by a pacman hook.
- Volume tray icon: volctl (with snixembed).
- Polybar config: super+F9 opens virt-manager, ctrl+alt+c opens chromium.
- i3-wm, i3status and feh are now dependencies, so the login works however the package was installed.

### Technical Details
- Promoted from the testing twin kiro-i3-nemesis (476fae5): its tested files copied in, not merged, so the twin's docs and package name stay there.
- Recipe (KIRO-PKG-BUILD-APPS): the runtime `depends` and the hide step in `readme.install`.
- Tested on the twin on picard and riker (logins as new and existing users, break test, ATT install test 2026-12-08).

### Files Modified
- `etc/skel/.config/i3/config`
- `etc/skel/.config/i3/config-polybar`
- `usr/bin/kiro-i3-hide-upstream-session`
- `usr/bin/kiro-i3-session`
- `usr/share/libalpm/hooks/kiro-i3-hide-upstream-session.hook`
- `usr/share/xsessions/kiro-i3.desktop`

## 2026.10.22

### Power menu key calls kiro-powermenu

**What Changed.** Super+Shift+X now runs `kiro-powermenu` instead of the old name `edu-powermenu`, and the keybindings cheatsheet says so. The polybar variant's `config-polybar` still called `arcolinux-powermenu`, which no package provides any more, so Super+Shift+X did nothing there; it now runs `kiro-powermenu` too. The package now depends on `kiro-powermenu`, so the menu is always installed with this desktop.

**Technical Details.** Plain rename of the command. `kiro-powermenu` still ships `edu-powermenu` as a second command, so configs users already have in `~/.config` keep working.

**Files Modified.** `etc/skel/.config/i3/keybindings.txt`, `etc/skel/.config/i3/config-polybar`, `etc/skel/.config/i3/config`

## 2026.10.19

### What Changed
- Added the new ohmychadwm keybindings (added to ohmychadwm today) so they work the same here:
  - Super+Ctrl+L locks the screen
  - Super+Ctrl+A opens pavucontrol
  - Super+Ctrl+Shift+A opens an AI agent (`alacritty -e claude`); Claude Code is not part of Kiro, so without it the terminal closes straight away
  - Super+Shift+F opens thunar
  - Super+Shift+B opens vivaldi
  - Super+Shift+N opens code
  - Super+Shift+M opens spotify
  - XF86AudioMicMute mutes the microphone
  - Alt+volume keys change the volume by 1%
- Left out because the key already does something else here: Super+K (focus down (`$down` is k)).

### Technical Details
- Propagated with `kiro-update-keybindings.py`, then checked by hand: the engine does not expand sxhkd `{h,j,k,l}` braces, i3 `$down`-style variables, or the WM-native configs, so it proposed some keys that were already taken.
- Super+W (close) and Super+Up/Down (focus) were not ported; they are window-manager actions, native per WM.
- `ctrl+alt+x` → `oma` was not ported: oma is ohmychadwm Appearance and only works there.
- The engine wanted to overwrite Super+Shift+B (`border toggle`) with vivaldi; kept border toggle.
- Added the new keys to the cheatsheet and bumped its Generated date.

### Files Modified
- `etc/skel/.config/i3/config`
- `etc/skel/.config/i3/keybindings.txt`

## 2026.10.18

### What Changed
- Hid the "i3 (with debug log)" entry on the SDDM login screen. i3-wm ships `i3-with-shmlog.desktop` next to `i3.desktop`; it runs the same i3 plus an in-memory debug log that only matters when filing an i3 bug report, so it looked like a duplicate session.

### Technical Details
- New `/usr/bin/kiro-i3-hide-sessions` appends `NoDisplay=true` (idempotent) — hidden, not removed, same as kiro-qtile and kiro-xfce. A pacman hook re-runs it whenever i3-wm installs or upgrades the file; `post_install`/`post_upgrade` run it too, because the hook does not fire when kiro-i3 is installed on a box that already has i3-wm.
- The PKGBUILD now also copies `usr/` into the package.

### Files Modified
- `usr/bin/kiro-i3-hide-sessions` (new)
- `usr/share/libalpm/hooks/kiro-i3-hide-sessions.hook` (new)
- `KIRO-PKG-BUILD-APPS/kiro-i3/PKGBUILD`, `readme.install`

## 2026.09.27

### What Changed
- Reworded the `keybindings.txt` header: dropped "DO NOT EDIT BY HAND" and the generator name, added a line telling users it lists the default bindings and they can edit it to match their own. A user changed a binding, expected the file to update itself, and went looking for a generator that isn't part of Kiro.

### Technical Details
- `Generated:` now carries only the date, so the kiro-keybindings HTML/PDF footer (which prints everything after `Generated:`) shows a clean date. The new line is a `#` comment, which both kiro-keybindings parsers skip. Bindings unchanged.

### Files Modified
- `etc/skel/.config/i3/keybindings.txt`

## 2026.09.11

### What Changed
- Fixed the i3 startup error banner "You have an error in your i3 config file! / Duplicate keybinding". Three keys were bound twice: `Super + e`, `Super + t` and `Super + v` each carried both an old i3 tiling command and the app-launcher propagated from ohmychadwm (June 2026). i3 silently let the last binding win, so the launchers worked and the tiling commands were dead — but i3 raised the error nag on every login.
- The launchers keep the plain keys (master wins for apps); the three tiling commands moved to Shift variants so the functionality is back instead of being dropped.

### Technical Details
- `Super + v` (split v) → `Super + Shift + v`, `Super + e` (layout toggle split) → `Super + Shift + s`, `Super + t` (border normal) → `Super + Shift + t`. All three targets were unbound; a full duplicate sweep over `bindsym` lines now comes back clean.
- `keybindings.txt` gained the three entries in section 4 (Layout & Tiling) — they had been dropped from the cheatsheet when the launchers took over the keys.

### Files Modified
- `etc/skel/.config/i3/config`
- `etc/skel/.config/i3/keybindings.txt`

## 2026.06.30

### What Changed
- Removed the `update-system` keybinding (`Ctrl + Alt + Shift + F1` and `Super + Ctrl + Shift + F1`). `update-system` is a personal maintenance script that had slipped into ohmychadwm and propagated across every Kiro environment; it is not part of the shipped desktop, so the binding is gone. The cheatsheet `keybindings.txt` was updated to match.
- Deleted the generated `keybindings.html` / `keybindings.pdf` cheatsheets — these will be regenerated by a different process.
- **Grouped the `super + F1`–`F12` app-launchers into one contiguous ascending block** in the cheatsheet (they were scattered among the other launchers), per the new ordering rule in `/kiro-create-keybindings`.
- **Guardrail against shipping generated cheatsheets:** added a `.gitignore` rule for `keybindings.html`/`keybindings.pdf` plus an `up.sh` commit-guard that aborts the push if either is ever tracked — they are generated on demand by the kiro-keybindings app, never committed.

### Technical Details
- Removed the two `# update-system` comment + `bindsym` pairs from `i3/config`.

### Files Modified
- `etc/skel/.config/i3/config`
- `etc/skel/.config/i3/keybindings.txt`
- `.gitignore`
- `up.sh`

### Files Removed
- `etc/skel/.config/i3/keybindings.html`
- `etc/skel/.config/i3/keybindings.pdf`

## 2026.06.08

### What Changed
- Rebound `Super + F9` from `lollypop` to `virt-manager`, matching the distro-wide change applied across all Kiro environments.

### Technical Details
- Edited the `bindsym $mod+F9` line in `i3/config` (comment + command) and regenerated the cheatsheet (`keybindings.txt` → `keybindings.html` + `keybindings.pdf` via `kiro-keybindings-html.py`).

### Files Modified
- `etc/skel/.config/i3/config`
- `etc/skel/.config/i3/keybindings.txt`
- `etc/skel/.config/i3/keybindings.html`
- `etc/skel/.config/i3/keybindings.pdf`

## 2026.06.02

### What Changed
- Cleaned the autostart/monitor regions of `etc/skel/.config/i3/config` per the canonical [TWM autostart standard](/home/erik/Insync/Kiro/Kiro-HQ/AUTOSTART_TEMPLATE.md) (native WMs get the light touch — structure left intact). No app behavior changed.
- Removed the dead `# exec --no-startup-id xrandr …` hardware preset wall under the monitor section (per-machine xrandr lives in `~/.screenlayout/<username>.sh`, which the canonical block already sources).
- Fixed a redundant double-`feh`: the config set `archlinux/arch-wallpaper.jpg` and then immediately overrode it with `kiro/kiro-wallpaper.jpg` — dropped the dead first line.
- Removed the broken cross-distro fallback `# feh … /usr/share/archlinux-tweak-tool/data/wallpaper/wallpaper.png` — that file does not exist (the real ATT file is `wallpaper.jpg`), so the hint was wrong as written.

### Files Modified
- etc/skel/.config/i3/config

## 2026.06.01

### What Changed
- Added a native i3 keybinding `super + ctrl + s` that launches **kiro-keybindings**, the new searchable Qt6/PySide6 keybindings cheatsheet (a cross-desktop Kiro feature). `super + ctrl + s` is the universal cheatsheet hotkey across all Kiro tiling window managers ("S" = Shortcuts; AZERTY-safe).

### Technical Details
- `config`: added `bindsym $mod+Ctrl+s exec --no-startup-id kiro-keybindings` near the rofi launcher binding. i3 has no sxhkd, so the binding is native.
- `keybindings.txt` fully regenerated by `/kiro-keybindings-all-twms`; the cheatsheet opener now appears under Applications & Launchers.

### Files Modified
- etc/skel/.config/i3/config
- etc/skel/.config/i3/keybindings.txt

## 2026.05.26

### What Changed
- Replaced picom with **fastcompmgr** as the compositor. Boot launch and the toggle now use fastcompmgr, and the compositor-toggle keybind moved to the unified `super + g` (was `ctrl + alt + o`).

### Technical Details
- `config` and `config-polybar`: `exec_always … picom --config ~/.config/i3/picom.conf` → `exec_always … fastcompmgr -c`; toggle `bindsym` changed from `control+mod1+o` to `$mod+g`.
- `scripts/picom-toggle.sh` renamed to `fastcompmgr-toggle.sh` (simple on/off toggle — fastcompmgr takes no config file).
- Deleted the now-unused `picom.conf`.

### Files Modified
- etc/skel/.config/i3/config
- etc/skel/.config/i3/config-polybar
- etc/skel/.config/i3/scripts/fastcompmgr-toggle.sh (created, replaces picom-toggle.sh)
- etc/skel/.config/i3/scripts/picom-toggle.sh (deleted)
- etc/skel/.config/i3/picom.conf (deleted)

## 2026.05.21

### What Changed
- Initial markdown scaffold added per the ecosystem MD-scaffold rule ([HQ/CLAUDE.md](/home/erik/Insync/Kiro/Kiro-HQ/CLAUDE.md#required-markdown-scaffold-every-repo)).
- Stubs created for `CHANGELOG.md`, `CLAUDE.md`, `IDEAS.md`, `TODO.md` (whichever were missing).
- README rewritten with real install/usage content (replaced earlier one-line stub) where applicable.

### Files Modified
- CHANGELOG.md (created)
- CLAUDE.md (created where missing)
- IDEAS.md (created where missing)
- TODO.md (created where missing)
- README.md (rewritten where it was a stub)
