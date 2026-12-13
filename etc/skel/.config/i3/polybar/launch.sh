#!/usr/bin/env bash
# launch.sh: (re)start polybar for the i3 session, one bar per monitor.
# Run by `exec_always` in ../config once polybar is turned on there (Kiro TWM Tweak Tool, Ctrl+Alt+H > Theme).

CONFIG=~/.config/i3/polybar/config.ini
# Per-user log: a shared /tmp file is owned by whoever logged in first, and the
# redirect then fails for everyone else, so their polybar never starts.
LOG=${XDG_RUNTIME_DIR:-/tmp}/polybar-i3.log

polybar-msg cmd quit >/dev/null 2>&1
killall -q polybar
# Only our own bars: another logged-in user's polybar would keep this loop waiting forever.
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.2; done

while read -r name _; do
    MONITOR=${name%:} polybar --reload -c "$CONFIG" main >>"$LOG" 2>&1 &
done < <(polybar --list-monitors)
