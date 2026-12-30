#!/bin/sh
# Индикатор раскладки для waybar: EN/RU по активной xkb-раскладке sway
layout=$(swaymsg -t get_inputs 2>/dev/null | jq -r '[.[] | select(.type == "keyboard") | .xkb_active_layout_name] | first // empty')
case "$layout" in
	*Russian*|*ru*) echo "RU" ;;
	*English*|*us*|"") echo "EN" ;;
	*) echo "$layout" | cut -c1-2 ;;
esac
