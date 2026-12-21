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
