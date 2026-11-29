#!/usr/bin/env bash
# nmtui's main menu in its own Ghostty window, using the Slate palette.
# newt only knows colour names, so the names are redefined for this window:
#   black = background, lightgray = text, gray = muted,
#   brown = selection highlight, blue = accent
export NEWT_COLORS='
root=lightgray,black
window=lightgray,black
border=gray,black
shadow=black,black
title=blue,black
label=lightgray,black
textbox=lightgray,black
acttextbox=lightgray,brown
listbox=lightgray,black
actlistbox=lightgray,black
sellistbox=lightgray,black
actsellistbox=lightgray,brown
button=lightgray,brown
actbutton=lightgray,brown
compactbutton=lightgray,black
checkbox=lightgray,black
actcheckbox=lightgray,brown
entry=lightgray,black
disentry=gray,black
helpline=gray,black
roottext=gray,black
'
exec ghostty \
  --title=wifi-menu \
  --background='#16181d' --foreground='#c5c9d1' --cursor-color='#8a9bb8' \
  --palette='0=#16181d' --palette='3=#2f343e' --palette='4=#8a9bb8' \
  --palette='7=#c5c9d1' --palette='8=#565f6e' \
  -e nmtui
