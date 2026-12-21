cat > start.sh <<'EOF'
#!/bin/bash
DEV="net:192.168.178.24:fujitsu:fi-6130dj:816811"
mkdir -p /var/log/scanbd
touch /var/log/scanbd/scan-button.log
tail -F /var/log/scanbd/scan-button.log &

echo "$(date) Button-Watcher gestartet"

while true; do
  if scanimage -d "$DEV" -A 2>/dev/null | grep -- "--scan" | grep -q "\[yes\]"; then
    /opt/scanner/scan-button.sh
    sleep 3
  fi
  sleep 1
done
EOF

cat > Dockerfile <<'EOF'
FROM debian:trixie-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    sane-utils libsane1 curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN echo "192.168.178.24" >> /etc/sane.d/net.conf

COPY scan-button.sh /opt/scanner/scan-button.sh
COPY start.sh /opt/scanner/start.sh

RUN chmod +x /opt/scanner/*.sh && mkdir -p /var/log/scanbd

CMD ["/opt/scanner/start.sh"]
EOF
