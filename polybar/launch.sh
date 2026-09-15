#!/usr/bin/env bash
set -u

CONFIG="$HOME/.config/polybar/config.ini"

pkill -u "$UID" -x polybar >/dev/null 2>&1

for _ in $(seq 1 50); do
  pgrep -u "$UID" -x polybar >/dev/null 2>&1 || break
  sleep 0.1
done

if pgrep -u "$UID" -x polybar >/dev/null 2>&1; then
  pkill -u "$UID" -9 -x polybar >/dev/null 2>&1
  sleep 0.3
fi

sleep 0.5
rm -f /tmp/polybar_mqueue.* 2>/dev/null

mkdir -p "$HOME/.cache"

polybar --reload --config="$CONFIG" main \
  >>"$HOME/.cache/polybar-main.log" 2>&1 &
disown

polybar --reload --config="$CONFIG" secondary \
  >>"$HOME/.cache/polybar-secondary.log" 2>&1 &
disown
