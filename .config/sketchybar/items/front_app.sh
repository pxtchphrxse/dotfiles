#!/usr/bin/env sh

sketchybar --add       item         front_app left                \
           --set       front_app    icon.drawing=off              \
                                    label.color=$WHITE            \
                                    label.font="$FONT:Bold:12.0"  \
                                    background.padding_left=6     \
                                    background.padding_right=6    \
                                    associated_display=active      \
                                    script="$PLUGIN_DIR/front_app.sh" \
           --subscribe front_app    front_app_switched
