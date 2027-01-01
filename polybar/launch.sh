#!/usr/bin/env bash
set -u

CONFIG="$HOME/.config/polybar/config.ini"

# close any running bars and wait until they have exited (at most 5 s),
# so the new bars don't start next to the old ones
pkill -u "$UID" -x polybar
for _ in $(seq 1 50); do
  pgrep -u "$UID" -x polybar >/dev/null || break
  sleep 0.1
done
# a bar that ignored the request gets killed outright (does nothing otherwise)
pkill -9 -u "$UID" -x polybar

# the bars log here
mkdir -p "$HOME/.cache"

# one bar per connected monitor, whatever port it's on:
# the primary monitor gets "main" (with the tray), every other one "secondary".
# polybar --list-monitors prints lines like "eDP: 1920x1200+0+651 (primary)".
monitors=$(polybar --list-monitors)
primary=$(grep '(primary)' <<< "$monitors" | cut -d: -f1)
# no monitor marked primary: give the tray to the first one
[[ -z $primary ]] && primary=$(head -n 1 <<< "$monitors" | cut -d: -f1)

for monitor in $(cut -d: -f1 <<< "$monitors"); do
  if [[ $monitor == "$primary" ]]; then bar=main; else bar=secondary; fi
  MONITOR=$monitor polybar --reload --config="$CONFIG" "$bar" \
    >>"$HOME/.cache/polybar-$monitor.log" 2>&1 &
  disown
done
