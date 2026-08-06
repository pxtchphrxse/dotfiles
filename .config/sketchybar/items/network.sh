#!/usr/bin/env sh

sketchybar \
	--add item network right \
	--set network \
		updates=on \
		update_freq=5 \
		script="$PLUGIN_DIR/network.sh" \
		icon.font="$FONT:Bold:14.0" \
		icon.color=$CYAN \
		icon.padding_left=0 \
		icon.padding_right=4 \
		label.font="$FONT:Semibold:12.0" \
		label.color=$WHITE \
		label.padding_left=0 \
		label.padding_right=6 \
		background.padding_left=6 \
		background.padding_right=6 \
	--subscribe network wifi_change system_woke
