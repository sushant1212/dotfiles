#!/usr/bin/env bash
# Close only blueman's tray icon helper after login; blueman-applet keeps
# running for pairing requests. Gives up after 30 seconds.
for _ in $(seq 1 60); do
  pkill -u "$UID" -f '[b]in/blueman-tray' && exit 0
  sleep 0.5
done
