# Sleep on battery

Puts the laptop to sleep when it is on battery with the lid closed.

## Why

The laptop is used closed on a Thunderbolt dock. Omarchy ignores the lid while
on external power, so clamshell mode keeps working. After the dock is
unplugged, the system can still report "on external power" for a while, and
the charger state can change without sending any event. The result was a
closed laptop that stayed awake on battery until it was empty.

## How it works

- `unplug-suspend` (run by `unplug-suspend.service`): waits 5 seconds, then
  suspends if the charger (`ACAD`) is off and the lid is closed. It reads the
  hardware directly and does not trust logind's external power state.
- `90-unplug-suspend.rules`: runs the check when the charger goes offline.
- `lid-watch` (run by `lid-watch.service`): runs the check when the lid
  closes, and once a minute as a fallback for missed charger events.

Closing the lid on the dock still keeps the laptop awake.

## Install

These are system files, so they are copied (not symlinked) into place:

```bash
sudo ./install.sh
```

| File | Installed to |
|---|---|
| `unplug-suspend`, `lid-watch` | `/usr/local/bin/` |
| `unplug-suspend.service`, `lid-watch.service` | `/etc/systemd/system/` |
| `90-unplug-suspend.rules` | `/etc/udev/rules.d/` |

Run `install.sh` again after editing any file here.

## Check

```bash
journalctl -u unplug-suspend -u lid-watch --since today
```

## Remove

```bash
sudo systemctl disable --now lid-watch.service
sudo rm /usr/local/bin/{unplug-suspend,lid-watch} \
  /etc/systemd/system/{unplug-suspend,lid-watch}.service \
  /etc/udev/rules.d/90-unplug-suspend.rules
sudo systemctl daemon-reload && sudo udevadm control --reload
```
