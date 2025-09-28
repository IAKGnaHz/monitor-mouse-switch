# Monitor Mouse Switch

A tiny Swift utility that keeps your cursor in sync when you jump between two macOS displays. Run it (or trigger it from a hotkey) and the pointer moves to the next monitor, preserving the same relative position.

## Features
- Works with any number of connected displays (wraps around when hitting the last one).
- Preserves the cursor's relative position from the source display.
- Ships with a ready-made Hammerspoon hotkey configuration.

## Requirements
- macOS 12 or newer (needs the modern `CoreGraphics` APIs).
- Xcode Command Line Tools (for the `swiftc` compiler).
- Optional: [Hammerspoon](https://www.hammerspoon.org/) if you want a global hotkey.

## Build
```bash
cd monitor_mouse_switch
./build.sh
```

If you encounter a `ModuleCache` permission error, set a cache path explicitly:
```bash
SWIFT_MODULE_CACHE_PATH="$PWD/.cache" swiftc ToggleMouseDisplay.swift -o toggle-mouse
```

## Accessibility Permissions
macOS requires explicit approval before an app can move the mouse. After the binary is built, run it once:
```bash
./toggle-mouse
```
You should see a prompt under **System Settings → Privacy & Security → Accessibility**. Add the compiled `toggle-mouse` binary to the allowed list.

## Hammerspoon Hotkey
1. Install Hammerspoon (`brew install --cask hammerspoon`) and launch it once.
2. Copy the sample config:
   ```bash
   mkdir -p ~/.hammerspoon
   cp hammerspoon/init.lua ~/.hammerspoon/init.lua
   ```
3. Place the compiled `toggle-mouse` somewhere Hammerspoon can find it, for example:
   ```bash
   cp toggle-mouse ~/.hammerspoon/toggle-mouse
   ```
4. Reload Hammerspoon (menu bar icon → **Reload Config** or press `⌘⌃⌥R`).

The default shortcut is `ctrl + alt + cmd + m`. Modify `hotkeyMods` or `hotkeyKey` in `~/.hammerspoon/init.lua` if you prefer a different combination.

## Automator Service (Optional)
Prefer macOS Services instead of Hammerspoon? Create an Automator Quick Action:
1. Open **Automator.app** → **Quick Action**.
2. Configure *Workflow receives* to **no input** in **any application**.
3. Add **Run Shell Script** with:
   ```bash
   /path/to/monitor_mouse_switch/toggle-mouse
   ```
4. Save (e.g., `Toggle Mouse Display`).
5. Assign a shortcut under **System Settings → Keyboard → Keyboard Shortcuts → Services**.

## License
This project is released under the MIT License. See [LICENSE](./LICENSE).
