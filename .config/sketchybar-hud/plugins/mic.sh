#!/usr/bin/env sh

# Fed by plugins/mic_listener.swift in the main config, which triggers both
# sketchybar instances on any CoreAudio input volume/mute change.

source "$HOME/.config/sketchybar-hud/plugins/island.sh"

[ "$HUD_MIC_ENABLED" = "1" ] || exit 0

# sketchybar runs every item script once at startup with SENDER=forced;
# without this the island would pop open the moment the bar loads.
[ "$SENDER" = "mic_input_volume_change" ] || exit 0

VOLUME=$(/usr/bin/osascript -e 'input volume of (get volume settings)' 2>/dev/null)
case "$VOLUME" in
	'' | *[!0-9]*) exit 0 ;;
esac

if [ "$VOLUME" = "0" ]; then
	island_show "$INPUT_MIC_MUTED" "$HUD_ACCENT_MIC_MUTED" 0 "Muted"
else
	island_show "$INPUT_MIC" "$HUD_ACCENT_MIC" "$VOLUME" "${VOLUME}%"
fi
