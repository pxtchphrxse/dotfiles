#!/usr/bin/env sh

source "$HOME/.config/sketchybar-hud/plugins/island.sh"

[ "$HUD_BRIGHTNESS_ENABLED" = "1" ] || exit 0

# sketchybar runs every item script once at startup with SENDER=forced;
# without this the island would pop open the moment the bar loads.
[ "$SENDER" = "brightness_change" ] || exit 0

# sketchybar reports brightness as a 0..1 fraction on some releases and as a
# 0..100 percentage on others, so accept either.
PCT=$(printf '%s\n' "$INFO" | /usr/bin/awk '
	{
		v = $0 + 0
		if (v <= 1.0) v *= 100
		if (v < 0) v = 0
		if (v > 100) v = 100
		printf "%d", v + 0.5
	}')
case "$PCT" in
	'' | *[!0-9]*) exit 0 ;;
esac

if [ "$PCT" -lt 50 ]; then
	ICON=$BRIGHTNESS_LOW
else
	ICON=$BRIGHTNESS_HIGH
fi

island_show "$ICON" "$HUD_ACCENT_BRIGHTNESS" "$PCT" "${PCT}%"
