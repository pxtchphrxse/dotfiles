#!/usr/bin/env sh

# Screen width changes when displays are plugged, unplugged or rearranged, and
# every island margin is derived from it. Collapse first so the probe reads a
# settled margin, then re-cache.

source "$HOME/.config/sketchybar-hud/plugins/island.sh"

# Let the new layout settle before measuring against it.
sleep 0.5

printf '0\n' > "$HUD_GEN_FILE"
printf 'closed\n' > "$HUD_STATE_FILE"

"$HUD_BIN" --set hud.icon drawing=off \
	--set hud.slider drawing=off \
	--set hud.label drawing=off > /dev/null 2>&1

hud_cache_screen_width
"$HUD_BIN" --bar height="$HUD_CORNER_RADIUS" \
	margin="$(hud_margin_for "$HUD_WIDTH_COLLAPSED")" > /dev/null 2>&1
