#!/bin/zsh
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
was_active=0

phone_connected() {
  ioreg -p IOUSB -l -w 0 2>/dev/null | grep -qE '"idVendor" = 8888'
}

while true; do
  if phone_connected || pgrep -x gnirehtet >/dev/null 2>&1 || pgrep -x scrcpy >/dev/null 2>&1; then
    if [ "$was_active" -eq 0 ]; then
      pgrep -x SwiftBar >/dev/null 2>&1 || open -ga SwiftBar
      was_active=1
    fi
  else
    if [ "$was_active" -eq 1 ]; then
      pgrep -x SwiftBar >/dev/null 2>&1 && killall SwiftBar 2>/dev/null
      was_active=0
    fi
  fi
  sleep 3
done
