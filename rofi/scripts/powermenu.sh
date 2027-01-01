#!/usr/bin/env bash
# Power menu (Mod+Shift+e). Icons are Font Awesome glyphs from the Nerd Font:
# lock U+F023, sign-out U+F08B, moon U+F186, rotate-right U+F01E, power-off U+F011

lock=" Lock"
logout=" Logout"
suspend=" Suspend"
reboot=" Reboot"
shutdown=" Shutdown"

options="$lock\n$logout\n$suspend\n$reboot\n$shutdown"

chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power" -theme-str 'window {width: 20%;}')

case "$chosen" in
    "$lock")
        ~/.config/i3/lock.sh
        ;;
    "$logout")
        i3-msg exit
        ;;
    "$suspend")
        systemctl suspend
        ;;
    "$reboot")
        systemctl reboot
        ;;
    "$shutdown")
        systemctl poweroff
        ;;
esac
