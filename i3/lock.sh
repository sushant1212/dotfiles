#!/usr/bin/env bash
# Lock the screen with the wallpaper behind it.
# i3lock needs one PNG the size of the whole X screen and cannot scale, so
# build one per monitor layout (fill-cropped on each monitor) and cache it.
# Extra arguments go to i3lock (xss-lock passes --nofork).
# "lock.sh --prepare" only builds the image, so the first real lock is instant.
WALL="$HOME/Pictures/Wallpapers/a_person_on_a_cliff.jpg"
CACHE="$HOME/.cache/lockscreen"
mkdir -p "$CACHE"

layout=$(xrandr --listmonitors | tail -n +2 | awk '{print $3}')
screen=$(xdpyinfo | awk '/dimensions:/{print $2}')
img="$CACHE/$(printf '%s %s %s' "$WALL" "$screen" "$layout" | md5sum | cut -c1-12).png"

if [[ ! -f $img || $WALL -nt $img ]]; then
  args=(-size "$screen" xc:'#16181d')
  # each line looks like 1920/302x1200/189+0+651
  while IFS= read -r geo; do
    w=${geo%%/*}; rest=${geo#*x}; h=${rest%%/*}
    pos=${geo#*+}; x=${pos%%+*}; y=${pos#*+}
    args+=( \( "$WALL" -resize "${w}x${h}^" -gravity center -extent "${w}x${h}" \)
            -gravity northwest -geometry "+${x}+${y}" -composite )
  done <<< "$layout"
  find "$CACHE" -name '*.png' -mtime +30 -delete   # drop images for old layouts
  convert "${args[@]}" -depth 8 "$img" || { rm -f "$img"; img=""; }
fi

[[ ${1:-} == --prepare ]] && exit 0

if [[ -n $img ]]; then
  exec i3lock -i "$img" -c 16181d "$@"
else
  exec i3lock -c 16181d "$@"   # fall back to plain Slate if the image failed
fi
