
FROM debian:trixie

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       scanbd \
       sane-utils \
       ca-certificates \
       openssh-client \
       rsync \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Scanner-Konfiguration und scanbd-Aktionsskripte
RUN mkdir -p /var/run/scanbd /var/log/scanbd /opt/scanner

WORKDIR /opt/scanner

COPY config/scanner.d/fujitsu.conf /opt/scanner/fujitsu.conf
COPY scan-button.sh /opt/scanner/scan-button.sh

RUN chmod +x /opt/scanner/scan-button.sh
