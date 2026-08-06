#!/usr/bin/env sh

sketchybar \
    --add event keyboard_layout_changed AppleSelectedInputSourcesChangedNotification \
    --add item layout right \
    --set layout \
    updates=on \
    script="$PLUGIN_DIR/im-select.sh" \
    label.color=$WHITE \
    label.font="$FONT:Semibold:12.0" \
    background.padding_left=6 \
    background.padding_right=6 \
    label.padding_left=0 \
    icon="󰙩" \
    icon.font.size=14.0 \
    icon.color=$YELLOW \
    icon.padding_left=0 \
    icon.padding_right=4 \
    --subscribe layout keyboard_layout_changed
