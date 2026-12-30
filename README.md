# Android USB Menu Bar Controls for macOS

Shows **Mirror** (`scrcpy`) and **Hotspot** (USB reverse tethering via `gnirehtet`) icons in the macOS menu bar automatically when your Android phone connects over USB data, and hides them (along with SwiftBar) when unplugged.

<table>
  <tr>
    <td align="center" valign="middle">
      <img src="https://github.com/user-attachments/assets/31f799db-200b-4f0f-aebb-6c35d1abbde4" alt="Menu bar icons" width="125" />
      <br /><br />
      <img src="https://github.com/user-attachments/assets/4b145dd5-4ed5-433b-af37-841f6bdaa144" alt="Unlock prompt" width="260" />
    </td>
    <td align="center" valign="middle">
      <img src="https://github.com/user-attachments/assets/66fdbae7-2c55-47cf-960d-2d2642dbd855" alt="Mirrored Android screen" height="380" />
    </td>
  </tr>
</table>



## Prerequisites
- macOS with [Homebrew](https://brew.sh)
- Android phone with **USB debugging** enabled in Developer options (to unlock it, open **Settings > About phone** and tap **Build number** 7 times; on Samsung, look under **Software information**) (to unlock it, open **Settings > About phone** and tap **Build number** 7 times; on Samsung, look under **Software information**)

## Install
Run this in Terminal:
```bash
brew install android-platform-tools scrcpy gnirehtet
brew install --cask swiftbar
git clone https://github.com/pabinavv/Hotspot-Mirroring-Mac-to-Android-.git
cd Hotspot-Mirroring-Mac-to-Android-
./install.sh
```

### Options
- Mirror only: `./install.sh --mirror-only`
- Hotspot only: `./install.sh --hotspot-only`
- Supports major Android brands automatically (Motorola, Samsung, Google Pixel, OnePlus, Xiaomi/Redmi/POCO, OPPO, realme, vivo, iQOO, Honor/Huawei, Sony, ASUS, Nothing/CMF, Lenovo, and MediaTek/Qualcomm/Unisoc phones including most Tecno, Infinix, itel, and Lava models). For another brand, pass `--vendor-id DECIMAL_ID` (from `ioreg -p IOUSB -l -w 0 | grep -i idVendor`).

## Uninstall
```bash
./uninstall.sh
```
