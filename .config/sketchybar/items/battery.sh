#!/usr/bin/env sh

sketchybar -m --add item battery right \
	--set battery update_freq=10 \
	script="$PLUGIN_DIR/power.sh" \
	icon=􀛨 \
	icon.color=$GREEN \
	label.color=$WHITE \
	label.font="$FONT:Semibold:12.0" \
	icon.padding_left=0 \
	label.padding_left=4 \
	background.padding_left=8 \
	background.padding_right=6 \
	--subscribe battery power_source_change system_woke
