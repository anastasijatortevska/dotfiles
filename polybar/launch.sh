#!/usr/bin/env sh

# Terminate already running bar instances
killall -q polybar

# Wait until the processes have been shut down
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

MONITORS=$(xrandr --query | grep " connected" | cut -d" " -f1)

for MONITOR in $MONITORS; do
    if [[ "$MONITOR" == "eDP-1" ]]; then
        MONITOR="$MONITOR" polybar --reload laptop &
    else
        MONITOR="$MONITOR" polybar --reload monitor &
    fi
done

# Launch bar1 and bar2
polybar monitor &
polybar laptop &

echo "Bars launched..."

