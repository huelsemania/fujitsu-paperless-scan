FROM woahbase/alpine-saned:latest

RUN apk add --no-cache \
    scanbd \
    sane-backends \
    bash \
    rsync \
    openssh-client
