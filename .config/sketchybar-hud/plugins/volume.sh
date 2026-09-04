#!/usr/bin/env sh

source "$HOME/.config/sketchybar-hud/plugins/island.sh"

[ "$HUD_VOLUME_ENABLED" = "1" ] || exit 0

# sketchybar runs every item script once at startup with SENDER=forced;
# without this the island would pop open the moment the bar loads.
[ "$SENDER" = "volume_change" ] || exit 0

VOLUME=$(printf '%s' "$INFO" | /usr/bin/tr -d '%')
case "$VOLUME" in
	'' | *[!0-9]*)
		VOLUME=$(/usr/bin/osascript -e 'output volume of (get volume settings)' 2>/dev/null)
		;;
esac
case "$VOLUME" in
	'' | *[!0-9]*) exit 0 ;;
esac

MUTED=$(/usr/bin/osascript -e 'output muted of (get volume settings)' 2>/dev/null)

if [ "$MUTED" = "true" ] || [ "$VOLUME" = "0" ]; then
	island_show "$OUTPUT_MUTED" "$HUD_ACCENT_VOLUME_MUTED" "$VOLUME" "${VOLUME}%"
else
	island_show "$OUTPUT_VOLUME" "$HUD_ACCENT_VOLUME" "$VOLUME" "${VOLUME}%"
fi
