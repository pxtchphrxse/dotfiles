#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

BATTERY_STATUS=$(pmset -g batt)
BATT_PERCENT=$(printf '%s\n' "$BATTERY_STATUS" | grep -Eo "[0-9]+%" | cut -d% -f1)
ON_ADAPTER=$(printf '%s\n' "$BATTERY_STATUS" | grep 'AC Power')
NOT_CHARGING=$(printf '%s\n' "$BATTERY_STATUS" | grep 'not charging')

COLOR=$WHITE
BATTERY_100=􀛨
BATTERY_75=􀺸
BATTERY_50=􀺶
BATTERY_25=􀛩
BATTERY_0=􀛪
BATTERY_CHARGING=􀢋
POWER_ADAPTER=󰚥

case ${BATT_PERCENT} in
    9[0-9]|100) ICON=$BATTERY_100 ;;
    [6-8][0-9]) ICON=$BATTERY_75 ;;
    [3-5][0-9]) ICON=$BATTERY_50 ;;
    [1-2][0-9]) ICON=$BATTERY_25; COLOR=$ORANGE ;;
    *) ICON=$BATTERY_0; COLOR=$RED
esac

if [ -n "$ON_ADAPTER" ]; then
    if [ -n "$NOT_CHARGING" ]; then
        # AlDente hold mode: connected to power without charging.
        ICON=$POWER_ADAPTER
        COLOR=$BLUE
    else
        ICON=$BATTERY_CHARGING
        COLOR=$GREEN
    fi
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR"
sketchybar --set "$NAME" label="${BATT_PERCENT}%"
