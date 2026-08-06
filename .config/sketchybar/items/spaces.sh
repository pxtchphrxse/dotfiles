#!/usr/bin/env sh

# Aerospace workspace indicators. Minimal One Dark styling.
# Each space is a small pill that highlights when focused.

# Discover all workspaces (respects the user's bindings and persistent-workspaces).
WORKSPACES=$(aerospace list-workspaces --all 2>/dev/null)

for sid in $WORKSPACES; do
	sketchybar --add item "space.$sid" left \
		--set "space.$sid" \
		icon.drawing=off \
		label="$sid" \
		label.font="$FONT:Semibold:12.0" \
		label.color=$DIM \
		label.padding_left=8 \
		label.padding_right=8 \
		label.background.drawing=off \
		background.padding_left=2 \
		background.padding_right=2 \
		background.drawing=off \
		script="$PLUGIN_DIR/spaces.sh $sid" \
		click_script="aerospace workspace $sid" \
		--subscribe "space.$sid" aerospace_workspace_change
done
