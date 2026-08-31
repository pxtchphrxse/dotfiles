#!/usr/bin/env sh

source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

ROUTE_BIN="/sbin/route"
NETWORKSETUP_BIN="/usr/sbin/networksetup"

INTERFACE=$($ROUTE_BIN -n get default 2>/dev/null | /usr/bin/awk '/interface:/{print $2}')

if [ -z "$INTERFACE" ]; then
	sketchybar --set "$NAME" \
		icon="$NETWORK_OFFLINE" \
		icon.color=$RED \
		label.drawing=off
	exit 0
fi

HARDWARE_PORT=$(
	$NETWORKSETUP_BIN -listallhardwareports 2>/dev/null |
		/usr/bin/awk -v device="$INTERFACE" '
			/^Hardware Port:/ { port=$0; sub(/^Hardware Port: /, "", port) }
			/^Device:/ && $2 == device { print port; exit }
		'
)

PORT_LOWER=$(printf '%s' "$HARDWARE_PORT" | /usr/bin/tr '[:upper:]' '[:lower:]')

case "$PORT_LOWER" in
	*wi-fi*|*wifi*)
		SSID=$(/usr/sbin/ipconfig getsummary "$INTERFACE" 2>/dev/null |
			/usr/bin/awk -F' : ' '/SSID[[:space:]]*:/{print $2; exit}')
		if [ -z "$SSID" ] || [ "$SSID" = "<redacted>" ] || [ "$SSID" = "You are not associated with an AirPort network." ]; then
			SSID=$($NETWORKSETUP_BIN -getairportnetwork "$INTERFACE" 2>/dev/null |
				sed 's/^Current Wi-Fi Network: //')
		fi
		if [ -z "$SSID" ] || [ "$SSID" = "<redacted>" ] || [ "$SSID" = "You are not associated with an AirPort network." ]; then
			SSID=$(/usr/sbin/system_profiler SPAirPortDataType -detailLevel basic 2>/dev/null |
				/usr/bin/awk '
					/Current Network Information:/ { active=1; next }
					active && /^[[:space:]]+[^[:space:]].*:[[:space:]]*$/ {
						line=$0
						sub(/^[[:space:]]+/, "", line)
						sub(/:$/, "", line)
						print line
						exit
					}
				')
		fi
		if [ -n "$SSID" ] && [ "$SSID" != "<redacted>" ] && [ "$SSID" != "You are not associated with an AirPort network." ]; then
			sketchybar --set "$NAME" \
				icon="$NETWORK_WIFI" \
				icon.color=$CYAN \
				label="$SSID" \
				label.drawing=on
		elif /sbin/ifconfig "$INTERFACE" 2>/dev/null | /usr/bin/grep -q "inet "; then
			# Connected, but macOS (Sequoia+) redacts the SSID through these CLI tools.
			sketchybar --set "$NAME" \
				icon="$NETWORK_WIFI" \
				icon.color=$CYAN \
				label.drawing=off
		else
			sketchybar --set "$NAME" \
				icon="$NETWORK_OFFLINE" \
				icon.color=$RED \
				label.drawing=off
		fi
		;;
	*iphone*|*ipad*)
		sketchybar --set "$NAME" \
			icon="$NETWORK_IPHONE" \
			icon.color=$MAGENTA \
			label.drawing=off
		;;
	*)
		sketchybar --set "$NAME" \
			icon="$NETWORK_ETHERNET" \
			icon.color=$GREEN \
			label.drawing=off
		;;
esac
