#!/bin/sh
# Calendar popup for the polybar date module. Click once to open, again to close.
# Polybar passes $MONITOR (set in launch.sh) to click commands, so the popup
# opens centred under the clock on whichever bar was clicked.

BAR_HEIGHT=54   # bar offset (8) + height (38) + breathing room
YAD_WIDTH=300
YAD_HEIGHT=250
CSS="$(dirname "$(readlink -f "$0")")/calendar.css"

case "$1" in
--popup)
    if pkill -f '^yad --calendar'; then
        exit 0
    fi

    mon="${MONITOR:-$(xrandr --query | awk '/ connected primary/{print $1}')}"
    geom=$(xrandr --query | awk -v m="$mon" '$1==m && / connected/{for(i=3;i<=NF;i++) if($i ~ /^[0-9]+x[0-9]+\+/){print $i; exit}}')
    # geom looks like 2560x1440+0+0
    w=${geom%%x*}; rest=${geom#*+}; x=${rest%+*}; y=${rest#*+}
    pos_x=$((x + w / 2 - YAD_WIDTH / 2))
    pos_y=$((y + BAR_HEIGHT))

    # LC_TIME is mk_MK system-wide; en_GB gives English names with Monday-first weeks
    LC_ALL=en_GB.UTF-8 yad --calendar --undecorated --fixed --close-on-unfocus --no-buttons \
        --width="$YAD_WIDTH" --height="$YAD_HEIGHT" --posx="$pos_x" --posy="$pos_y" \
        --title="yad-calendar" --borders=12 --css="$CSS" >/dev/null 2>&1 &
    ;;
*)
    date +"%a %Y-%m-%d %H:%M"
    ;;
esac
