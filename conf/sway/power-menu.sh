#!/bin/sh
# Меню питания для кнопки в панели (waybar → wofi)
opt=$(printf 'Выключить\nПерезагрузить\nВыйти из сессии\nЗаблокировать\nОтмена\n' |
	wofi --show dmenu --prompt 'Питание' -i)
case "$opt" in
	'Выключить')        systemctl poweroff ;;
	'Перезагрузить')    systemctl reboot ;;
	'Выйти из сессии')  swaymsg exit ;;
	'Заблокировать')    swaylock -f ;;
esac
