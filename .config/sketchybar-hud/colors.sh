#!/usr/bin/env sh

# One Dark palette, shared with the main bar so the two never drift apart.
source "$HOME/.config/sketchybar/colors.sh"

HUD_BG=0xf21a1d23    # island body: darker than $SURFACE so it reads as a notch
HUD_TRACK=0xff3a4049 # unfilled part of the slider
HUD_TEXT=$WHITE

HUD_ACCENT_VOLUME=$MAGENTA
HUD_ACCENT_VOLUME_MUTED=$RED
HUD_ACCENT_BRIGHTNESS=$YELLOW
HUD_ACCENT_MIC=$YELLOW
HUD_ACCENT_MIC_MUTED=$RED
HUD_ACCENT_MUSIC=$GREEN
