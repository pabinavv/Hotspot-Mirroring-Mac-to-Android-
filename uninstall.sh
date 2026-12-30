#!/bin/zsh
launchctl bootout "gui/$(id -u)" ~/Library/LaunchAgents/com.moto.swiftbar-usb.plist 2>/dev/null || true
rm -f ~/Library/LaunchAgents/com.moto.swiftbar-usb.plist ~/bin/moto-swiftbar-watch.sh
rm -f ~/SwiftBarPlugins/*mirror*.sh ~/SwiftBarPlugins/*hotspot*.sh
rm -rf "$HOME/Applications/Mirror.app"
killall SwiftBar 2>/dev/null || true
echo "Removed."
