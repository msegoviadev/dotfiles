#!/bin/bash
# Install with: sudo ./install.sh
set -euo pipefail
cd "$(dirname "$0")"

install -m 755 unplug-suspend /usr/local/bin/unplug-suspend
install -m 755 lid-watch /usr/local/bin/lid-watch
install -m 644 unplug-suspend.service /etc/systemd/system/unplug-suspend.service
install -m 644 lid-watch.service /etc/systemd/system/lid-watch.service
install -m 644 90-unplug-suspend.rules /etc/udev/rules.d/90-unplug-suspend.rules

systemctl daemon-reload
udevadm control --reload
systemctl enable lid-watch.service
systemctl restart lid-watch.service

echo "Installed. Check it with: journalctl -u unplug-suspend -u lid-watch --since today"
