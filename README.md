# tututodo

A minimal macOS desktop widget for quick to-dos.

<p align="center">
  <img src="preview.png" width="320" alt="tututodo desktop widget">
</p>

## Features

- **Desktop Widget**: Sits directly on your wallpaper below normal app windows
- **Draggable**: Click and drag from any empty space to move
- **Lightweight**: Native Swift & AppKit, zero dependencies
- **Persistent**: Saves tasks automatically (`reminders.json`)

## Quick Start

### 1. Clone Repository
```bash
git clone https://github.com/udaykeerthanreddykarnati/tututodo.git
cd tututodo
```

---

### Option A: Run as `.app` Bundle
```bash
chmod +x build.sh
./build.sh
```

---

### Option B: Run as Background Daemon (No Desktop Icon)
```bash
# Compile binary to /usr/local/bin
sudo swiftc main.swift -o /usr/local/bin/tututodo -framework AppKit -framework Foundation

# Install LaunchAgent & start daemon
mkdir -p ~/Library/LaunchAgents
cp com.user.tututodo.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.user.tututodo.plist
```
