# Rushell Watcher (`rushell-watcher`)

Screen time telemetry daemon, top-bar HUD, and analytics dashboard for [Rushell](https://github.com/rudraksha007/Rushell).

## Features

- **Hyprland Window Tracker (`screentime_daemon.py`)**: Listens to `activewindowv2` / `windowtitlev2` events, pauses automatically while locked or suspended, and stores session logs in SQLite.
- **Top-Bar Pill & HUD (`ScreenTimePanel.qml`)**: Displays today's live active time and top application breakdown.
- **Analytics Dashboard (`ScreenTimeDashboard.qml`)**: Full-screen calendar and two-level usage tree (`Day`, `7D`, `30D`) with app grouping (`Promote` / `Unpromote`).
- **Rushell Settings Integration (`WatcherSettingsPage.qml`)**: Manages custom window split rules inside Rushell Settings.

## Installation & Discovery

This repository is used as the `modules/screentime/` submodule in Rushell and packages independently as `rushell-watcher`:

- **Installed path**: `/usr/share/rushell/watcher/`
- **Manifest**: `manifest.json` (`id: "watcher"`, `api_version: 1`)
- **Database**: `~/.local/share/rushell/screentime.db`

Build the Arch Linux package locally:

```bash
makepkg -si
```

## IPC

```bash
quickshell ipc call screentime toggle   # open | close | toggle
```
