#!/bin/zsh
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
DEFAULT_VENDORS='8888|1256|6353|10864|10007|4046|2821|7531|8921|11669|4817|6127|3725|1478|6018'
VENDOR_PATTERN="${ANDROID_USB_VENDOR_ID:-$DEFAULT_VENDORS}"
INSTALL_MIRROR=1
INSTALL_HOTSPOT=1

while [ $# -gt 0 ]; do
  case "$1" in
    --vendor-id) VENDOR_PATTERN="$2"; shift 2 ;;
    --mirror-only) INSTALL_HOTSPOT=0; shift ;;
    --hotspot-only) INSTALL_MIRROR=0; shift ;;
    *) echo "Unknown option: $1"; exit 1 ;;
  esac
done

for cmd in adb scrcpy gnirehtet; do
  command -v "$cmd" >/dev/null 2>&1 || {
    echo "Missing $cmd. Run: brew install android-platform-tools scrcpy gnirehtet && brew install --cask swiftbar"
    exit 1
  }
done

mkdir -p ~/bin ~/SwiftBarPlugins ~/Library/LaunchAgents
defaults write com.ameba.SwiftBar PluginDirectory "$HOME/SwiftBarPlugins"

cp "$DIR/src/bin/moto-swiftbar-watch.sh" ~/bin/
sed -i '' -E "s/\"idVendor\" = 8888/\"idVendor\" = ($VENDOR_PATTERN)/g" ~/bin/moto-swiftbar-watch.sh
chmod +x ~/bin/moto-swiftbar-watch.sh

if [ "$INSTALL_MIRROR" -eq 1 ]; then
  mkdir -p "$HOME/Applications/Mirror.app/Contents/MacOS" "$HOME/Applications/Mirror.app/Contents/Resources"
  cp "$DIR/src/Mirror.app/Contents/Info.plist" "$HOME/Applications/Mirror.app/Contents/"
  cp "$DIR/src/Mirror.app/Contents/MacOS/scrcpy" "$HOME/Applications/Mirror.app/Contents/MacOS/"
  sed -i '' -E "s/\"idVendor\" = 8888/\"idVendor\" = ($VENDOR_PATTERN)/g" "$HOME/Applications/Mirror.app/Contents/MacOS/scrcpy"
  cp "$(readlink -f "$(which scrcpy)")" "$HOME/Applications/Mirror.app/Contents/MacOS/scrcpy-bin"
  chmod +x "$HOME/Applications/Mirror.app/Contents/MacOS/scrcpy" "$HOME/Applications/Mirror.app/Contents/MacOS/scrcpy-bin"
  codesign --force --deep --sign - "$HOME/Applications/Mirror.app" 2>/dev/null || true

  for f in "$DIR/src/SwiftBarPlugins/"*mirror*.sh; do
    [ -f "$f" ] || continue
    out="$HOME/SwiftBarPlugins/$(basename "$f")"
    cp "$f" "$out"
    sed -i '' -E "s/\"idVendor\" = 8888/\"idVendor\" = ($VENDOR_PATTERN)/g" "$out"
    chmod +x "$out"
  done
fi

if [ "$INSTALL_HOTSPOT" -eq 1 ]; then
  for f in "$DIR/src/SwiftBarPlugins/"*hotspot*.sh; do
    [ -f "$f" ] || continue
    out="$HOME/SwiftBarPlugins/$(basename "$f")"
    cp "$f" "$out"
    sed -i '' -E "s/\"idVendor\" = 8888/\"idVendor\" = ($VENDOR_PATTERN)/g" "$out"
    chmod +x "$out"
  done
fi

sed "s|__HOME__|$HOME|g" "$DIR/src/LaunchAgents/com.moto.swiftbar-usb.plist" > ~/Library/LaunchAgents/com.moto.swiftbar-usb.plist
launchctl bootout "gui/$(id -u)" ~/Library/LaunchAgents/com.moto.swiftbar-usb.plist 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" ~/Library/LaunchAgents/com.moto.swiftbar-usb.plist
echo "Installed. Plug in an unlocked Android phone (USB debugging on) to show the menu bar icons."
