#!/usr/bin/env sh

# Tunables for the HUD island. Sourced by sketchybarrc and by every plugin.

HUD_BIN="sketchybar-hud"
HUD_FONT="FiraCode Nerd Font" # same face as the main bar

# Geometry, in points. The island hangs from the top edge of the screen: the
# bar sits CORNER_RADIUS points above y=0, so its visible height is always
# (bar height - CORNER_RADIUS) and an idle bar of exactly CORNER_RADIUS is
# invisible without having to toggle bar.hidden.
HUD_CORNER_RADIUS=14
HUD_EXPAND_HEIGHT=58     # while open; 44pt of it is on screen
HUD_WIDTH_COLLAPSED=140  # width the island grows out of and shrinks back into
HUD_WIDTH_SLIDER=300     # icon + slider + value
# Text islands (now playing) size themselves to their label; these clamp it.
HUD_WIDTH_TEXT_MIN=220
HUD_WIDTH_TEXT_MAX=460
HUD_SLIDER_WIDTH=170

# Timing. Ticks are sketchybar animation frames (60 per second); holds are
# seconds the island stays open after the last event of a burst.
HUD_CURVE=tanh
HUD_OPEN_TICKS=12
HUD_CLOSE_TICKS=14
HUD_VALUE_TICKS=10
HUD_HOLD=1.6
HUD_HOLD_MUSIC=3.0
# sketchybar replays volume_change/brightness_change when it installs its
# system listeners; swallow anything this soon after launch.
HUD_STARTUP_GRACE=3

# Which display the island lives on: all | main | <display index>
HUD_DISPLAY=main

# Feature flags
HUD_VOLUME_ENABLED=1
HUD_BRIGHTNESS_ENABLED=1
HUD_MIC_ENABLED=1
HUD_MUSIC_ENABLED=1

# Truncate "title — artist" past this many characters
HUD_MUSIC_MAX_LEN=46

HUD_DIR="$HOME/.config/sketchybar-hud"
HUD_PLUGIN_DIR="$HUD_DIR/plugins"
HUD_ITEM_DIR="$HUD_DIR/items"
HUD_CACHE_DIR="$HOME/.cache/sketchybar-hud"

# Height of the display's notch, in points. 0 for an external monitor; on the
# built-in panel set it to the real notch height (~37 on an M3 Air) and the
# island opens below the notch instead of behind it.
HUD_NOTCH_HEIGHT=0

# Bar height while open, and the nudge that centres contents in the *visible*
# band — half the bar sits above the screen edge, and the notch eats more.
HUD_OPEN_HEIGHT=$((HUD_EXPAND_HEIGHT + HUD_NOTCH_HEIGHT))
HUD_ITEM_Y_OFFSET=$((-(HUD_CORNER_RADIUS + HUD_NOTCH_HEIGHT) / 2))
