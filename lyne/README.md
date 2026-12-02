# Local customisations on top of lyne-dots (2026-11-24)

lyne-dots lives in ~/.lyne-dots (stow-linked). These files are NOT part of upstream and are
listed in `git status` there, so `lyne update` will ask to stash them.

| File (under ~/.lyne-dots/quickshell/.config/quickshell/) | What it is |
|---|---|
| services/MsiEcService.qml | MSI EC: shift mode follows power profile, fan auto, cooler boost, charge limit 80% |
| services/NvidiaBoostService.qml | NVIDIA Dynamic Boost (nvidia-powerd) toggle, choice kept in state.json custom.nvidiaDynamicBoost |
| services/EasyEffectsService.qml | EasyEffects on/off |
| services/QuickSettingsService.qml (edited) | 4 extra tiles: Cooler Boost, Dynamic Boost, Battery protect, EasyEffects |
| modules/quickSettings/pages/FanPage.qml + QuickSettingsWindow.qml (edited) | Fan page: auto / silent / advanced, cooler boost, live temps (tile "Fans") |
| modules/overview/OverviewOverlay.qml + shell.qml (edited) | Workspace overview (SUPER+TAB, `qs ipc call overview toggle`) |
| modules/settings/SettingsWindow.qml (edited) | Arch logo in the Settings header |
| modules/lock/LockClassic.qml | Lock template "classic" = the old illogical-impulse lock look |
| modules/lock/LockScreen.qml (edited) | selects the "classic" template (state.json lock.style) |
| hyprland/.config/hypr/conf/workspaces.lua (edited) | M.MAX = 5: 5 workspaces per monitor, 10 in total; M.go/M.move: SUPER+6..0 go to the second monitor |

Outside the repo: ~/.config/hypr/local/custom.lua (Alt-Tab, audio script, window rules, EasyEffects
autostart), ~/.config/hypr/local/scripts/bt-audio-switch.sh, keybinds/font in
~/.config/quickshell/state.json, kitty font in ~/.config/kitty/kitty.conf.

`lyne-custom.patch` is a diff of the repo changes. After a `lyne update` that drops them:
    cd ~/.lyne-dots && git stash pop        # if you chose to stash
    git apply ~/lyne-custom/lyne-custom.patch   # otherwise

Backups: ~/lyne-migration-backup-20261124 (old config) and ~/.lyne-dots-backup/20261124-125252.
Rollback to illogical-impulse: restore the old hypr/quickshell from those folders.

## Added 2026-11-24 (late)
- Per-display wallpaper: `WallpaperService` (targetOutput, outputWallpapers, colorOutput), `wallpaper-set.sh` 4th arg (awww -o), Settings › Wallpaper › Displays, picker display switch. State: `wallpaper.outputs`, `wallpaper.base`, `wallpaper.colorOutput`. Restored at login by `~/.config/hypr/local/scripts/dual-wallpaper.sh` (custom.lua autostart).
- Colors stay one global palette; "Colors follow" picks which display's wallpaper feeds it.
- Fonts: Maple Mono NF in GTK 3/4, gsettings, kdeglobals, qt5ct/qt6ct.
- `illogical-impulse-quickshell-git` replaced by stock `quickshell` 0.3.2.
- Zen: `zen-browser-bin`, profile "Default (release)" follows lyne theme (`lyne zen`), default browser zen.desktop. Brave backup: `brave-backup/`.

## Phone passkeys in Zen (2026-11-24)
- phonekey add-on (`phonekey/phonekey.xpi`, v0.2.1) + helper `~/.local/bin/hybrid-passkey` (built from source, v0.1.0; manifest in `~/.mozilla/native-messaging-hosts` and `~/.config/zen/native-messaging-hosts`). Sign-in only (no passkey creation). Needs Bluetooth, `publicsuffix-list`, and a Zen restart after installing the add-on.
- NEVER create `~/.zen`: Zen then uses it as its profile root and starts an empty profile (the real one is `~/.config/zen`). The accidental one is in `zen-accidental/`.

## Added 2026-11-24 (evening)
- 12-hour clock: bar, calendar, lock, power menu, weather (`h:mm ap` in Clock/ClockCard/CalendarButton/LockClock/PowerCard/PowerFarewell/WeatherTab).
- Storage card lists every mounted partition (NTFS drives under /mnt too): `SystemMonitorService` df collector + `StorageCard`.
- To-do list under the month in the dashboard Overview: `TodoService` (state `custom.todo`), `TodoCard`.

---
Base: lyne-dots v1.5.1, upstream commit `ff43e29`. Zen browser: `lyne/zen/policies.json` goes in `/opt/zen-browser-bin/distribution/policies.json`.
`state-custom.json` is the subset of `~/.config/quickshell/state.json` that was changed (keybinds, specials, lock style, theme, font, apps).

## Added 2026-12-02
- `lyne vesktop` (`.data/lyne-cli/{commands,lib}/vesktop.sh`, in `lyne-custom.patch`): writes `~/.config/vesktop/themes/lyne.theme.css` from `~/.cache/lyne/zen.json` and enables it; `scripts/zen.sh palette` calls it, so Vesktop follows every wallpaper change like Zen. Restart Vesktop once after the first apply. The generated theme and `~/.config/vesktop/settings.json` are not tracked.
- Starship prompt pills use ANSI color names (`blue`, `purple`) instead of fixed greys, so they follow the kitty theme. Starship has no `magenta`: use `purple`.
- earlyoom: `system/etc/default/earlyoom`, installed by `system/install-system.sh`. The 6G swap is zram and fills with RAM, so a java process was OOM-killed on 2026-12-02 with swap at 120 kB free.
- Zen and kitty already follow the theme (`lyne zen`, ThemeService writes `kitty/current-theme.conf`).
