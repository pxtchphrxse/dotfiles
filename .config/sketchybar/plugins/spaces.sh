#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"

# Each space.$sid item runs this when aerospace_workspace_change fires.
# FOCUSED_WORKSPACE is provided by AeroSpace's exec-on-workspace-change callback.
SID="$1"

if [ "$FOCUSED_WORKSPACE" = "$SID" ]; then
	sketchybar --set "$NAME" \
		label.color=$WHITE \
		label.background.color=$SURFACE_ALT \
		label.background.corner_radius=4 \
		label.background.height=20 \
		label.background.drawing=on
else
	sketchybar --set "$NAME" \
		label.color=$DIM \
		label.background.drawing=off
fi
