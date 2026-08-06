sketchybar \
	--add event toggle_mic \
	--add event mic_input_volume_change \
	--add item mic right \
	--set mic \
	icon.color=$YELLOW \
	icon="󰍬" \
	icon.font.size=14.0 \
	background.padding_left=6 \
	background.padding_right=6 \
	icon.padding_left=0 \
	updates=on \
	update_freq=10 \
	script="$PLUGIN_DIR/mic.sh" \
	--subscribe mic toggle_mic mic_input_volume_change volume_change mouse.clicked
