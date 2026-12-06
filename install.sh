#!/usr/bin/env bash
# Install the deepwoken GRUB theme. Run with: sudo ./install.sh
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then echo "Run as root (sudo)."; exit 1; fi

SRC="$(cd "$(dirname "$0")" && pwd)/deepwoken"
DEST="/boot/grub/themes/deepwoken"

if [ ! -f "$SRC/background.png" ]; then
  echo "Missing deepwoken/background.png (export it from Penpot at 1920x1080)."; exit 1
fi
if ! ls "$SRC"/*.pf2 >/dev/null 2>&1; then
  echo "Warning: no .pf2 fonts found in deepwoken/. See README (Fonts). Continuing."
fi

mkdir -p "$DEST"
cp -r "$SRC"/. "$DEST"/

CFG=/etc/default/grub
cp "$CFG" "$CFG.bak"

set_kv() {  # set_kv KEY VALUE
  if grep -qE "^#?$1=" "$CFG"; then
    sed -i -E "s|^#?$1=.*|$1=$2|" "$CFG"
  else
    echo "$1=$2" >> "$CFG"
  fi
}
set_kv GRUB_GFXMODE "1920x1080,auto"
set_kv GRUB_THEME "\"$DEST/theme.txt\""

if   command -v update-grub    >/dev/null; then update-grub
elif command -v grub-mkconfig  >/dev/null; then grub-mkconfig -o /boot/grub/grub.cfg
elif command -v grub2-mkconfig >/dev/null; then grub2-mkconfig -o /boot/grub2/grub.cfg
else echo "Could not find a grub config tool; regenerate your config manually."; fi

echo "Done. Backup of your old config: $CFG.bak"
