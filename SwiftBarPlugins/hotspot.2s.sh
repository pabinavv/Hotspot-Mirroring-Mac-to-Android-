#!/bin/zsh
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
LOCK="/tmp/swiftbar-hotspot.pid"
OFF_CFG=$(printf '%s' '{"renderingMode":"Palette","colors":["#8E8E93"]}' | base64 | tr -d '\n')
ON_CFG=$(printf '%s' '{"renderingMode":"Palette","colors":["#FFFFFF"]}' | base64 | tr -d '\n')

phone_connected() {
  ioreg -p IOUSB -l -w 0 2>/dev/null | grep -qE '"idVendor" = 8888'
}

is_active() {
  if pgrep -x gnirehtet >/dev/null 2>&1; then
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
    if [ -f "$LOCK" ]; then
      local pid
      pid=$(cat "$LOCK" 2>/dev/null)
      if [ -n "$pid" ]; then
        pkill -P "$pid" 2>/dev/null
        kill "$pid" 2>/dev/null
      fi
      rm -f "$LOCK"
    fi
    pkill -x gnirehtet >/dev/null 2>&1
    adb shell am force-stop com.genymobile.gnirehtet >/dev/null 2>&1
    pgrep -f scrcpy-bin >/dev/null 2>&1 || adb kill-server >/dev/null 2>&1
    exit 0
  fi

  echo "$$" > "$LOCK"
  trap 'rm -f "$LOCK"' EXIT INT TERM
  adb start-server >/dev/null 2>&1
  adb wait-for-device >/dev/null 2>&1 || exit 0
  [ -f "$LOCK" ] && [ "$(cat "$LOCK" 2>/dev/null)" = "$$" ] || exit 0
  dns=$(scutil --dns | awk '/nameserver\[[0-9]+\]/ {print $3; exit}')
  if [ -n "$dns" ]; then
    gnirehtet run -d "$dns" >/dev/null 2>&1
  else
    gnirehtet run >/dev/null 2>&1
  fi
  exit 0
fi

if ! phone_connected && ! is_active; then
  exit 0
fi

if is_active; then
  echo "| sfimage=antenna.radiowaves.left.and.right sfconfig=$ON_CFG bash='$0' param1=toggle terminal=false refresh=true"
else
  echo "| sfimage=antenna.radiowaves.left.and.right sfconfig=$OFF_CFG bash='$0' param1=toggle terminal=false refresh=true"
fi
