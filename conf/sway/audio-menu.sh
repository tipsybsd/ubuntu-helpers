#!/bin/sh
# Быстрый выбор системного устройства звука (вывод/ввод) — вызывается по Win+A.
# Список устройств из wpctl, выбор в wofi, применение: wpctl set-default.

list() {
	wpctl status | awk '
		/^Audio/   { audio = 1 }
		/^Video/   { audio = 0 }
		/Sinks:/   { sec = audio ? "ВЫХОД" : "" }
		/Sources:/ { sec = audio ? "ВХОД " : "" }
		sec == ""  { next }
		{
			if (match($0, /[0-9][0-9]*\. /)) {
				id = substr($0, RSTART, RLENGTH - 2)
				name = substr($0, RSTART + RLENGTH)
				sub(/  *\[[^]]*\].*$/, "", name)
				sub(/\t\[[^]]*\].*$/, "", name)
				# только реальные устройства: убрать виртуальные узлы и приложения
				if (name ~ /^output_|^input_|loopback|speech-dispatcher|Telegram/) next
				star = index($0, "*") ? "  ← текущий" : ""
				printf "%s  %s  %s%s\n", sec, id, name, star
			}
		}'
}

sel=$(list | wofi --show dmenu --prompt 'Звук: устройство (вывод/ввод)' -i)
[ -n "$sel" ] || exit 0

id=$(printf '%s\n' "$sel" | awk '{ print $2 }')
[ -n "$id" ] && wpctl set-default "$id"
