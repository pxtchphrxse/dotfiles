#!/usr/bin/env sh

# Island state machine. Sourced by every hud plugin; not run directly.
#
#   island_show <icon> <accent> <percent|-> <label|-> [hold]
#       Open the island, or retarget it if it is already open, and re-arm the
#       auto-close timer. Pass "-" for <percent> to drop the slider (text-only
#       islands) or for <label> to drop the label.
#   island_hide
#       Collapse the island back above the screen edge.
#
# Bursts (holding a volume key) are handled with a generation counter instead
# of pkill: every call bumps the counter and schedules a close that only fires
# if it is still the newest call. Nothing races, nothing gets killed mid-frame.

source "$HOME/.config/sketchybar-hud/config.sh"
source "$HOME/.config/sketchybar-hud/colors.sh"
source "$HOME/.config/sketchybar/icons.sh" # shared glyphs

HUD_GEN_FILE="$HUD_CACHE_DIR/generation"
HUD_STATE_FILE="$HUD_CACHE_DIR/state"
HUD_WIDTH_FILE="$HUD_CACHE_DIR/screen_width"
HUD_STARTED_FILE="$HUD_CACHE_DIR/started"

mkdir -p "$HUD_CACHE_DIR"

# Screen width in points. hud.probe is a 1pt invisible item pinned to the right
# edge of the bar, so its right edge is (screen width - bar margin) whatever the
# island is currently doing. Beats parsing system_profiler, which reports pixels
# and would be wrong by 2x on a Retina panel.
hud_probe_screen_width() {
	_right=$("$HUD_BIN" --query hud.probe 2>/dev/null |
		jq -r '[.bounding_rects[]? | (.origin[0] + .size[0]) | floor] | first // empty')
	_margin=$("$HUD_BIN" --query bar 2>/dev/null | jq -r '(.margin // 0) | floor')

	case "$_right" in
		'' | *[!0-9]*) return 1 ;;
	esac
	case "$_margin" in
		'' | *[!0-9]*) _margin=0 ;;
	esac

	printf '%s\n' "$((_right + _margin))"
}

hud_cache_screen_width() {
	_w=$(hud_probe_screen_width) || return 1
	printf '%s\n' "$_w" > "$HUD_WIDTH_FILE"
}

hud_screen_width() {
	if [ -s "$HUD_WIDTH_FILE" ]; then
		read -r _w < "$HUD_WIDTH_FILE"
		case "$_w" in
			'' | *[!0-9]*) ;;
			*)
				printf '%s\n' "$_w"
				return 0
				;;
		esac
	fi
	hud_probe_screen_width
}

# Margin that centres an island of width $1.
hud_margin_for() {
	_sw=$(hud_screen_width) || return 1
	_m=$(((_sw - $1) / 2))
	[ "$_m" -lt 0 ] && _m=0
	printf '%s\n' "$_m"
}

# Width of the island contents as currently laid out, paddings included, so a
# text island hugs its label instead of floating in a fixed-width pill.
# sketchybar re-measures on --set, so querying straight after one is safe.
hud_content_width() {
	_iw=$("$HUD_BIN" --query hud.icon 2>/dev/null |
		jq -r '[.bounding_rects[]?.size[0]] | first // 0')
	_lw=$("$HUD_BIN" --query hud.label 2>/dev/null |
		jq -r '[.bounding_rects[]?.size[0]] | first // 0')
	_cw=$(printf '%s %s\n' "$_iw" "$_lw" | /usr/bin/awk '{ printf "%d", $1 + $2 + 0.5 }')

	case "$_cw" in
		'' | *[!0-9]*) _cw=$HUD_WIDTH_TEXT_MIN ;;
	esac
	[ "$_cw" -lt "$HUD_WIDTH_TEXT_MIN" ] && _cw=$HUD_WIDTH_TEXT_MIN
	[ "$_cw" -gt "$HUD_WIDTH_TEXT_MAX" ] && _cw=$HUD_WIDTH_TEXT_MAX
	printf '%s\n' "$_cw"
}

