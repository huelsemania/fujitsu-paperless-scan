
#!/bin/bash
set -eu

LOG="/var/log/scanbd/scan-button.log"
mkdir -p /var/log/scanbd

{
    echo "--------------------------------"
    date
    echo "Scan button detected"
    echo "Device: ${SCANBD_DEVICE:-unknown}"
    echo "Action: ${SCANBD_ACTION:-unknown}"
} >> "$LOG"
