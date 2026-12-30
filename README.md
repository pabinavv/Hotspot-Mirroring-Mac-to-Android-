# Android USB Menu Bar Controls for macOS

Shows **Mirror** (`scrcpy`) and **Hotspot** (USB reverse tethering via `gnirehtet`) icons in the macOS menu bar automatically when your Android phone connects over USB data, and hides them (along with SwiftBar) when unplugged.

<img width="128" height="36" alt="Screenshot 2026-12-30 at 12 46 52 pm" src="https://github.com/user-attachments/assets/7ca7e3f0-2653-471e-a9ec-5add150834d2" />
<img width="277" height="236" alt="Screenshot 2026-12-30 at 12 46 26 pm" src="https://github.com/user-attachments/assets/87f49b90-3f4d-49cd-ae44-7976b200bfb8" />
<img width="143" height="35" alt="Screenshot 2026-12-30 at 12 50 58 pm" src="https://github.com/user-attachments/assets/6ddac7d0-b411-432d-a42f-7fb080129d06" />
<img width="130" height="35" alt="Screenshot 2026-12-30 at 12 51 06 pm" src="https://github.com/user-attachments/assets/f22a0439-390b-4d0b-bb3d-328f26190a5a" />
<img width="130" height="35" alt="Screenshot 2026-12-30 at 12 51 18 pm" src="https://github.com/user-attachments/assets/c296e112-400b-473c-b419-e6b79d0b89a1" />
<img width="303" height="663" alt="Screenshot 2026-12-30 at 12 52 44 pm" src="https://github.com/user-attachments/assets/4690f46b-959b-4ef2-b880-17689eb33da5" />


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
