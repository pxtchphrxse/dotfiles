#!/usr/bin/env sh

sketchybar \
	--add item volume right \
	--set volume \
		updates=on \
		update_freq=10 \
		script="$PLUGIN_DIR/volume.sh" \
		icon.font="$FONT:Bold:14.0" \
		icon.color=$MAGENTA \
		icon.padding_left=0 \
		icon.padding_right=4 \
		label.font="$FONT:Semibold:12.0" \
		label.color=$WHITE \
		label.padding_left=0 \
		label.padding_right=6 \
		background.padding_left=6 \
		background.padding_right=6 \
	--subscribe volume volume_change system_woke
