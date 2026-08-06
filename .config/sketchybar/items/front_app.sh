#!/usr/bin/env sh

sketchybar --add       item         front_app left                \
           --set       front_app    mach_helper="$HELPER"         \
                                    icon.drawing=off              \
                                    label.color=$WHITE            \
                                    label.font="$FONT:Bold:12.0"  \
                                    background.padding_left=6     \
                                    background.padding_right=6    \
                                    associated_display=active      \
           --subscribe front_app    front_app_switched
