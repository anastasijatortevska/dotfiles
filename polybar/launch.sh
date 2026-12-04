#!/usr/bin/env sh

# Terminate already running bar instances
killall -q polybar

# Wait until the processes have been shut down; tray bars sometimes ignore
# SIGTERM, so force them after ~3s instead of waiting forever
for _ in 1 2 3; do pgrep -u $UID -x polybar >/dev/null || break; sleep 1; done
pgrep -u $UID -x polybar >/dev/null && killall -q -9 polybar
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.2; done

MONITORS=$(xrandr --query | grep " connected" | cut -d" " -f1)

for MONITOR in $MONITORS; do
    if [ "$MONITOR" = "eDP-1" ]; then prefix=laptop; else prefix=monitor; fi
    for part in left center right; do
        MONITOR="$MONITOR" polybar --reload "$prefix-$part" &
    done
done

echo "Bars launched..."
