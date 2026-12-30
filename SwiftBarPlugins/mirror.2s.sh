#!/bin/zsh
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
LOCK="/tmp/swiftbar-mirror.pid"
OFF_CFG=$(printf '%s' '{"renderingMode":"Palette","colors":["#8E8E93"]}' | base64 | tr -d '\n')
ON_CFG=$(printf '%s' '{"renderingMode":"Palette","colors":["#FFFFFF"]}' | base64 | tr -d '\n')

phone_connected() {
  ioreg -p IOUSB -l -w 0 2>/dev/null | grep -qE '"idVendor" = 8888'
}

is_active() {
  if pgrep -x scrcpy >/dev/null 2>&1; then
    return 0
  fi
  if [ -f "$LOCK" ]; then
    local pid
    pid=$(cat "$LOCK" 2>/dev/null)
    if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then
      return 0
    fi
    rm -f "$LOCK"
  fi
  return 1
}

if [ "$1" = "toggle" ]; then
  if is_active; then
    pkill -x scrcpy >/dev/null 2>&1
    rm -f "$LOCK"
    pgrep -x gnirehtet >/dev/null 2>&1 || adb kill-server >/dev/null 2>&1
  else
    open -a "$HOME/Applications/Mirror.app"
  fi
  exit 0
fi

if ! phone_connected && ! is_active; then
  exit 0
fi

if is_active; then
  echo "| sfimage=rectangle.on.rectangle sfconfig=$ON_CFG bash='$0' param1=toggle terminal=false refresh=true"
else
  echo "| sfimage=rectangle.on.rectangle sfconfig=$OFF_CFG bash='$0' param1=toggle terminal=false refresh=true"
fi
