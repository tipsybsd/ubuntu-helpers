#!/bin/sh
# Раскатка sway-окружения: копирует конфиги из conf/ в $HOME с бэкапами.
set -e
cd "$(dirname "$0")"

stamp=$(date +%Y%m%d-%H%M%S)
put() {
	# put <источник> <назначение>
	src="$1" dst="$2"
	mkdir -p "$(dirname "$dst")"
	if [ -e "$dst" ] && ! cmp -s "$src" "$dst"; then
		cp -a "$dst" "$dst.bak.$stamp"
		echo "бэкап: $dst.bak.$stamp"
	fi
	cp "$src" "$dst"
	echo "ок:    $dst"
}

put conf/sway/config            "$HOME/.config/sway/config"
put conf/sway/cheatsheet.md     "$HOME/.config/sway/cheatsheet.md"
put conf/sway/audio-menu.sh     "$HOME/.config/sway/audio-menu.sh"
put conf/sway/layout-indicator.sh "$HOME/.config/sway/layout-indicator.sh"
put conf/waybar/config.jsonc    "$HOME/.config/waybar/config.jsonc"
put conf/waybar/style.css       "$HOME/.config/waybar/style.css"
put conf/foot/foot.ini          "$HOME/.config/foot/foot.ini"
put conf/zsh/cyberpunk-prompt.zsh "$HOME/.config/zsh/cyberpunk-prompt.zsh"
# подключить промпт в ~/.zshrc, если ещё не подключён
grep -q "cyberpunk-prompt.zsh" "$HOME/.zshrc" 2>/dev/null || printf "\n# Промпт: киберпанк\n[ -f ~/.config/zsh/cyberpunk-prompt.zsh ] && source ~/.config/zsh/cyberpunk-prompt.zsh\n" >> "$HOME/.zshrc"
put conf/wofi/style.css         "$HOME/.config/wofi/style.css"
put conf/flameshot/flameshot.conf "$HOME/.config/flameshot/flameshot.conf"
put conf/xdg-desktop-portal/sway-portals.conf "$HOME/.config/xdg-desktop-portal/sway-portals.conf"
put conf/swaylock/config        "$HOME/.config/swaylock/config"
put conf/systemd/user/waybar.service "$HOME/.config/systemd/user/waybar.service"
put conf/environment.d/90-cursor.conf "$HOME/.config/environment.d/90-cursor.conf"
put conf/.Xresources            "$HOME/.Xresources"
put conf/.gtkrc-2.0             "$HOME/.gtkrc-2.0"

chmod +x "$HOME/.config/sway/audio-menu.sh" "$HOME/.config/sway/layout-indicator.sh"

# Тему Telegram копируем, но не применяем — импорт через сам Telegram
mkdir -p "$HOME"
cp -n conf/telegram/cyberpunk.attheme "$HOME/cyberpunk.attheme" 2>/dev/null || true

echo
echo "Готово. Если sway уже запущен — применить: swaymsg reload"
echo "Xresources:                DISPLAY=:0 xrdb -load ~/.Xresources"
echo "systemd-юнит waybar:       systemctl --user daemon-reload"
