# Android USB Menu Bar Controls for macOS

Shows **Mirror** (`scrcpy`) and **Hotspot** (USB reverse tethering via `gnirehtet`) icons in the macOS menu bar automatically when your Android phone connects over USB data, and hides them (along with SwiftBar) when unplugged.

<img width="128" height="36" alt="Screenshot 2026-12-30 at 12 46 52 pm" src="https://github.com/user-attachments/assets/7ca7e3f0-2653-471e-a9ec-5add150834d2" />
<img width="277" height="236" alt="Screenshot 2026-12-30 at 12 46 26 pm" src="https://github.com/user-attachments/assets/87f49b90-3f4d-49cd-ae44-7976b200bfb8" />


## Prerequisites
- macOS with [Homebrew](https://brew.sh)
- Android phone with **USB debugging** enabled in Developer options
- Install packages:
  ```bash
  brew install android-platform-tools scrcpy gnirehtet
  brew install --cask swiftbar
  ```
- Open SwiftBar once and set its plugin folder to `~/SwiftBarPlugins`.

## Install
```bash
git clone https://github.com/pabinavv/Hotspot-Mirroring-Mac-to-Android-.git
cd Hotspot-Mirroring-Mac-to-Android-
./install.sh
```

### Options
- Mirror only: `./install.sh --mirror-only`
- Hotspot only: `./install.sh --hotspot-only`
- Other Android vendor ID (defaults to Motorola `8888`): `./install.sh --vendor-id YOUR_DECIMAL_ID`

## Uninstall
```bash
./uninstall.sh
```
