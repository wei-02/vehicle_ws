#!/usr/bin/env bash
set -euo pipefail

RULE_SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/99-amphibious-serial.rules"
RULE_DST="/etc/udev/rules.d/99-amphibious-serial.rules"

sudo cp "${RULE_SRC}" "${RULE_DST}"
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=tty

echo "Installed ${RULE_DST}"
echo "Current aliases:"
ls -l /dev/px4 /dev/dji_a_board 2>/dev/null || true
