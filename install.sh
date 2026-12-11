#!/bin/bash
# Usage: sudo ./install.sh [uninstall]
set -eu

[ "$(id -u)" -eq 0 ] || { echo "run with sudo" >&2; exit 1; }

here=$(cd "$(dirname "$0")" && pwd)
label=local.lid-awake
plist=/Library/LaunchDaemons/$label.plist
bin=/usr/local/libexec/lid-awake

# bootout sends TERM, which makes the daemon restore normal lid sleep.
launchctl bootout "system/$label" 2>/dev/null || true

if [ "${1:-}" = uninstall ]; then
  rm -f "$plist" "$bin"
  pmset -a disablesleep 0
  echo "uninstalled"
  exit 0
fi

mkdir -p /usr/local/libexec
install -o root -g wheel -m 755 "$here/lid-awake" "$bin"
install -o root -g wheel -m 644 "$here/$label.plist" "$plist"
launchctl bootstrap system "$plist"
echo "installed; log: /var/log/lid-awake.log"
