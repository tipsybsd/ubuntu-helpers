# ubuntu-helpers

Конфиги десктопа на Ubuntu 24.04: тайловый WM **sway** в духе dwm,
киберпанк-палитра, два монитора 4K. Перенос моих dwm-привычек
(см. [openbsd-helpers](https://github.com/tipsybsd/openbsd-helpers)) на Linux.

## Состав

| Путь | Что это |
|---|---|
| `conf/sway/config` | sway: теги как в dwm (`1:term … 9:msg` + `aux`), хоткеи dwm (Win+J/K/H/L, Win+,/. , Win+Shift+Q — выход), привязки по keycode (`--to-code`, работают в любой раскладке) |
| `conf/sway/cheatsheet.md` | шпаргалка, открывается терминалом foot при входе |
| `conf/sway/audio-menu.sh` | Win+A — меню выбора системного устройства вывода/ввода звука (wpctl + wofi) |
| `conf/sway/layout-indicator.sh` | индикатор раскладки EN/RU для waybar |
| `conf/waybar/` | панель: dwm-стайл теги (пустые тусклые, с окнами — циан, активный — розовый), часы с секундами, трей |
| `conf/foot/foot.ini` | терминал foot, киберпанк-палитра и розовый курсор |
| `conf/zsh/cyberpunk-prompt.zsh` | промпт zsh: неоновая рамка, git-ветка, ✗ при ошибке |
| `conf/wofi/style.css` | лаунчер wofi в тон |
| `conf/swaylock/config` | экран блокировки в тон |
| `conf/systemd/user/waybar.service` | waybar под systemd с автоперезапуском |
| `conf/environment.d/90-cursor.conf` | курсор XCURSOR_THEME/SIZE |
| `conf/.Xresources` | xterm: DejaVu Sans Mono, кириллица, utf8 |
| `conf/.gtkrc-2.0` | тёмная тема для GTK2 (pidgin) |
| `conf/telegram/cyberpunk.attheme` | тема Telegram в тон |
| `conf/flameshot/flameshot.conf` | скриншоты с заморозкой кадра (Print), каталог и цвета |
| `conf/xdg-desktop-portal/sway-portals.conf` | Screenshot/ScreenCast через wlr-портал — без него flameshot молча виснет |

Палитра: фон `#0d0221`, неон-розовый `#ff2a6d`, неон-циан `#05d9e8`,
фиолет `#7700a3`, жёлтый `#fcee0a`.

## Установка

```sh
./install.sh          # скопирует с бэкапами существующих файлов
```

Пакеты (Ubuntu 24.04): `sway swaylock swayidle waybar wofi foot grim slurp
wl-clipboard brightnessctl flameshot xdg-desktop-portal-wlr`
(+ `fonts-jetbrains-mono` для терминала).

После установки: выход из сеанса → в GDM шестерёнка → **Sway**.

## Раскладка мониторов и теги

Левый монитор — один постоянный стол `aux`, правый (основной) — теги `1–9`.
Мониторы настраиваются в начале `conf/sway/config` (выходы `DP-1`/`DP-2`,
масштаб, позиции).

## Известные особенности

- waybar запускается юнитом systemd: sway перед стартом импортирует
  `WAYLAND_DISPLAY` (без этого waybar под юнитом не находит композитор).
- Привязки букв сделаны `--to-code` — не зависят от текущей раскладки.
- Скриншоты: Print — область в `~/Pictures`, Shift+Print — весь экран,
  Ctrl+Print — область в буфер обмена.
