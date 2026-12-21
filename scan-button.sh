#!/bin/bash
set -u

LOG="/var/log/scanbd/scan-button.log"

{
    echo "--------------------------------"
    date
    echo "Scan button detected"
    echo "Device: ${SCANBD_DEVICE:-unknown}"
    echo "Action: ${SCANBD_ACTION:-unknown}"
} >> "$LOG"
