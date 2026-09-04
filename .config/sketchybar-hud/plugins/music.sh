#!/usr/bin/env sh

# Now playing island. sketchybar's media_change carries the play state; the
# track metadata comes from nowplaying-cli, which reads MediaRemote directly
# and so works for every player rather than only the scriptable ones.

source "$HOME/.config/sketchybar-hud/plugins/island.sh"

[ "$HUD_MUSIC_ENABLED" = "1" ] || exit 0

# sketchybar runs every item script once at startup with SENDER=forced;
# without this the island would pop open the moment the bar loads.
[ "$SENDER" = "media_change" ] || exit 0
command -v nowplaying-cli > /dev/null 2>&1 || exit 0

LAST_TRACK_FILE="$HUD_CACHE_DIR/music_track"
LAST_STATE_FILE="$HUD_CACHE_DIR/music_state"

STATE=$(printf '%s' "$INFO" | jq -r 'try .state // empty' 2>/dev/null)
[ -n "$STATE" ] || STATE=playing

# "null" is what nowplaying-cli prints for a field it cannot resolve.
np() {
	_v=$(nowplaying-cli get "$1" 2>/dev/null)
	[ "$_v" = "null" ] && _v=""
	printf '%s' "$_v"
}

TITLE=$(np title)
ARTIST=$(np artist)

# Fall back to whatever the event itself carried.
[ -n "$TITLE" ] || TITLE=$(printf '%s' "$INFO" | jq -r 'try .title // empty' 2>/dev/null)
[ -n "$ARTIST" ] || ARTIST=$(printf '%s' "$INFO" | jq -r 'try .artist // empty' 2>/dev/null)
[ -n "$TITLE" ] || exit 0

if [ -n "$ARTIST" ]; then
	TRACK="$TITLE — $ARTIST"
else
	TRACK="$TITLE"
fi

TRACK=$(printf '%s' "$TRACK" | /usr/bin/awk -v max="$HUD_MUSIC_MAX_LEN" '
	{
		if (length($0) > max) printf "%s…", substr($0, 1, max - 1)
		else printf "%s", $0
	}')

PREV_TRACK=""
PREV_STATE=""
[ -r "$LAST_TRACK_FILE" ] && read -r PREV_TRACK < "$LAST_TRACK_FILE"
[ -r "$LAST_STATE_FILE" ] && read -r PREV_STATE < "$LAST_STATE_FILE"
printf '%s\n' "$TRACK" > "$LAST_TRACK_FILE"
printf '%s\n' "$STATE" > "$LAST_STATE_FILE"

# MediaRemote re-emits the same track on seeks and metadata refreshes; only
# surface an actual track change or an actual play/pause flip.
[ "$TRACK" = "$PREV_TRACK" ] && [ "$STATE" = "$PREV_STATE" ] && exit 0

case "$STATE" in
	playing) ICON=$MEDIA_PLAY ;;
	paused | stopped) ICON=$MEDIA_PAUSE ;;
	*) ICON=$MEDIA_NOTE ;;
esac

island_show "$ICON" "$HUD_ACCENT_MUSIC" "-" "$TRACK" "$HUD_HOLD_MUSIC"