hud_generation() {
	_g=0
	[ -r "$HUD_GEN_FILE" ] && read -r _g < "$HUD_GEN_FILE"
	case "$_g" in
		'' | *[!0-9]*) _g=0 ;;
	esac
	printf '%s\n' "$_g"
}

hud_starting_up() {
	[ -r "$HUD_STARTED_FILE" ] || return 1
	read -r _t < "$HUD_STARTED_FILE" || return 1
	case "$_t" in
		'' | *[!0-9]*) return 1 ;;
	esac
	[ $(($(date +%s) - _t)) -lt "$HUD_STARTUP_GRACE" ]
}

island_show() {
	_icon=$1
	_accent=$2
	_pct=$3
	_label=$4
	_hold=${5:-$HUD_HOLD}

	hud_starting_up && return 0

	_gen=$(($(hud_generation) + 1))
	printf '%s\n' "$_gen" > "$HUD_GEN_FILE"

	# Contents first: the island is still clipped above the screen edge at this
	# point, so a stale value never gets a frame on screen.
	set -- --set hud.icon icon="$_icon" icon.color="$_accent" drawing=on
	if [ "$_pct" = "-" ]; then
		set -- "$@" --set hud.slider drawing=off
	else
		set -- "$@" --set hud.slider drawing=on slider.highlight_color="$_accent"
	fi
	if [ "$_label" = "-" ]; then
		set -- "$@" --set hud.label drawing=off
	else
		set -- "$@" --set hud.label drawing=on label="$_label"
	fi
	"$HUD_BIN" "$@" > /dev/null 2>&1

	if [ "$_pct" = "-" ]; then
		_width=$(hud_content_width)
	else
		_width=$HUD_WIDTH_SLIDER
	fi
	_margin=$(hud_margin_for "$_width") || return 1

	_state=closed
	[ -r "$HUD_STATE_FILE" ] && read -r _state < "$HUD_STATE_FILE"
	if [ "$_state" = "open" ]; then
		# Already out: only retarget the width, so a held key does not restart
		# the grow animation on every repeat.
		"$HUD_BIN" --animate "$HUD_CURVE" "$HUD_OPEN_TICKS" \
			--bar margin="$_margin" > /dev/null 2>&1
	else
		"$HUD_BIN" --bar height="$HUD_CORNER_RADIUS" \
			margin="$(hud_margin_for "$HUD_WIDTH_COLLAPSED")" > /dev/null 2>&1
		"$HUD_BIN" --animate "$HUD_CURVE" "$HUD_OPEN_TICKS" \
			--bar height="$HUD_OPEN_HEIGHT" margin="$_margin" > /dev/null 2>&1
		printf 'open\n' > "$HUD_STATE_FILE"
	fi

	if [ "$_pct" != "-" ]; then
		"$HUD_BIN" --animate "$HUD_CURVE" "$HUD_VALUE_TICKS" \
			--set hud.slider slider.percentage="$_pct" > /dev/null 2>&1
	fi

	# Detached so sketchybar is not left waiting on the hold.
	(
		sleep "$_hold"
		[ "$(hud_generation)" = "$_gen" ] && island_hide
	) > /dev/null 2>&1 &
}

island_hide() {
	_gen=$(hud_generation)

	"$HUD_BIN" --animate "$HUD_CURVE" "$HUD_CLOSE_TICKS" \
		--bar height="$HUD_CORNER_RADIUS" \
		margin="$(hud_margin_for "$HUD_WIDTH_COLLAPSED")" > /dev/null 2>&1
	printf 'closed\n' > "$HUD_STATE_FILE"

	# Let the collapse finish before dropping the contents, or they pop out a
	# frame early. Bail if a new event reopened the island meanwhile.
	sleep 0.35
	[ "$(hud_generation)" = "$_gen" ] || return 0

	"$HUD_BIN" --set hud.icon drawing=off \
		--set hud.slider drawing=off \
		--set hud.label drawing=off > /dev/null 2>&1
}
