#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

VOLUME=$(printf '%s' "$INFO" | /usr/bin/tr -d '%')
case "$VOLUME" in
	''|*[!0-9]*)
		VOLUME=$(/usr/bin/osascript -e 'output volume of (get volume settings)' 2>/dev/null)
		;;
esac

MUTED=$(/usr/bin/osascript -e 'output muted of (get volume settings)' 2>/dev/null)

if [ "$MUTED" = "true" ] || [ "$VOLUME" = "0" ]; then
	sketchybar --set "$NAME" \
		icon="$OUTPUT_MUTED" \
		icon.color=$RED \
		label="$VOLUME%"
else
	sketchybar --set "$NAME" \
		icon="$OUTPUT_VOLUME" \
		icon.color=$MAGENTA \
		label="$VOLUME%"
fi
