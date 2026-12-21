#!/bin/bash
set -eu

mkdir -p /var/log/scanbd /var/run/scanbd
touch /var/log/scanbd/scan-button.log

# scanbd im Vordergrund starten (-f), Debug-Ausgabe zur Fehlersuche
scanbd -f -d2 -c /etc/scanbd/scanbd.conf &

# Log ins Docker-Log spiegeln
exec tail -F /var/log/scanbd/scan-button.log
