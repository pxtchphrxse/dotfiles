#!/usr/bin/env sh

# The island itself: icon, slider, value/text — plus the invisible right-edge
# probe that hud_screen_width() measures against. Everything starts hidden;
# plugins/island.sh draws and animates it.

"$HUD_BIN" --add item hud.probe right \
	--set hud.probe \
	width=1 \
	icon.drawing=off \
	label.drawing=off \
	background.drawing=off

"$HUD_BIN" --add item hud.icon center \
	--set hud.icon \
	icon.font="$HUD_FONT:Bold:17.0" \
	icon.color="$HUD_TEXT" \
	icon.padding_left=16 \
	icon.padding_right=12 \
	label.drawing=off \
	y_offset="$HUD_ITEM_Y_OFFSET" \
	drawing=off \
	\
	--add slider hud.slider center "$HUD_SLIDER_WIDTH" \
	--set hud.slider \
	slider.percentage=0 \
	slider.highlight_color="$ACCENT" \
	slider.background.height=5 \
	slider.background.corner_radius=3 \
	slider.background.color="$HUD_TRACK" \
	slider.knob.drawing=off \
	y_offset="$HUD_ITEM_Y_OFFSET" \
	drawing=off \
	\
	--add item hud.label center \
	--set hud.label \
	icon.drawing=off \
	label.font="$HUD_FONT:Semibold:13.0" \
	label.color="$HUD_TEXT" \
	label.padding_left=12 \
	label.padding_right=16 \
	y_offset="$HUD_ITEM_Y_OFFSET" \
	drawing=off
