# Android USB Menu Bar Controls for macOS

Shows **Mirror** (`scrcpy`) and **Hotspot** (USB reverse tethering via `gnirehtet`) icons in the macOS menu bar automatically when your Android phone connects over USB data, and hides them (along with SwiftBar) when unplugged.

<img width="125" height="31" alt="Screenshot 2026-12-30 at 12 54 49 pm" src="https://github.com/user-attachments/assets/31f799db-200b-4f0f-aebb-6c35d1abbde4" />
<img width="275" height="233" alt="Screenshot 2026-12-30 at 12 54 13 pm" src="https://github.com/user-attachments/assets/4b145dd5-4ed5-433b-af37-841f6bdaa144" />
<img width="303" height="663" alt="Screenshot 2026-12-30 at 12 52 44 pm" src="https://github.com/user-attachments/assets/66fdbae7-2c55-47cf-960d-2d2642dbd855" />

<table>
  <tr>
    <td align="center" valign="middle">
      <img src="PASTE_MENUBAR_IMAGE_URL" alt="Menu bar icons" width="220" />
      <br /><br />
      <img src="PASTE_UNLOCK_DIALOG_URL" alt="Unlock prompt" width="260" />
    </td>
    <td align="center" valign="middle">
      <img src="PASTE_MIRRORED_PHONE_URL" alt="Mirrored Android screen" height="380" />
    </td>
  </tr>
</table>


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
