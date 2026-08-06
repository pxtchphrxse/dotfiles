#!/usr/bin/env sh

sketchybar --add item calendar right \
  --set calendar \
  icon="󰃶" \
  icon.font.size=14.0 \
  icon.color=$WHITE \
  icon.padding_left=0 \
  icon.padding_right=4 \
  label.font="$FONT:Semibold:12.0" \
  label.color=$WHITE \
  label.padding_left=0 \
  label.padding_right=6 \
  background.padding_left=6 \
  update_freq=10 \
  script="$PLUGIN_DIR/calendar.sh"
