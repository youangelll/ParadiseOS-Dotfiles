<div align="center">

# ParadiseOS

<img src="docs/screenshots/pixel-dark.png" width="100%" alt="ParadiseOS desktop: pixel taskbar with hearts, clock, system monitor, music widget, terminal with fastfetch">

**English** · [Русский](README.ru.md)

![release](https://img.shields.io/badge/release-v1.0.0-ff5cad?style=flat-square&labelColor=241432)
![niri](https://img.shields.io/badge/niri-26.04-4fe3ff?style=flat-square&labelColor=241432)
![quickshell](https://img.shields.io/badge/quickshell-0.3-b36bff?style=flat-square&labelColor=241432)
![cachyos](https://img.shields.io/badge/CachyOS%20%2F%20Arch-♡-ffb3d9?style=flat-square&labelColor=241432)
![license](https://img.shields.io/badge/license-MIT-57e3a2?style=flat-square&labelColor=241432)
![signal](https://img.shields.io/badge/gateway-open-ff5cad?style=flat-square&labelColor=241432)

</div>

---

## Что такое ParadiseOS

ParadiseOS — это **не дистрибутив Linux**. Это набор **dotfiles**, который превращает Arch Linux или CachyOS в персональный рабочий стол с оконным менеджером [niri](https://github.com/YaLTeR/niri) и оболочкой [Quickshell](https://quickshell.org).

Вырос из [AngelOS](https://github.com/MixaDoDs/AngelOS-Dotfiles), но теперь это свой проект: перебрендирован, пересобран, со своими обоями, палитрой, историей игры и каналом обновлений. Всё открыто: берите, копируйте, меняйте. MIT, никаких секретов.

### Что входит

| Компонент | Что это |
|-----------|---------|
| **niri** | Тиллинговый оконный менеджер — окна выстраиваются в колонки на бесконечной горизонтальной ленте |
| **Quickshell** | Настраиваемая оболочка: панель, виджеты, лаунчер, экран блокировки, тема SDDM |
| **fish** | Дружелюбная интерактивная оболочка с чистым приглашением, fastfetch, eza, fzf |
| **Pixel Paradise** | Пиксельная過去лая тема с мягкой палитрой (розовый, лавандовый, золотой, небесный) |
| **Golden Gate** | Тема в стиле macOS: Dock, строка меню, Control Center, Liquid Glass |
| **Игра** | Хранитель в углу панели, достижения, сундуки, история (можно выключить) |
| **Плагины** | Каталог сообщества + свой плагин через Plugin Studio |
| **Самообновление** | Settings → Updates проверяет версию, делает снимок перед изменениями, откатывается |

### В чём отличие от AngelOS

| | AngelOS | ParadiseOS |
|---|---------|------------|
| **Название** | AngelOS | ParadiseOS |
| **Команда** | `angelos` | `paradise` |
| **Директория** | `.config/quickshell/angelos/` | `.config/quickshell/paradise/` |
| **Тема** | Pixel (неон), macOS | Pixel Paradise (пастель), Golden Gate |
| **Игровой персонаж** | Ангел | Хранитель |
| **Стена подполья** | Ад | Преисподняя |
| **Обои** | Angel, Archangel, Uriel | Paradise, Garden, Gate |
| **Палитра** | NEEDY GIRL OVERDOSE неон | Пастель Paradise |
| **Репозиторий обновлений** | `MixaDoDs/AngelOS-Dotfiles` | `youangelll/ParadiseOS-Dotfiles` |

---

## Быстрый старт

Требуется: работающая Arch Linux или CachyOS, интернет, обычный пользователь с `sudo`. На fresh Arch сначала установите `git`:

```bash
sudo pacman -S --needed git
```

Установка:

```bash
git clone https://github.com/youangelll/ParadiseOS-Dotfiles.git
cd ParadiseOS-Dotfiles
./install.sh
```

Установщик спросит про тему, игру, раскладку клавиатуры, приложения, голосовой ввод. Ничего не трогает до экрана подтверждения. Все замены бэкапятся как `*.bak.<timestamp>`.

> **Предупреждение:** на CachyOS с COSMIC установщик не запускается (см. [#163](https://github.com/youangelll/ParadiseOS-Dotfiles/issues/163)).

---

## Возможности

### Внешний вид и панель
- Шесть форм панели: таскбар, верхняя панель, островок, док, капсулы, *windose* — к любому краю экрана
- Четыре лица настроек: Windows 11, macOS сайдбар, панель управления Win98, вкладки Properties
- Три стиля Alt+Tab: ParadiseOS, NGO, Y2K, плюс live previews niri
- Тринадцать анимаций переключения рабочих столов
- Пять видов экрана входа (SDDM), два экрана блокировки (поток с чатом, врата в небе)
- Семь стилей fastfetch, каждый со своей сигилой

### Обои
Каждый релиз приносит свои обои — день и ночь, форматы 16:9, 21:9, 9:16. Живые обои двигают только небо, воду, облака, кольцо в небе; под полноэкранным окном замирают. Пикер обоев: `Mod`+`Shift`+`Return`.

### Игра
Хранитель сидит в углу панели и говорит редко и по делу. Существуют достижения, сундуки и дневник с ключом, который нужно заработать. Можно выключить в любой момент:

```
paradise game off        # полностью выключить игру
paradise game on         # вернуть
paradise motion calm     # без вспышек, тряски и резких звуков
```

Прогресс живёт в `~/.config/paradise/save.json`. Обновления его не трогают.

### Плагины
Плагин — папка с `manifest.json`: элементы правого клика, виджеты панели и рабочего стола, провайдеры лаунчера, страницы настроек, фоновые сервисы. Каталог сообщества в *Settings → Plugins* (и `plugins …` в лаунчере): установка, обновление, откат. Встроенные: `cat`, `speedtest`, `web-search`, `claude-companion`, `codex-companion`, `osu-mini`, `nightlight`, `stream-stats`, `quick-actions`.

### Оборудование и доступность
- Любое количество мониторов, разный масштаб, поворот, частота (остаётся после перезагрузки)
- Различные раскладки клавиатуры, язык диктовки, OCR
- UI size, motion (full/calm/off), контраст, линза (`Mod`+`Alt`+`=`), shake-to-find-the-cursor
- Голосовой ввод, экранное время, перерывы, напоминание про воду
- Игровые панели: shell знает контроллер, его кнопки и оси
- ОBS-aware stream mode, `niri-cast-privacy` для чатов и менеджеров паролей

---

## Техническая структура

```
.config/quickshell/paradise/  оболочка: оба вида, плагины, шаблоны, документация
.config/niri/                 niri: конфиг, профили клавиш, правила, анимации
.config/                      fish, kitty, foot, Alacritty, GTK, btop, fastfetch, Neovim, Voxtype
.local/bin/                   вспомогательные инструменты
.local/share/                 тема иконок Pixora, пиксельные шрифты
Pictures/ParadiseOS/          обои каждого релиза с подсказками сцен
packages/                     списки пакетов (pacman, angelos, sddm, tools, fish, nvim)
installer/                    установщик (gum-меню, пиксельные рамки, сердечки)
install.sh                    установщик: спрашивает всё, бэкапит, Arch/CachyOS только
scripts/                      проверка, тесты, вспомогательные скрипты
docs/                         документация и кадры страницы
```

---

## Обновления

*Settings → Updates* проверяет репозиторий, из которого всё ставилось. Нажатием «Обновить» делает `git pull` и запускает установщик без пакетов. Перед этим каждый файл, который может измениться, копируется в `~/.local/state/paradise/backups/<timestamp>-update`. Обновление засчитывается только если установщик, проводка niri и `niri validate` прошли — иначе на странице предлагается откат.

Ваши изменения в конфигах сохраняются: там, где вы и автор меняли одни строки, остаются ваши. Свои строки можно вписывать в `~/.config/fish/user.fish` и `~/.config/niri/cfg/user.kdl` — они читаются последними и никогда не трогаются обновлениями.

Команда `paradise report` (Settings → About → Report a problem) собирает архив с версиями, состоянием сервисов, логом и отчётами о падениях — без личных данных. **Ничего не отправляется автоматически.**

---

## Клавиатурные сочетания

Каждая тема имеет свой профиль: `keybinds.kdl` выбирает один из них. `keybinds-common.kdl` — для обоих видов, `keybinds-pixel.kdl` и `keybinds-macos.kdl` — для конкретного. Settings → Keyboard редактирует текущий.

| Сочетание | Действие |
|-----------|----------|
| `Mod`+`T` | Терминал (kitty) |
| `Mod`+`B` | Браузер по умолчанию |
| `Mod`+`E` | Файловый менеджер по умолчанию |
| `Mod`+`V` | История буфера обмена |
| `Mod`+`S` / `Mod`+`Alt`+`S` | Настройки |
| `Mod`+`Shift`+`Return` | Пикер обоев |
| `Mod`+`Shift`+`Q` | Меню питания |
| `Mod`+`Alt`+`T` / `Mod`+`Alt`+`Y` | Светлая ⇄ тёмная / тексты песен вкл/выкл |
| `Mod`+`Shift`+`S` | Скриншот региона |
| `Mod`+`Shift`+`R` | Запись региона (вкл/выкл) |
| `Mod`+`Shift`+`V` | Голосовой ввод (вкл/выкл) |
| `Mod`+`Shift`+`X` | Скринкаст-приватность |
| `Mod`+`Tab` | Обзор окон |
| `Mod`+`Alt`+`=` / `-` / `0` | Линза: увеличить / уменьшить / закрыть |
| `Mod`+`Ctrl`+`Shift`+`Esc` | **Немедленно выйти из игры** |

Без нажатого окна, медиа-кнопки и громкость идут через `paradise …` (показывается OSD с уровнем) и работают на экране блокировки.

---

## Лицензия

MIT, всё вместе: dotfiles, оболочка, обои. См. [`LICENSE`](LICENSE), © 2026 youangelll. Части, сделанные другими, сохраняют свои лицензии — см. [`THIRD-PARTY.md`](THIRD-PARTY.md).

Репозиторий не содержит учётных данных, ключей API, токенов, профилей браузеров, куки, истории, кэшей или состояния приложений. `scripts/check.sh` не позволит проникнуть подобному.

Ваши настройки ParadiseOS (`~/.config/paradise`) остаются вашими.

---

**Разработка:** `scripts/check.sh` запускает полную проверку локально (та же, что на GitHub, в контейнере `archlinux` через `scripts/ci-local.sh`). Issues и pull requests приветствуются; `paradise report` — удобное первое вложение.