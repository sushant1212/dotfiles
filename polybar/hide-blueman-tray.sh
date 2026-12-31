#!/usr/bin/env bash
# Close only blueman's tray icon helper after login; blueman-applet keeps
# running for pairing requests. Blueman can start the helper more than once
# while logging in, so keep closing it for 30 seconds, then exit.
for _ in $(seq 1 60); do
  pkill -u "$UID" -f '[b]in/blueman-tray'
  sleep 0.5
done
