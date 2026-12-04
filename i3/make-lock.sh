#!/bin/sh
# Build the i3lock image: wallpaper filled to the full X screen, blurred and darkened.
# i3lock does not scale images, so this is sized to the combined screen geometry.
set -e
dir="$(cd "$(dirname "$0")" && pwd)"
wall="${1:-$dir/../bgs/isle.jpg}"
geom=$(xdpyinfo | awk '/dimensions:/{print $2}')
w=${geom%x*}; h=${geom#*x}
tmp=$(mktemp --suffix=.png)
magick "$wall" -resize 1280x -blur 0x6 -fill '#172c38' -colorize 45% "$tmp"
# one copy per monitor, positioned by xrandr
args=""
for m in $(xrandr --query | grep ' connected' | grep -oE '[0-9]+x[0-9]+\+[0-9]+\+[0-9]+'); do
    size=${m%%+*}; off=${m#*+}; x=${off%+*}; y=${off#*+}
    args="$args ( $tmp -resize ${size}^ -gravity center -extent $size ) -gravity northwest -geometry +$x+$y -composite"
done
magick -size "${w}x${h}" -depth 8 xc:'#172c38' $args -depth 8 "$dir/lock.png"
rm -f "$tmp"
echo "wrote $dir/lock.png"
