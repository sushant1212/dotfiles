#!/usr/bin/env bash
# Bluetooth status icon for polybar: off, connected, or on.
if ! timeout 2 bluetoothctl show | grep -q 'Powered: yes'; then
  printf '\U000F00B2\n'
elif timeout 2 bluetoothctl devices Connected | grep -q '^Device'; then
  printf '\U000F00B1\n'
else
  printf '\U000F00AF\n'
fi
