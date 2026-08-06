#!/usr/bin/env sh

# One Dark palette (synced with .config/ghostty/config)
BLACK=0xff4c566a     # palette 0  - comment grey
RED=0xffef596f       # palette 1
GREEN=0xff89ca78     # palette 2
YELLOW=0xffe5c07b    # palette 3
BLUE=0xff61afef      # palette 4
MAGENTA=0xffd55fde   # palette 5
CYAN=0xff2bbac5      # palette 6
WHITE=0xffabb2bf     # palette 7  - foreground
ORANGE=0xffe5c07b    # same as yellow, kept for naming consistency
GREY=0xff4c566a      # alias for BLACK

# Base surfaces
# Keep only the left/right bracket surfaces visible; the center stays transparent.
BAR_BG=0x00000000
SURFACE=0xff1e222a         # one dark surface, for popups/accents
SURFACE_ALT=0xff2a2f3a     # slightly lighter, for selected state

# General bar colors
ICON_COLOR=$WHITE
LABEL_COLOR=$WHITE

POPUP_BACKGROUND_COLOR=0xee1e222a
POPUP_BORDER_COLOR=0xff4c566a

# Item accents
ACCENT=$BLUE
DIM=0xff6b7385             # dimmed foreground for inactive state
